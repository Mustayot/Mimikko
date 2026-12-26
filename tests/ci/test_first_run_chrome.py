"""Compile the actual M143/M144 window adapter against a stateful Android host double."""
import pathlib
import shutil
import subprocess
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
PKG = ROOT / "app/src/main/java/org/mimikko/launcher"


class FirstRunChrome(unittest.TestCase):
    def test_window_owner_at_real_mounts(self):
        owner = (PKG / "FirstRun.java").read_text()
        initial = owner[owner.index("private void open()"):owner.index("private void beginColdPreparation()")]
        self.assertIn("if (original && entry == GuidePresenter.Entry.GUIDE)", initial)
        self.assertLess(initial.index("FirstRunWindow.bind(window, true)"), initial.index("dialog.show()"))
        panel = owner[owner.index("PreparationPanel(Context context)"):owner.index("void checking()")]
        self.assertLess(panel.index("FirstRunWindow.bind(dialog.getWindow(), false)"), panel.index("inflate("))
        self.assertNotIn("home.getWindow()", initial + panel)

    def test_fullscreen_ownership_and_insets(self):
        sources = {
            "android/graphics/Color.java": "package android.graphics; public class Color {public static final int TRANSPARENT=0;}",
            "android/graphics/drawable/ColorDrawable.java": """package android.graphics.drawable;
            public class ColorDrawable {public final int color; public ColorDrawable(int c){color=c;}}""",
            "android/view/WindowManager.java": """package android.view; public interface WindowManager {
            class LayoutParams {public static final int FLAG_FULLSCREEN=1024, FLAG_TRANSLUCENT_STATUS=0x4000000,
            FLAG_SHOW_WALLPAPER=0x100000,FLAG_DIM_BEHIND=2,
            FLAG_TRANSLUCENT_NAVIGATION=0x8000000,FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS=0x80000000;} }""",
            "android/view/View.java": """package android.view; public class View {
            public static final int SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN=1024,SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION=512,
            SYSTEM_UI_FLAG_LAYOUT_STABLE=256; public int flags=16, requests;
            public int getSystemUiVisibility(){return flags;} public void setSystemUiVisibility(int value){flags=value;}
            public void requestApplyInsets(){requests++;}}""",
            "android/view/Window.java": """package android.view; public class Window {
            public int bits=0x0c002400, status=-1,nav=-1; public View view=new View();
            public int background=-1;
            public void setBackgroundDrawable(android.graphics.drawable.ColorDrawable d){background=d.color;}
            public void setFlags(int set,int mask){bits=(bits & ~mask)|(set & mask);}
            public void setStatusBarColor(int c){status=c;} public void setNavigationBarColor(int c){nav=c;}
            public View getDecorView(){return view;}}""",
            "org/mimikko/launcher/Probe.java": """package org.mimikko.launcher;
            import android.view.Window; class Probe {
            static void check(boolean b){if(!b)throw new AssertionError();}
            public static void main(String[] args){Window guide=new Window(),cold=new Window();
            FirstRunWindow.bind(guide,true);
            check(guide.bits==0x80002400 && guide.view.flags==0x710 && guide.view.requests==1
                && guide.status==0 && guide.nav==0);
            check(guide.background==-1);
            cold.bits |= 2;
            FirstRunWindow.bind(guide,false); FirstRunWindow.bind(cold,false);
            check(guide.background==0 && cold.background==0);
            check(guide.bits==0x80102000 && guide.bits==cold.bits && guide.view.flags==cold.view.flags
                && cold.view.flags==0x710 && cold.status==0 && cold.nav==0);
            check(guide.view.requests==2 && cold.view.requests==1);
            }}""",
        }
        with tempfile.TemporaryDirectory() as root:
            files = []
            for path, code in sources.items():
                f = pathlib.Path(root) / path
                f.parent.mkdir(parents=True, exist_ok=True)
                f.write_text(code)
                files.append(str(f))
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options", "-d", root, str(PKG / "FirstRunWindow.java")] + files,
                           check=True)
            subprocess.run(["java", "-cp", root, "org.mimikko.launcher.Probe"], check=True)
