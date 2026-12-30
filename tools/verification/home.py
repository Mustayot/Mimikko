"""Inspect only the standalone debug build. Emit counts, never DEX or signer dumps."""
import hashlib
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory
import xml.etree.ElementTree as ET
from zipfile import ZipFile

ANDROID = "{http://schemas.android.com/apk/res/android}"
PACKAGE = "org.mimikko.launcher"
HOME = "com.android.launcher3.Launcher"
SETUP = PACKAGE + ".SetupActivity"
CAMERA = "com.android.launcher3.CameraProvider"
BACKUP_SHARE = "com.android.launcher3.BackupShareProvider"
BUILD = Path("app/build")
SDK = Path(os.environ["ANDROID_HOME"]) / "build-tools/35.0.0"


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def provider_audit(app):
    nodes = app.findall("provider")
    providers = {p.get(ANDROID + "authorities"): p for p in nodes}
    authorities = {PACKAGE + suffix for suffix in (".settings", ".capture", ".backup_share")}
    require(len(nodes) == 3 and set(providers) == authorities,
            "Expected exactly the private workspace, capture and backup share providers")
    require(all(p.get(ANDROID + "exported") == "false" for p in nodes), "Unexpected public provider")
    settings = providers[PACKAGE + ".settings"]
    require(settings.get(ANDROID + "name") == "com.android.launcher3.LauncherProvider"
            and settings.get(ANDROID + "grantUriPermissions", "false") == "false" and not len(settings),
            "Workspace provider must remain private without grants")
    camera = providers[PACKAGE + ".capture"]
    require(camera.get(ANDROID + "name") == CAMERA
            and camera.get(ANDROID + "grantUriPermissions") == "true"
            and len(camera) == 1 and camera[0].tag == "meta-data"
            and camera[0].attrib == {ANDROID + "name": "android.support.FILE_PROVIDER_PATHS",
                                     ANDROID + "resource": "@xml/photo_capture_paths"},
            "Unexpected camera file provider")
    share = providers[PACKAGE + ".backup_share"]
    require(share.attrib == {ANDROID + "name": BACKUP_SHARE,
                             ANDROID + "authorities": PACKAGE + ".backup_share",
                             ANDROID + "exported": "false",
                             ANDROID + "grantUriPermissions": "true"}
            and len(share) == 1 and share[0].tag == "meta-data" and not len(share[0])
            and share[0].attrib == {ANDROID + "name": "android.support.FILE_PROVIDER_PATHS",
                                     ANDROID + "resource": "@xml/backup_share_paths"},
            "Unexpected backup share file provider")


def cache_path_audit(tree, name, path):
    elements = re.findall(r"^\s*E: ([^\s]+)", tree, re.M)
    attrs = re.findall(r'^\s*A: ([^=\s]+)="([^"]*)"', tree, re.M)
    require(elements == ["paths", "cache-path"] and tree.count("A: ") == 2
            and sorted(attrs) == [("name", name), ("path", path)],
            "Expected exactly the dedicated cache path: " + path)


def capture_paths_audit(tree):
    cache_path_audit(tree, "shot", "camera-capture/")


def backup_share_paths_audit(tree):
    cache_path_audit(tree, "backup", "backup-share/")


def manifest_audit(path):
    root = ET.parse(path).getroot()
    require(root.get("package") == PACKAGE, "Unexpected package")
    app = root.find("application")
    require(app.get(ANDROID + "allowBackup") == "false", "Shared backup must be disabled")
    permissions = [node for node in root if node.tag.startswith("uses-permission")]
    require(all(node.tag == "uses-permission" and set(node.attrib) == {ANDROID + "name"}
                and not len(node) for node in permissions), "Unexpected permissions")
    require(sorted(node.get(ANDROID + "name") for node in permissions) == [
        "android.permission.ACCESS_NETWORK_STATE",
        "android.permission.POST_NOTIFICATIONS",
        "android.permission.RECEIVE_BOOT_COMPLETED",
        "android.permission.REQUEST_DELETE_PACKAGES",
        "android.permission.SET_WALLPAPER",
        "android.permission.SET_WALLPAPER_HINTS",
        "android.permission.VIBRATE",
    ], "Unexpected permissions")
    uninstall_queries = [
        query for query in root.findall("./queries/intent")
        if any(action.get(ANDROID + "name") == "android.intent.action.DELETE"
               for action in query.findall("action"))
    ]
    require(len(uninstall_queries) == 1 and not uninstall_queries[0].attrib
            and [(child.tag, child.attrib, len(child)) for child in uninstall_queries[0]] == [
                ("action", {ANDROID + "name": "android.intent.action.DELETE"}, 0),
                ("data", {ANDROID + "scheme": "package"}, 0),
            ], "Expected only the exact package uninstall query")
    activities = {a.get(ANDROID + "name"): a for a in app.findall("activity")}
    require(len(activities) == len(app.findall("activity")), "Duplicate activity")
    exported = {k for k, v in activities.items() if v.get(ANDROID + "exported") == "true"}
    require(exported == {HOME, SETUP}, "Unexpected exports")
    waiting = PACKAGE + ".LockedHomeActivity"
    direct_boot = {node for node in app.iter() if node.get(ANDROID + "directBootAware") == "true"}
    require(waiting in activities and direct_boot == {activities[HOME], activities[waiting]}
            and not activities[waiting].findall("intent-filter")
            and app.get(ANDROID + "defaultToDeviceProtectedStorage", "false") == "false",
            "Only Home and its private waiting screen may run before unlock")
    require(all(a.get(ANDROID + "exported") in ("true", "false") for a in activities.values()),
            "Implicit activity export")
    for name, categories in [(HOME, {"HOME", "DEFAULT"}), (SETUP, {"LAUNCHER"})]:
        filters = activities[name].findall("intent-filter")
        require(len(filters) == 1, "Expected one entry filter")
        actions = [n.get(ANDROID + "name") for n in filters[0].findall("action")]
        require(actions == ["android.intent.action.MAIN"], "Unexpected entry action")
        actual = {n.get(ANDROID + "name") for n in filters[0].findall("category")}
        require(actual == {"android.intent.category." + c for c in categories}, "Wrong route")
    pin_owners = {
        "android.content.pm.action.CONFIRM_PIN_SHORTCUT": (
            "com.android.launcher3.dragndrop.ClassicShortcutPinActivity", ".shortcut_confirmation"),
        "android.content.pm.action.CONFIRM_PIN_APPWIDGET": (
            "com.android.launcher3.dragndrop.ClassicWidgetPinActivity", ".widget_confirmation"),
    }
    hits = [(name, action.get(ANDROID + "name"))
            for name, activity in activities.items()
            for action in activity.findall("intent-filter/action")
            if action.get(ANDROID + "name") in pin_owners]
    require(sorted(hits) == sorted((name, action) for action, (name, _) in pin_owners.items()),
            "Unexpected Android pin confirmation route")
    for action, (name, affinity) in pin_owners.items():
        route = activities[name]
        filters = route.findall("intent-filter")
        require(route.get(ANDROID + "exported") == "false"
                and route.get(ANDROID + "directBootAware", "false") == "false"
                and route.get(ANDROID + "taskAffinity") == PACKAGE + affinity
                and route.get(ANDROID + "permission") is None
                and route.get(ANDROID + "excludeFromRecents") == "true"
                and len(filters) == 1 and not filters[0].attrib
                and len(filters[0]) == 1 and filters[0][0].tag == "action"
                and filters[0][0].attrib == {ANDROID + "name": action},
                "Expected exact private Android pin confirmation")
    provider_audit(app)
    receivers = app.findall("receiver")
    planner = PACKAGE + ".planner.ReminderReceiver"
    weather = {PACKAGE + ".assistant.WeatherClock": "@xml/weather_clock",
               PACKAGE + ".assistant.TallWeatherClock": "@xml/weather_clock_tall",
               PACKAGE + ".assistant.BottleInWeather": "@xml/weather_bottle_in",
               PACKAGE + ".assistant.BottleOutWeather": "@xml/weather_bottle_out"}
    expected = {planner, *weather}
    by_name = {node.get(ANDROID + "name"): node for node in receivers}
    require(len(receivers) == len(expected) and set(by_name) == expected
            and all(node.get(ANDROID + "exported") == "false" for node in receivers),
            "Expected only the private planner and weather receivers")
    actions = [node.get(ANDROID + "name") for node in by_name[planner].findall("intent-filter/action")]
    require(sorted(actions) == ["android.intent.action." + name for name in
                                ("BOOT_COMPLETED", "MY_PACKAGE_REPLACED", "TIMEZONE_CHANGED", "TIME_SET")],
            "Unexpected planner trigger")
    for name, resource in weather.items():
        widget = by_name[name]
        trigger = widget.find("intent-filter")
        metadata = widget.find("meta-data")
        require(len(widget) == 2 and trigger is not None and not trigger.attrib
                and len(trigger) == 1 and trigger[0].tag == "action" and not len(trigger[0])
                and trigger[0].attrib == {ANDROID + "name": "android.appwidget.action.APPWIDGET_UPDATE"},
                "Unexpected weather widget trigger")
        require(metadata is not None and not len(metadata) and metadata.attrib == {
            ANDROID + "name": "android.appwidget.provider",
            ANDROID + "resource": resource,
        }, "Unexpected weather widget metadata")
    require(not any(app.findall(tag) for tag in ("service", "activity-alias")),
            "Unexpected background or entry component")
    print(f"activities={len(activities)} exported={len(exported)} private_providers=3 "
          f"permissions={len(permissions)} internet=0 services=0 receivers={len(receivers)}")


def dex_classes(apk, tool):
    # Windows Build Tools 35 can map a raw DEX but fail on compressed APK entries.
    # Use a fixed private filename, never an archive path, and check every member.
    classes = []
    with TemporaryDirectory() as scratch:
        path = Path(scratch) / "input.dex"
        for member in apk.infolist():
            if not member.filename.endswith(".dex"):
                continue
            data = apk.read(member)
            require(b"getInstalledPackages\0" not in data and b"getInstalledApplications\0" not in data,
                    "Blanket package inventory is out of scope")
            path.write_bytes(data)
            result = subprocess.run([tool, path], capture_output=True, check=True)
            descriptors = re.findall(rb"Class descriptor\s*:\s*'([^']+)'", result.stdout)
            require(descriptors, "No class descriptors in a packaged DEX")
            classes.extend(descriptors)
    return classes


def apk_audit(path):
    suffix = ".exe" if os.name == "nt" else ""
    signed = subprocess.run([SDK / ("apksigner.bat" if suffix else "apksigner"),
                             "verify", path], capture_output=True)
    require(signed.returncode == 0, "Invalid debug signature")
    with ZipFile(path) as apk:
        names = apk.namelist()
        require(not any(n.endswith(".so") or n.startswith("lib/") for n in names),
                "Unexpected native payload")
        require({"assets/Launcher3-NOTICE", "assets/protobuf-NOTICE"}.issubset(names),
                "Missing notices")
        for asset, size, digest in (
            ("weather-cities.tsv", 5812, "664874c1e8884a0a3f7ddbe42993bc56eb983bdd9eaa9b4f5cbd7d4fbde2593e"),
            ("CityPicker-NOTICE", 11611, "be5d23021509aea2d7537acb0271028031a444bb1a0d05497a3b3a5ca8479fc3"),
        ):
            with apk.open("assets/" + asset) as member:
                payload = member.read(size + 1)
            require(len(payload) == size and hashlib.sha256(payload).hexdigest() == digest,
                    "Missing or unqualified packaged weather city catalog")
        require(not any(n.endswith("/china_cities.db") for n in names), "Unexpected raw city database")
        require("res/layout/home_services.xml" in names, "Missing companion service controls")
        for resource in ("photo_capture_paths.xml", "backup_share_paths.xml"):
            require([n for n in names if re.fullmatch(r"res/xml[^/]*/" + re.escape(resource), n)]
                    == ["res/xml/" + resource], "Unexpected file provider path variants: " + resource)
        dex = sum(n.endswith(".dex") for n in names)
        classes = dex_classes(apk, SDK / ("dexdump" + suffix))
    settings = subprocess.run([SDK / ("aapt2" + suffix), "dump", "xmltree", path,
                               "--file", "res/xml/launcher_preferences.xml"],
                              capture_output=True, check=True, text=True).stdout
    require(f'="{SETUP}"' in settings and f'="{PACKAGE}"' in settings,
            "Home settings must retain the same-app setup link even without rotation")
    for resource, audit in (("photo_capture_paths.xml", capture_paths_audit),
                            ("backup_share_paths.xml", backup_share_paths_audit)):
        audit(subprocess.run(
            [SDK / ("aapt2" + suffix), "dump", "xmltree", path, "--file", "res/xml/" + resource],
            capture_output=True, check=True, text=True).stdout)
    allowed = (b"Landroid/support/", b"Landroid/arch/", b"Landroidx/",
               b"Lcom/android/launcher3/", b"Lorg/mimikko/launcher/", b"Lcom/google/protobuf/")
    require(all(c.startswith(allowed) for c in classes), "Unexpected class namespace")
    for name in (HOME, SETUP, PACKAGE + ".LockedHomeActivity", CAMERA, BACKUP_SHARE, "com.android.launcher3.Workspace",
                 "com.android.launcher3.LauncherProvider"):
        require(("L" + name.replace(".", "/") + ";").encode() in classes, "Missing launcher class")
    for name in ("HomeCompanion", "HomeFigure", "ReactionController"):
        descriptor = ("Lorg/mimikko/launcher/companion/" + name + ";").encode()
        require(classes.count(descriptor) == 1, "Expected one packaged " + name)
    print(f"signature=valid dex={dex} classes={len(classes)} unexpected_namespaces=0 native=0")


if __name__ == "__main__":
    manifest_audit(BUILD / "intermediates/merged_manifests/debug/processDebugManifest/AndroidManifest.xml")
    apk_audit(BUILD / "outputs/apk/debug/app-debug.apk")
