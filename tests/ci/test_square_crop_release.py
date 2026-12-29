"""Run the M202 and M304 crop callbacks with a recorded animation clock."""
import re
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


class SquareCropReleaseTest(unittest.TestCase):
    def test_theme_donor_uses_the_same_crop_gesture_mode(self):
        caller = (ROOT / "reference/source/com/mimikko/user/function/skin/b.java").read_text(encoding="utf-8")
        dispatch = (ROOT / "archived/decoded/smali_classes3/def/bec.smali").read_text(encoding="utf-8")
        self.assertRegex(caller, r"bec\.a\(.*?\.getPath\(\).*?bhk\.gl\(.*?bhk\.gm\(.*?bhk\.gl\(.*?bhk\.gm\(")
        for signature in ("Landroid/app/Activity;Ljava/lang/String;IIII",
                          "Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;IIII"):
            branch = dispatch.split(".method public static a(" + signature + ")V", 1)[1].split(".end method", 1)[0]
            self.assertRegex(branch, r"const/4 p1, 0x3\s+\.line \d+\s+invoke-virtual \{p0, p1\}, .*->mY\(I\)")
            self.assertIn("->E(FF)", branch)

    def test_theme_donor_scale_ceiling_uses_both_frame_axes(self):
        donor = ROOT / "archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/view"
        crop = (donor / "CropImageView.smali").read_text(encoding="utf-8")
        limits = crop.split(".method private H(FF)V", 1)[1].split(".end method", 1)[0]
        self.assertEqual(limits.count("->width()F"), 2)
        self.assertEqual(limits.count("->height()F"), 2)
        self.assertEqual(limits.count("div-float/2addr"), 4)
        self.assertEqual(limits.count("->min(FF)F"), 3)
        self.assertRegex(limits, r"->cJA:F\s+mul-float p1, p1, p2\s+iput p1, p0, .*->aSr:F")
        self.assertRegex(crop, r"const/high16 p1, 0x41200000.*\n\s*\.line \d+\s+iput p1, p0, .*->cJA:F")

    def test_square_and_display_aspect_gestures_and_safe_done(self):
        view = (JAVA / "SquareCropView.java").read_text(encoding="utf-8")
        self.assertIn("confirm.use(view.coveredCrop())", view)
        self.assertIn("selection = selection.covered();", view)
        methods = re.findall(
            r"^    ((?:@Override )?(?:public|private) (?:boolean|void|SquareCrop) "
            r"(?:onTouchEvent|onWindowFocusChanged|cancelInput|stopCorrection|settle|coveredCrop|zoomAt|animateCrop|adjust)[(].*?\n    })",
            view, re.S | re.M,
        )
        self.assertTrue(any("onTouchEvent(" in method for method in methods))
        tap = re.search(r"^            @Override (public boolean onDoubleTap[(].*?\n            })",
                        view, re.M | re.S)
        self.assertIsNotNone(tap)
        callback = tap.group(1)
        probe = (ROOT / "tests/analysis/SquareCropReleaseProbe.java.in").read_text(encoding="utf-8")
        routes = "\n".join(methods).replace("@Override public ", "public ")
        routes = routes.replace("        super.onWindowFocusChanged(focused);\n", "")
        probe = probe.replace("$ROUTES", routes)
        probe = probe.replace("$TAP_CALLBACK", callback)
        screen = re.search(r"^    (static AlertDialog openScreen\(.*?\n    })", view, re.M | re.S)
        create = re.search(r"^        (SquareCropView view = new SquareCropView\([^;]+;)$", view, re.M)
        side = re.search(r"^    (private float side\(\).*?\n    })", view, re.M | re.S)
        self.assertIsNotNone(screen)
        self.assertIsNotNone(create)
        self.assertIsNotNone(side)
        probe = probe.replace("$SCREEN_ENTRY", screen.group(1))
        probe = probe.replace("$VIEW_CONSTRUCTION", create.group(1).replace("SquareCropView", "SquareCropReleaseProbe"))
        probe = probe.replace("$SIDE", side.group(1).replace(" side()", " measuredSide()"))
        with tempfile.TemporaryDirectory() as tmp:
            file = Path(tmp) / "SquareCropReleaseProbe.java"
            file.write_text(probe, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            JAVA / "SquareCrop.java", file], check=True)
            cases = [(), ("center",), ("translate",), ("zoom",), ("cover-zoom",),
                     ("wrap-drag",), ("wrap-pinch",), ("wrap-up",), ("theme",), ("theme-zoom",),
                     ("theme-tap-limit",), ("theme-tap-limit-land",), ("theme-pinch-limit",), ("theme-adjust-limit",)]
            cases.extend(("theme-tight", orientation, action)
                         for orientation in ("portrait", "landscape")
                         for action in ("pan", "rotate", "in", "out"))
            for case in cases:
                with self.subTest(case=case):
                    subprocess.run(["java", "-cp", tmp, "com.android.launcher3.SquareCropReleaseProbe",
                                    *case], check=True)
