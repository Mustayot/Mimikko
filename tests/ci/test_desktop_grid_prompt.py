"""Source-linked M163 prompt and synthetic same-window reflow consent."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
SRC = APP / "java/com/android/launcher3"
A = "{http://schemas.android.com/apk/res/android}"


class DesktopGridPromptTest(unittest.TestCase):
    def test_ordinary_route_reuses_donor_choice_panel(self):
        launcher = (SRC / "DesktopTools.java").read_text()
        settings = (SRC / "DesktopSizingSettings.java").read_text()
        prompt = (SRC / "DesktopGridPrompt.java").read_text()
        self.assertIn("desktopSizing = new DesktopSizingSettings(this, body)", launcher)
        self.assertIn("desktopSizing.saveChanges()", launcher)
        self.assertIn("layout.setOnClickListener(view -> grids.open())", settings)
        self.assertIn("grids.close(); // DesktopTools.onPause", settings)
        self.assertIn("grids.invalidateIfChanged()", settings)
        self.assertIn("R.layout.launcher_choice_panel", prompt)
        self.assertIn("R.layout.launcher_choice_item", prompt)
        self.assertIn("index == checked) return;", prompt)
        self.assertEqual(prompt.count("desktopGridChange().apply("), 1)
        self.assertIn("getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener", prompt)
        self.assertIn("app.getInvariantDeviceProfile() == expected", prompt)
        panel = ET.parse(APP / "res/layout/launcher_choice_panel.xml").getroot()
        self.assertEqual(panel[1].tag, "ListView")
        self.assertEqual(panel[2].get(A+"id"), "@+id/launcher_choice_cancel")
        item = ET.parse(APP / "res/layout/launcher_choice_item.xml").getroot()
        self.assertEqual(item.get(A+"drawableStart"), "?android:attr/listChoiceIndicatorSingle")

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_real_picker_and_reflow_handoff_against_synthetic_views(self):
        doubles = {
            "PlatformR": """package android; public final class R { public static class color {public static final int transparent=1;}
                    public static class string {public static final int cancel=2,ok=3;}
                }""",
            "Context": """package android.content;
                public class Context {
                    public Resources getResources(){return new Resources();}
                    public static class Resources {
                        public Resources getDisplayMetrics(){return this;}
                        public float density=1;
                        public int widthPixels=225;
                    }
                }""",
            "Activity": """package android.app;
                public class Activity extends android.content.Context {
                    public boolean finishing,destroyed;
                    public boolean isFinishing(){return finishing;}
                    public boolean isDestroyed(){return destroyed;}
                    public String getString(int id,Object... args){
                        return args.length==2? args[0]+"×"+args[1] : "grid";
                    }
                    public android.view.LayoutInflater getLayoutInflater(){return new android.view.LayoutInflater();}
                }""",
            "View": """package android.view;
                public class View {
                    public boolean attached=true, shown=true, focus=true, enabled=true;
                    public java.util.function.Consumer<View> action;
                    public boolean isAttachedToWindow(){return attached;}
                    public boolean isShown(){return shown;}
                    public boolean hasWindowFocus(){return focus;}
                    public void setEnabled(boolean value){enabled=value;}
                    public void setOnClickListener(java.util.function.Consumer<View> value){action=value;}
                    public void tap(){action.accept(this);}
                    public <T extends View> T findViewById(int id){return null;}
                }""",
            "ViewGroup": """package android.view;
                public class ViewGroup extends View {
                    public static class LayoutParams { public static final int WRAP_CONTENT=-2; }
                }""",
            "Window": """package android.view;
                public class Window {
                    public View decor=new View();
                    public int w,h,bg;
                    public View getDecorView(){return decor;}
                    public void setBackgroundDrawableResource(int id){bg=id;}
                    public void setLayout(int a,int b){w=a; h=b;}
                }""",
            "WindowManager": """package android.view;
                public class WindowManager {
                    public static class BadTokenException extends RuntimeException {}
                }""",
            "LayoutInflater": """package android.view;
                import android.widget.*;
                public class LayoutInflater {
                    public View inflate(int id,ViewGroup root){return new Board();}
                    public static class Board extends View {
                        public final TextView title=new TextView();
                        public final ListView list=new ListView();
                        public final View cancel=new View();
                        @Override @SuppressWarnings("unchecked") public <T extends View> T findViewById(int id) {
                            return (T)(id==101 ? title:id==102 ? list:cancel);
                        }
                    }
                }""",
            "TextView": """package android.widget;
                public class TextView extends android.view.View {
                    public int text; public void setText(int i){text=i;}
                }""",
            "ListView": """package android.widget;
                import android.view.View;
                public class ListView extends View {
                    public static final int CHOICE_MODE_SINGLE=1;
                    public interface Click {void accept(View parent,View item,int index,long id);}
                    public int mode,checked=-1,selected=-1;
                    public ArrayAdapter<?> adapter;
                    public Click callback;
                    public void setChoiceMode(int value){mode=value;}
                    public void setAdapter(ArrayAdapter<?> value){adapter=value;}
                    public void setItemChecked(int i,boolean yes){checked=yes?i:-1;}
                    public void setSelection(int i){selected=i;}
                    public void setOnItemClickListener(Click cb){callback=cb;}
                    public void choose(int i){callback.accept(this,new View(),i,i);}
                }""",
            "ArrayAdapter": """package android.widget;
                public class ArrayAdapter<T> {
                    public final T[] values;
                    public ArrayAdapter(android.content.Context c,int layout,T[] items){values=items;}
                }""",
            "Toast": """package android.widget;
                public class Toast {
                    public static final int LENGTH_LONG=1;
                    public static int count;
                    public static Toast makeText(android.content.Context c,int text,int length){return new Toast();}
                    public void show(){count++;}
                }""",
            "AlertDialog": """package android.app;
                import android.view.*;
                import java.util.function.Consumer;
                public class AlertDialog {
                    public static final int BUTTON_POSITIVE=-1;
                    public static AlertDialog visible;
                    public static boolean failNext;
                    public View panel;
                    public final View positive=new View(), negative=new View();
                    public final Window window=new Window();
                    public boolean shown,outside=true;
                    public int message;
                    private Consumer<AlertDialog> dismissed;
                    public boolean isShowing(){return shown;}
                    public Window getWindow(){return window;}
                    public View getButton(int i){return positive;}
                    public void setCanceledOnTouchOutside(boolean value){outside=value;}
                    public void setOnDismissListener(Consumer<AlertDialog> action){dismissed=action;}
                    public void show(){
                        if(failNext){failNext=false;throw new WindowManager.BadTokenException();}
                        shown=true;visible=this;
                    }
                    public void dismiss(){if(shown){shown=false;if(dismissed!=null)dismissed.accept(this);}}
                    public static class Builder {
                        final AlertDialog dialog=new AlertDialog();
                        public Builder(Activity c){}
                        public Builder setView(View v){dialog.panel=v;return this;}
                        public Builder setTitle(CharSequence t){return this;}
                        public Builder setMessage(int msg){dialog.message=msg;return this;}
                        public Builder setNegativeButton(int id,Object callback){
                            dialog.negative.setOnClickListener(v->dialog.dismiss());return this;
                        }
                        public Builder setPositiveButton(int id,Object callback){return this;}
                        public AlertDialog create(){return dialog;}
                    }
                }""",
            "LauncherAppState": """package com.android.launcher3;
                import java.util.*;
                import java.util.function.Consumer;
                class LauncherAppState {
                    final DesktopGridChange change=new DesktopGridChange();
                    InvariantDeviceProfile profile=new InvariantDeviceProfile();
                    InvariantDeviceProfile getInvariantDeviceProfile(){return profile;}
                    DesktopGridChange desktopGridChange(){return change;}
                }
                class InvariantDeviceProfile {int numRows=5,numColumns=4;}
                class DesktopGridChange {
                    List<ClassicGridProfile> choices=ClassicGridProfile.offered(160,320);
                    int writes;
                    boolean choose=true;
                    Consumer<DesktopGridStore.Result> callback;
                    ClassicGridProfile target;
                    boolean canChoose(){return choose;}
                    List<ClassicGridProfile> options(){return choices;}
                    void apply(ClassicGridProfile p,Consumer<DesktopGridStore.Result> cb){
                        writes++;target=p;callback=cb;
                    }
                }
                class DesktopGridStore { enum Result { BLOCKED, STALE, APPLIED } }
                class R {
                    public static class layout {
                        static final int launcher_choice_panel=30,launcher_choice_item=31;
                    }
                    public static class id {
                        static final int launcher_choice_title=101,launcher_choice_items=102,launcher_choice_cancel=103;
                    }
                    public static class string {
                        static final int desktop_grid_dimensions=1,desktop_grid_title=2,desktop_sizing_grid=3,
                                desktop_grid_confirmation=4,desktop_grid_unchanged=5;
                    }
                }""",
        }
        # R must be public to match the Android SDK's cross-package name.
        doubles["PlatformR"] = doubles["PlatformR"].replace("final class PlatformR {}\n                class R", "public final class R")
        with tempfile.TemporaryDirectory() as name:
            folder = Path(name)
            fake = []
            for cls, source in doubles.items():
                p = folder / ("R.java" if cls == "PlatformR" else f"{cls}.java")
                p.write_text(source)
                fake.append(p)
            probe = folder / "DesktopGridPromptProbe.java"
            probe.write_text((ROOT / "tests/analysis/DesktopGridPromptProbe.java.in").read_text())
            java = shutil.which("java")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", name,
                            SRC / "DesktopGridPrompt.java", SRC / "ClassicGridProfile.java",
                            *fake, probe], check=True, timeout=30)
            subprocess.run([java, "-cp", name, "com.android.launcher3.DesktopGridPromptProbe"],
                           check=True, timeout=20)
