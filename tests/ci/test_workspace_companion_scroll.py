"""M165 option on the bounds of the exact current Home topology; no Android/device claims."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main/java"
LAUNCHER = MAIN / "com/android/launcher3"


class WorkspaceCompanionScroll(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_draw_and_snap_on_both_home_topologies(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        owner, = re.findall(r"(?m)^\+(    public long companionScreenId\(\) \{\n"
                            r"\+.*\n\+    \})$", patch)
        owner = owner.replace("\n+", "\n")
        self.assertIn("return mBoundCompanionTopology", owner)
        reference = (ROOT / "reference/source/com/mimikko/mimikkoui/launcher3/customization"
                     "/workspace/MimikkoWorkspace.java").read_text(encoding="utf-8")
        self.assertIn("if (c == 1000)", reference)
        self.assertIn("return this.ctZ.amI();", reference)
        self.assertIn("if (!amr() || !amq())", reference)
        template = (ROOT / "tests/analysis/WorkspaceCompanionScrollProbe.java.in").read_text(encoding="utf-8")
        sources = [LAUNCHER / (name + ".java") for name in (
            "WorkspacePageEffects", "WorkspaceMotion", "CompanionPageTopology")]
        sources.append(MAIN / "org/mimikko/launcher/companion/HomePages.java")
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory(prefix="mimikko-companion-scroll-") as directory:
            work = Path(directory)

            def stage(relative, text):
                target = work / relative
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(text, encoding="utf-8")
                return target

            files = [stage("WorkspaceCompanionScrollProbe.java", template.replace("$OWNER", owner))]
            files += [
                stage("android/os/Build.java", "package android.os; public class Build {"
                      " public static class VERSION { public static final int SDK_INT=35; }}"),
                stage("android/util/DisplayMetrics.java", "package android.util; public class DisplayMetrics {"
                      " public float density=2; public int widthPixels=800; }"),
                stage("android/view/View.java", """package android.view;
public class View {
    public static final int VISIBLE=0;
    public Object parent;
    public int left;
    private float alpha=.85f, x=13, y=9, scaleX=1, scaleY=1, rotation, rotationX, rotationY,
        pivotX=200, pivotY=350, camera=1280;
    private boolean pivotSet;
    public Object getParent(){return parent;}
    public int getLeft(){return left;}
    public int getRight(){return left+400;}
    public int getMeasuredWidth(){return 400;}
    public int getMeasuredHeight(){return 700;}
    public int getVisibility(){return VISIBLE;}
    public float getAlpha(){return alpha;} public void setAlpha(float v){alpha=v;}
    public float getTranslationX(){return x;} public void setTranslationX(float v){x=v;}
    public float getTranslationY(){return y;} public void setTranslationY(float v){y=v;}
    public float getScaleX(){return scaleX;} public void setScaleX(float v){scaleX=v;}
    public float getScaleY(){return scaleY;} public void setScaleY(float v){scaleY=v;}
    public float getRotation(){return rotation;} public void setRotation(float v){rotation=v;}
    public float getRotationX(){return rotationX;} public void setRotationX(float v){rotationX=v;}
    public float getRotationY(){return rotationY;} public void setRotationY(float v){rotationY=v;}
    public float getPivotX(){return pivotX;} public void setPivotX(float v){pivotX=v;pivotSet=true;}
    public float getPivotY(){return pivotY;} public void setPivotY(float v){pivotY=v;pivotSet=true;}
    public boolean isPivotSet(){return pivotSet;}
    public void resetPivot(){pivotSet=false;pivotX=200;pivotY=350;}
    public float getCameraDistance(){return camera;} public void setCameraDistance(float v){camera=v;}
}
"""),
            ]
            subprocess.run(compiler + ["-d", directory] + [str(p) for p in sources + files],
                           check=True, timeout=35)
            subprocess.run(["java", "-cp", directory, "com.android.launcher3.WorkspaceCompanionScrollProbe"],
                           check=True, timeout=35)
