"""Guard the real first-run repair and its refusal of unreviewed method bodies."""

import hashlib
import importlib.util
import os
from pathlib import Path
import shutil
import subprocess
import sys
import unittest


ROOT = Path(__file__).resolve().parents[2]
TOOL = ROOT / "tools/analysis/java-recovery.py"
SPEC = importlib.util.spec_from_file_location("java_recovery", TOOL)
recovery = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(recovery)


class GuideRecovery(unittest.TestCase):
    def test_full_checkout(self):
        if not shutil.which("java") and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Guide probe NOT_RUN: install a JDK 17+")
        result = subprocess.run([sys.executable, "-B", str(TOOL), "guide-probe", "--classes"],
                                cwd=ROOT, capture_output=True, timeout=360)
        self.assertEqual(result.returncode, 0, "Run the guide probe locally to investigate")
        self.assertTrue(b"raw: expected compilation failure" in result.stdout
                        and b"repaired: 3 methods compiled" in result.stdout
                        and b"36 descriptors matched; 108 profile cases" in result.stdout)

    def test_profile_checkout(self):
        if not shutil.which("java") and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Profile probe NOT_RUN: install a JDK 17+")
        result = subprocess.run([sys.executable, "-B", str(TOOL), "profile-probe"],
                                cwd=ROOT, capture_output=True, timeout=360)
        self.assertEqual(result.returncode, 0, "Run the profile probe locally to investigate")
        self.assertIn(b"84 descriptors matched; 216 edits", result.stdout)

    def test_profile_clone_is_not_the_synthetic_bridge(self):
        owner = "Lcom/mimikko/user/beans/UserInformation;"
        types = {"UserInformation": owner}
        java = "UserInformation->clone()Lorg/mimikko/launcher/ProfileProbe$UserInformation;"
        mapped = recovery.compiled_members([java], types, "ProfileProbe")
        self.assertEqual(mapped, {owner + "->clone()" + owner})
        self.assertNotIn(owner + "->clone()Ljava/lang/Object;", mapped)
        self.assertNotEqual(recovery.compiled_members([java], types), mapped)

    def test_wrong_overload_body_or_duplicate(self):
        signature = r"^\.method public a\(I\)V\n.*?^\.end method$"
        method = ".method public a(I)V\nreturn-void\n.end method"
        digest = hashlib.sha256(method.encode()).hexdigest()
        overload = method.replace("(I)", "(F)")
        self.assertEqual(recovery.pinned_method(overload + "\n" + method, signature, digest), method)
        for bad in (overload, method + "\n" + method, method.replace("return-void", "nop")):
            with self.assertRaises(ValueError):
                recovery.pinned_method(bad, signature, digest)

    def test_both_index_path_forms(self):
        for prefix in ("", "archived/decoded/"):
            path = "smali_classes3/def/awq.smali"
            self.assertEqual(path, recovery.smali_path({"smali_path": prefix + path}))

    def test_type_repair_skips_literals_and_comments(self):
        source = 'a instance = new a("a"); // a\n /* a */ ab other;'
        self.assertEqual(recovery.recover_type_names(source, {"a": "Guide"}),
                         'Guide instance = new Guide("a"); // a\n /* a */ ab other;')
        for bad in ({"a": "Guide", "b": "Guide"}, {"a": "b", "b": "c"}):
            with self.assertRaises(ValueError):
                recovery.recover_type_names(source, bad)

    def test_constructor_return_and_overload_are_not_interchangeable(self):
        types = {"Guide": "Ldef/a;", "Profile": "Ldef/b;"}
        profile = "Lorg/mimikko/launcher/WholeGuide$Profile;"
        raw = ["Guide-><init>()V", "Guide->a(I)V", "Guide->a([" + profile + ")" + profile]
        expected = {"Ldef/a;-><init>()V", "Ldef/a;->a(I)V", "Ldef/a;->a([Ldef/b;)Ldef/b;"}
        self.assertEqual(recovery.compiled_members(raw, types), expected)
        with self.assertRaises(ValueError):
            recovery.compiled_members(raw + raw, types)

    def test_index_cannot_escape_input_tree(self):
        with self.assertRaises(ValueError):
            recovery.indexed_text(ROOT / "reference/source", "../../AGENTS.md")
