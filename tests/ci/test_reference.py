"""Check only the pinned L1 file and its first-run manifest; never print SDK dumps."""

import hashlib
import os
from pathlib import Path
import sys
import unittest
from xml.etree import ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import ci


L1 = "upstream/official-2.7.6.apk"
# Signer certificate, not the public key digest, file hash or subject. See lineage §2.1.
CERT = "8382b5a77e93c499f900b19c03ffea5bf85b4c18108655519f9be84169deb101"
ANDROID = "{http://schemas.android.com/apk/res/android}"
PACKAGE = "com.mimikko.mimikkoui"


def signer_matches(report):
    lines = [line.strip() for line in report.splitlines()
             if line.startswith("Signer #") and "certificate SHA-256 digest:" in line]
    return len(lines) == 1 and lines[0].lower() == "signer #1 certificate sha-256 digest: " + CERT


def entry_matches(activity, category):
    for intent in activity.findall("intent-filter"):
        actions = {a.get(ANDROID + "name") for a in intent.findall("action")}
        categories = {c.get(ANDROID + "name") for c in intent.findall("category")}
        if ("android.intent.action.MAIN" in actions
                and "android.intent.category." + category in categories
                and "android.intent.category.DEFAULT" in categories):
            return True
    return False


def check_manifest(root):
    ci.require(root.tag == "manifest" and root.get("package") == PACKAGE
               and root.get(ANDROID + "versionName") == "2.7.6"
               and root.get(ANDROID + "versionCode") == "8894", "L1 package/version mismatch")
    sdk = root.find("uses-sdk")
    ci.require(sdk is not None and sdk.get(ANDROID + "minSdkVersion") == "19"
               and sdk.get(ANDROID + "targetSdkVersion") == "28", "L1 SDK mismatch")
    print("L1 package, version and SDK pins matched")

    def activity(suffix):
        matches = [node for node in root.findall("application/activity")
                   if node.get(ANDROID + "name") == PACKAGE + suffix]
        ci.require(len(matches) == 1, "Missing or ambiguous L1 first-run activity")
        return matches[0]

    icon = activity(".launcher3.MimikkoStartActivity")
    home = activity(".launcher3.customization.MimikkoLauncher")
    ci.require(entry_matches(icon, "LAUNCHER") and entry_matches(home, "HOME"),
               "L1 M46/M56 entry filters differ")
    prefix = ".feature_launcher_init.activity."
    guide = activity(prefix + "GuideActivity")
    prepare = activity(prefix + "NewFeaturesActivity")
    for node in (home, guide, prepare):
        ci.require(node.get(ANDROID + "launchMode") in ("singleTask", "2")
                   and node.get(ANDROID + "screenOrientation") in ("portrait", "1"),
                   "L1 task mode or orientation differs")
    for node, history in ((guide, "false"), (prepare, "true")):
        ci.require(node.get(ANDROID + "finishOnTaskLaunch") == "true"
                   and node.get(ANDROID + "noHistory") == history, "L1 guide/preparation history differs")
    print("L1 M46/M56 filters, M56/M143/M144 modes and M143/M144 task flags matched")


class ReferenceIdentity(unittest.TestCase):
    def test_pinned_l1(self):
        if not os.environ.get("ANDROID_HOME") and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("L1 verification NOT_RUN: set ANDROID_HOME to a complete SDK")
        sdk = Path(os.environ["ANDROID_HOME"])
        signer = sdk / "build-tools/35.0.0" / ("apksigner.bat" if os.name == "nt" else "apksigner")
        analyzer = sdk / "cmdline-tools/latest/bin" / ("apkanalyzer.bat" if os.name == "nt" else "apkanalyzer")
        apk = ci.ROOT / L1
        self.assertTrue(apk.stat().st_size == 75853825
                        and hashlib.sha256(apk.read_bytes()).hexdigest() == ci.APK_HASHES[L1],
                        "Wrong L1 file; SDK inspection stopped")
        self.assertTrue(signer_matches(ci.capture(str(signer), "verify", "--print-certs", str(apk))),
                        "L1 signer count or certificate digest differs")
        print("L1 bytes, signature verification and single certificate pin matched")
        check_manifest(ET.fromstring(ci.capture(str(analyzer), "manifest", "print", str(apk))))

    def test_reject_other_or_multiple_certificates(self):
        line = "Signer #1 certificate SHA-256 digest: "
        self.assertTrue(signer_matches(line + CERT))
        self.assertFalse(signer_matches(line + "0" * 64))
        self.assertFalse(signer_matches(line + CERT + "\n" + line.replace("#1", "#2") + CERT))
        self.assertFalse(signer_matches("Signer #1 public key SHA-256 digest: " + CERT))

    def test_do_not_join_split_filters(self):
        activity = ET.Element("activity")
        intent = ET.SubElement(activity, "intent-filter")
        ET.SubElement(intent, "action", {ANDROID + "name": "android.intent.action.MAIN"})
        other = ET.SubElement(activity, "intent-filter")
        for category in ("HOME", "DEFAULT"):
            ET.SubElement(other, "category", {ANDROID + "name": "android.intent.category." + category})
        self.assertFalse(entry_matches(activity, "HOME"))
        intent.extend(other)
        self.assertTrue(entry_matches(activity, "HOME"))
        self.assertFalse(entry_matches(activity, "LAUNCHER"))
