"""Guard source recovery and its refusal of unreviewed method bodies."""

import hashlib
import importlib.util
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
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

    def test_classic_order_checkout(self):
        java = shutil.which("java")
        if not java and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Classic order probe NOT_RUN: install a JDK 17+")
        root = ROOT / "reference/source/com/mimikko"
        original = recovery.indexed_text(root, "mimikkoui/servant_service/ServantOrder.java")
        self.assertEqual(hashlib.sha256(original.encode()).hexdigest(),
                         "dd6a96a57f5662b5e1d640f0666ca231c25d88258b9a592b8d82be141e6715d4")
        dispatch = recovery.pinned_method(
            recovery.indexed_text(root, "live2d/view/a.java"),
            r"^    public void a\(ServantOrder servantOrder, boolean z\) \{.*?^    \}$",
            "729ee045119d11cff5204c4519f9c2abd74f9c564da97eb2ccf17669f72f5694")
        controller = recovery.indexed_text(root, "servant/service/ServantControllerService.java")
        admission = recovery.pinned_method(
            controller,
            r"^ +if \(jO != null && [^\n]+\{$",
            "072268acd1c3d44588c43e0b145ab49bf3e72922d956c8ed8ebdc06ad316f49e")
        selection = recovery.pinned_method(
            controller,
            r"^    public /\* synthetic \*/ List ak\(String str, String str2\) throws Exception \{.*?^    \}$",
            "e7708c8e6a06c3ed5f925247660589d9ca9b761595b3eeecc6fd1993291b19e0")
        draw = recovery.pinned_method(
            controller,
            r"^    public /\* synthetic \*/ ServantOrder a\(int i, String str, List list\) throws Exception \{.*?^    \}$",
            "465ad3b83733e9de9cfd883c3772342764f950b23ba1fb3c0cf110fd42926f15")
        # Link package-qualified lookups and the entity cast to the probe's in-memory doubles.
        selection = selection.replace("com.mimikko.servant.utils.a.jO", "category").replace(
            "com.mimikko.common.utils.eventbus.a.XT().h(atf.bIw, str);", "throw new AssertionError();")
        selection += "\n" + draw.replace("(ServantAction)", "(Row)")
        template = (ROOT / "tests/analysis/ClassicOrderProbe.java.in").read_text(encoding="utf-8")
        app = ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicSession.java"
        inputs = {
            "ServantOrder.java": original,
            "ClassicSession.java": app.read_text(encoding="utf-8"),
            "ClassicActions.java": app.with_name("ClassicActions.java").read_text(encoding="utf-8"),
            **{name + ".java": app.with_name(name + ".java").read_text(encoding="utf-8")
               for name in ("ClassicPlaybackProof", "ClassicVerifiedFiles", "ClassicAppearance",
                            "ClassicVoiceProfile", "ClassicGaze")},
            "ClassicOrderProbe.java": template.replace("/*DISPATCH*/", dispatch).replace(
                "/*ADMISSION*/", admission + " return true; }").replace("/*SELECTION*/", selection),
            # Link Android signatures only: no parcel serialization in this comparison.
            "Parcelable.java": """package android.os; public interface Parcelable {
                int describeContents(); void writeToParcel(Parcel p, int flags);
                interface Creator<T> { T createFromParcel(Parcel p); T[] newArray(int n); }
            }""",
            "Parcel.java": """package android.os; public abstract class Parcel {
                public abstract long readLong(); public abstract String readString();
                public abstract int readInt(); public abstract byte readByte();
                public abstract void writeLong(long n); public abstract void writeString(String s);
                public abstract void writeInt(int n); public abstract void writeByte(byte b);
            }""",
        }
        with tempfile.TemporaryDirectory(prefix="order-probe-") as tmp:
            directory = Path(tmp) / "classes"
            self.assertEqual(recovery.compile_probe(java, directory, inputs).returncode, 0)
            result = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.companion.ClassicOrderProbe"],
                                    cwd=directory, capture_output=True, timeout=20)
        self.assertEqual(result.returncode, 0, "Classic order replay diverged")
        self.assertEqual(result.stdout.strip(), b"72 dispatch; 108 admission; 1080 selection")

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
