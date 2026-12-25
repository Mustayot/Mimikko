"""One disposable, ordinary candidate; no configurable APK, endpoint or local asset profile."""
import base64
import hashlib
import http.client
import io
import json
import os
from pathlib import Path
import re
import sys
import time
from zipfile import ZipFile

API = "api-cloud.browserstack.com"
HUB = "hub-cloud.browserstack.com"
PKG = "org.mimikko.launcher"
MODEL, OS = "Google Pixel 7", "13.0"
VERSIONS = {"13", "13.0"}
EID = "element-6066-11e4-a52e-4f735466cecf"
NOTICES = {"assets/protobuf-NOTICE", "assets/Launcher3-NOTICE"}
# Only these two exact projected CityPicker package members are eligible.
CITY_MEMBERS = {
    "assets/weather-cities.tsv": (5812, "664874c1e8884a0a3f7ddbe42993bc56eb983bdd9eaa9b4f5cbd7d4fbde2593e"),
    "assets/CityPicker-NOTICE": (11611, "be5d23021509aea2d7537acb0271028031a444bb1a0d05497a3b3a5ca8479fc3"),
}
# Launcher3 source pinned by prepare_home.py (51722a312d590cd591ae53a87dcf13c113e8407d).
# AAPT2 preserves these bytes as a raw input to DbDowngradeHelper; no other raw file is eligible.
SCHEMA = "res/raw/downgrade_schema.json"
SCHEMA_SIZE = 1185
SCHEMA_SHA256 = "73353cdbb7fbf2ee224948f35a950ad7bbaad5269b59471e690b34988ecc19e2"


class Blocked(ValueError):
    """Fixed local labels only; never use provider content as a label."""


def require(value, label):
    if not value:
        raise Blocked(label)
    return value


def audit(payload, expected):
    require(hashlib.sha256(payload).hexdigest() == expected, "digest")
    # The path allowlist rejects local artifact profiles and common media containers;
    # an image extension itself is not proof of provenance or safe content.
    with ZipFile(io.BytesIO(payload)) as apk:
        names = apk.namelist()
        require(len(set(names)) == len(names), "zip-duplicates")
        require({n for n in names if n.startswith("assets/")} == NOTICES | CITY_MEMBERS.keys(), "assets")
        require({"AndroidManifest.xml", "resources.arsc", "classes.dex"}.issubset(names), "package-shape")
        require(SCHEMA in names, "launcher-schema-missing")
        # D8 uses classes.dex, classes2.dex, ...; order in the ZIP is irrelevant.
        # Generate the permitted contiguous sequence from the inventory count, never
        # parse an arbitrary suffix or accept a gap, alias or unrelated root .dex.
        dex_count = sum(name.endswith(".dex") and "/" not in name for name in names)
        roots = {"AndroidManifest.xml", "resources.arsc", "classes.dex", *NOTICES, *CITY_MEMBERS}
        roots.update("classes%d.dex" % n for n in range(2, dex_count + 1))
        for name in names:
            require(name.isascii() and ".." not in name, "package-path-profile")
            if name in CITY_MEMBERS:
                size, digest = CITY_MEMBERS[name]
                with apk.open(name) as member:
                    data = member.read(size + 1)
                require(len(data) == size and hashlib.sha256(data).hexdigest() == digest, "city-member-digest")
            elif name == SCHEMA:
                with apk.open(name) as schema:
                    # Do not inflate arbitrary data from a same-named ZIP entry.
                    data = schema.read(SCHEMA_SIZE + 1)
                require(len(data) == SCHEMA_SIZE and hashlib.sha256(data).hexdigest() == SCHEMA_SHA256,
                        "launcher-schema-digest")
            elif name.startswith("META-INF/"):
                require(re.fullmatch(r"META-INF/(?:MANIFEST\.MF|[A-Za-z0-9_-]{1,16}\.(?:SF|RSA|EC|DSA)|"
                                     r"[A-Za-z0-9_.-]+\.version|com/android/build/gradle/app-metadata\.properties|"
                                     r"version-control-info\.textproto)", name), "metadata-profile")
            elif name.startswith("res/"):
                require(not name.startswith(("res/raw", "res/font")), "raw-or-font-profile")
                require(re.fullmatch(r"res/[\w.-]+/[\w.-]+\.(?:xml|png|webp)", name), "resource-path-profile")
            else:
                require(name in roots, "package-root-profile")
        images = sorted(name for name in names if name.endswith((".png", ".webp")))
        manifest = hashlib.sha256()
        for name in images:
            manifest.update(name.encode("ascii") + b"\0" + hashlib.sha256(apk.read(name)).digest())
    return len(images), manifest.hexdigest()


class Service:
    def __init__(self):
        name, key = (os.environ.pop(n, "") for n in ("BROWSERSTACK_USERNAME", "BROWSERSTACK_ACCESS_KEY"))
        require(name and key, "repository-secrets")
        self.auth = "Basic " + base64.b64encode((name + ":" + key).encode()).decode()

    def call(self, host, method, route, body=None, mime="application/json"):
        require(host in {API, HUB} and route.startswith("/") and not route.startswith("//"), "endpoint")
        raw = body if isinstance(body, bytes) or body is None else json.dumps(body).encode()
        conn = http.client.HTTPSConnection(host, timeout=120)
        try:
            conn.request(method, route, raw, {"Authorization": self.auth, "Content-Type": mime})
            response = conn.getresponse()
            if not 200 <= response.status < 300:
                raise Blocked("provider-http-" + str(response.status))
            data = response.read(2_000_001)
            require(len(data) <= 2_000_000, "provider-size")
            return json.loads(data) if data else {}
        finally:
            conn.close()


def session_caps(app):
    return {"capabilities": {"alwaysMatch": {
        "platformName": "Android", "appium:automationName": "UiAutomator2",
        "appium:deviceName": MODEL, "appium:platformVersion": OS, "appium:app": app,
        "appium:appPackage": PKG, "appium:appActivity": PKG + ".SetupActivity",
        "appium:intentAction": "android.intent.action.MAIN", "appium:intentCategory": "android.intent.category.LAUNCHER",
        "appium:appWaitActivity": "com.android.launcher3.Launcher", "appium:noReset": False,
        "bstack:options": {"projectName": "Mimikko", "sessionName": "Ordinary candidate offline Home",
                           "video": False, "debug": False, "appiumLogs": False, "deviceLogs": False,
                           "networkLogs": False, "idleTimeout": 60}
    }}}


def journey(command, pause=time.sleep):
    def element(name):
        found = command("POST", "/elements", {"using": "id", "value": PKG + ":id/" + name})
        require(isinstance(found, list) and len(found) <= 1, "ambiguous-control")
        if found:
            token = found[0].get(EID, "")
            require(re.fullmatch(r"[a-zA-Z0-9-]{1,128}", token), "element-id")
            if command("GET", "/element/" + token + "/displayed") is True:
                return token
        return None

    def wait(check, name):
        for _ in range(12):
            if command("GET", "/appium/device/current_package") == PKG:
                result = check()
                if result:
                    return result
            pause(1)
        raise Blocked(name)

    wait(lambda: element("first_run_welcome_title"), "welcome")
    offline = wait(lambda: element("first_run_offline_exit"), "offline-exit")
    print("OBSERVED installed launcher-entry Welcome and offline exit", flush=True)
    command("POST", "/element/" + offline + "/click", {})
    wait(lambda: not element("first_run_offline_exit") and not element("service_grid")
         and element("workspace"), "offline-workspace")
    print("OBSERVED visible candidate Workspace after tapping the offline exit", flush=True)
    # Press the HOME key without requesting or assigning the system HOME role.
    try:
        command("POST", "/execute/sync", {"script": "mobile: pressKey", "args": [{"keycode": 3}]})
        for _ in range(6):
            foreground = command("GET", "/appium/device/current_package")
            if isinstance(foreground, str) and foreground and foreground != PKG:
                print("OBSERVED hardware HOME left the candidate (destination not qualified)", flush=True)
                break
            pause(1)
        else:
            print("NOT_OBSERVED hardware HOME leaving candidate", flush=True)
    except (ValueError, OSError):
        print("BLOCKED hardware HOME command or foreground observation", flush=True)
    print("NOT_RUN default HOME role assignment, original companion rendering, 2.7.6 comparison", flush=True)


def run(service, payload):
    devices = service.call(API, "GET", "/app-automate/devices.json")
    require(any(d.get("device") == MODEL and str(d.get("os_version")) in VERSIONS and
                str(d.get("os", "")).lower() == "android" and
                d.get("realMobile", d.get("real_mobile")) is True for d in devices), "real-device-unavailable")
    boundary = "candidate_" + os.urandom(16).hex()
    blob = (("--" + boundary + '\r\nContent-Disposition: form-data; name="file"; filename="candidate.apk"\r\n'
             "Content-Type: application/vnd.android.package-archive\r\n\r\n").encode() +
            payload + ("\r\n--" + boundary + "--\r\n").encode())
    app = service.call(API, "POST", "/app-automate/upload", blob, "multipart/form-data; boundary=" + boundary)["app_url"]
    app_id = require(isinstance(app, str) and re.fullmatch(r"bs://([A-Za-z0-9_-]{1,128})", app),
                     "upload-receipt").group(1)
    url = None
    cleanup_failed = False
    try:
        result = service.call(HUB, "POST", "/wd/hub/session", session_caps(app))["value"]
        sid = require(re.fullmatch(r"[A-Za-z0-9-]{1,128}", result["sessionId"]), "session-id").group()
        url = "/wd/hub/session/" + sid
        details = service.call(API, "GET", "/app-automate/sessions/" + sid + ".json")["automation_session"]
        require(details.get("app_details", {}).get("app_url") == app and details.get("device") == MODEL
                and details.get("os") == "android" and str(details.get("os_version")) in VERSIONS,
                "session-receipt")
        print("Provider matched the uploaded APK handle to a Google Pixel 7 / Android 13 session", flush=True)
        journey(lambda method, path, body=None: service.call(HUB, method, url + path, body)["value"])
    finally:
        if url is not None:
            try:
                service.call(HUB, "DELETE", url)
            except Exception:
                cleanup_failed = True
                print("BLOCKED cleanup: session-close-unconfirmed", file=sys.stderr, flush=True)
        try:
            receipt = service.call(API, "DELETE", "/app-automate/app/delete/" + app_id)
            require(isinstance(receipt, dict) and receipt.get("success") is True, "app-delete-receipt")
        except Exception:
            cleanup_failed = True
            print("BLOCKED cleanup: app-removal-unconfirmed", file=sys.stderr, flush=True)
        else:
            print("BrowserStack confirmed disposable APK removed", flush=True)
    # A failure in the try block propagates through cleanup. Only fail here when the
    # journey itself succeeded; then the fixed warnings above carry the cleanup detail.
    if cleanup_failed:
        raise Blocked("provider-cleanup")


def main(*args):
    if not (os.environ.get("GITHUB_EVENT_NAME") == "workflow_dispatch" and
            os.environ.get("GITHUB_REPOSITORY") == "Mustayot/Mimikko" and os.environ.get("GITHUB_REF") == "refs/heads/main"):
        raise Blocked("trusted-manual-main")
    area = Path(os.environ["RUNNER_TEMP"])
    payload = (area / "browserstack-candidate.apk").read_bytes()
    digest = (area / "candidate.sha256").read_text().strip()
    image_count, image_inventory = audit(payload, digest)
    print(f"Audited upload_sha256={digest} launcher_schema=verified "
          f"packaged_images={image_count} image_inventory_sha256={image_inventory}",
          flush=True)
    if args == ("--audit-only",):
        print("Audited candidate only; no BrowserStack request", flush=True)
    elif not args:
        run(Service(), payload)
    else:
        raise Blocked("invalid-mode")


if __name__ == "__main__":
    try:
        main(*sys.argv[1:])
    except Exception as exc:
        # Never echo credentials, provider bodies, session/app IDs, device logs or URLs.
        msg = str(exc) if isinstance(exc, Blocked) else "operation-or-response"
        sys.exit("BLOCKED candidate physical smoke: " + msg)
