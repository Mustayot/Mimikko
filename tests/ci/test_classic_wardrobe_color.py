"""Exercise the native M122 color rows with Android dialog/adapter peers."""
from pathlib import Path
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
RES = ROOT / "app/src/main/res"
NS = "{http://schemas.android.com/apk/res/android}"

DOUBLES = {
    "android/content/Context": """package android.content;
        public class Context {}""",
    "android/content/DialogInterface": """package android.content;
        public interface DialogInterface {
            void dismiss();
            interface OnClickListener { void onClick(DialogInterface dialog, int position); }
        }""",
    "android/view/View": """package android.view;
        public class View {
            public boolean attached=true, focused=true;
            public boolean isAttachedToWindow() { return attached; }
            public boolean hasWindowFocus() { return focused; }
            public View getResources() { return this; }
            public View getDisplayMetrics() { return this; }
            public float density=2;
        }""",
    "android/view/ViewGroup": """package android.view;
        public class ViewGroup extends View {}""",
    "android/widget/CheckedTextView": """package android.widget;
        import android.graphics.drawable.GradientDrawable;
        public class CheckedTextView extends android.view.View {
            public int ink;
            public GradientDrawable lead=new GradientDrawable(), trail;
            public void setTextColor(int ink) { this.ink=ink; }
            public GradientDrawable[] getCompoundDrawablesRelative() {
                return new GradientDrawable[]{lead,null,trail,null};
            }
            public void setCompoundDrawablesRelative(GradientDrawable a, GradientDrawable b,
                    GradientDrawable c, GradientDrawable d) { lead=a; trail=c; }
        }""",
    "android/graphics/drawable/GradientDrawable": """package android.graphics.drawable;
        public class GradientDrawable {
            public static final int OVAL=1;
            public int color;
            public void setShape(int shape) {}
            public void setColor(int color) { this.color=color; }
            public void setStroke(int width, int ink) {}
            public void setBounds(int a,int b,int c,int d) {}
        }""",
    "android/graphics/Color": """package android.graphics;
        public class Color {
            public static int alpha(int color) { return color>>>24; }
            static double linear(int c) {
                double n=c/255d;
                return n < .04045 ? n/12.92 : Math.pow((n+.055)/1.055,2.4);
            }
            public static float luminance(int c) {
                return (float)(.2126*linear((c>>>16)&255)+.7152*linear((c>>>8)&255)+.0722*linear(c&255));
            }
        }""",
    "android/widget/ArrayAdapter": """package android.widget;
        import android.content.Context;
        import android.view.*;
        import java.util.List;
        public class ArrayAdapter<T> {
            public final List<T> rows;
            public ArrayAdapter(Context context,int res,List<T> rows) { this.rows=rows; }
            public View getView(int n,View recycle,ViewGroup parent) {
                return recycle==null ? new CheckedTextView() : recycle;
            }
        }""",
    "android/widget/ListView": """package android.widget;
        public class ListView extends android.view.View {
            public int checked=-1;
            public void setItemChecked(int index,boolean value) { checked=value? index : -1; }
        }""",
    "android/app/AlertDialog": """package android.app;
        import android.content.*;
        import android.widget.*;
        public class AlertDialog implements DialogInterface {
            public final ListView list=new ListView();
            public ArrayAdapter<?> adapter;
            public DialogInterface.OnClickListener select;
            public boolean shown;
            public boolean isShowing() { return shown; }
            public void dismiss() { shown=false; }
            public ListView getListView() { return list; }
            public void click(int index) {
                list.setItemChecked(index,true);
                select.onClick(this,index);
            }
            public static class Builder {
                final AlertDialog dialog=new AlertDialog();
                public Builder(Context c) {}
                public Builder setTitle(int res) { return this; }
                public Builder setNegativeButton(int res, DialogInterface.OnClickListener l) { return this; }
                public Builder setSingleChoiceItems(ArrayAdapter<?> rows,int selected,
                        DialogInterface.OnClickListener listener) {
                    dialog.adapter=rows;
                    dialog.list.checked=selected;
                    dialog.select=listener;
                    return this;
                }
                public AlertDialog create() { return dialog; }
            }
        }""",
    "android/R": """package android; public class R {
        public static class string { public static final int cancel=1; }
    }""",
    "com/android/launcher3/R": """package com.android.launcher3; public class R {
        public static class layout { public static final int classic_wardrobe_color_row=1; }
        public static class string { public static final int classic_wardrobe_color=2; }
    }""",
}
PROBE = """package org.mimikko.launcher.companion;
import android.app.AlertDialog;
import android.content.Context;
import android.widget.CheckedTextView;
import java.util.*;
class ColorProbe {
    static class ClassicReadiness {
        static class Snapshot {
            final ClassicWardrobe.Binding wardrobe;
            Snapshot(ClassicWardrobe.Binding wardrobe) { this.wardrobe=wardrobe; }
            ClassicWardrobe.Binding wardrobe() { return wardrobe; }
        }
    }
    enum Row { COLOR, OUTFIT, ASSISTANT }
    static class ClassicWardrobe {
        static class Look {}
        static class Catalog {
            final Look look;
            List<Choice> palette=Collections.emptyList();
            Catalog(Look look) { this.look=look; }
            List<Choice> colors(Look queried) {
                check(queried==look,"row used a different look's palette");
                return palette;
            }
        }
        static class Binding {
            final Look current;
            final Catalog catalog;
            Binding(Look current) { this.current=current; catalog=new Catalog(current); }
            Look appearance() { return current; }
        }
        static class Choice {
            final Look look=new Look();
            final String color="same visible label";
            final int swatchArgb;
            Choice(int swatchArgb) { this.swatchArgb=swatchArgb; }
        }
    }
    static class Home {
        AlertDialog shown;
        ClassicWardrobe.Choice selection;
        boolean owned=true, qualified=true, admit=false;
        int requests;
        Object wardrobeOrigin=new Object(), passiveWardrobe;
        final int wardrobeOriginPage=3;
        static class Workspace {
            int page=3;
            int getCurrentPage() { return page; }
        }
        final Workspace workspace=new Workspace();
        static class Session { ClassicReadiness.Snapshot snapshot; }
        final Session classic=new Session();
        Context getContext() { return new Context(); }
        void showWardrobeDialog(AlertDialog dialog) { shown=dialog; shown.shown=true; }
        boolean ownsWardrobeDialog(android.content.DialogInterface d) { return owned && shown==d; }
        boolean hasClassicWardrobe() { return qualified; }
        ClassicWardrobe.Binding profileBinding() {
            return classic.snapshot == null ? null : classic.snapshot.wardrobe();
        }
        boolean startSelection(ClassicReadiness.Snapshot s,ClassicWardrobe.Choice c, Object role, Object voice,
                Object preparation, boolean returnColor) {
            check(role==null && voice==null && preparation==null && returnColor, "wrong palette selection path");
            requests++;
            if (!admit) return false;
            selection=c;
            return true;
        }
        /* PRODUCTION ENTRY */
    }
    static void check(boolean ok, String why) { if (!ok) throw new AssertionError(why); }
    static void preflightRefusal(Home home, String why) {
        home.shown.click(0);
        check(home.shown.list.checked==1 && home.requests==0 && home.shown.shown,why);
    }
    public static void main(String[] args) {
        Home home=new Home();
        ClassicWardrobe.Choice first=new ClassicWardrobe.Choice(0xff223344);
        ClassicWardrobe.Choice second=new ClassicWardrobe.Choice(0xff334455);
        List<ClassicWardrobe.Choice> palette=Arrays.asList(first,second);
        ClassicWardrobe.Binding current=new ClassicWardrobe.Binding(second.look);
        ClassicReadiness.Snapshot base=new ClassicReadiness.Snapshot(current);
        check(home.offersAppearanceActions(Row.COLOR), "missing-catalog preparation entry changed");
        home.classic.snapshot=base;
        current.catalog.palette=Collections.singletonList(second);
        check(!home.offersAppearanceActions(Row.COLOR) && home.offersAppearanceActions(Row.OUTFIT)
                && home.offersAppearanceActions(Row.ASSISTANT), "qualified singleton profile row availability");

        // The donor makes a one-color current outfit read-only. If an old row
        // still reaches the receiver, it must not reload that active model.
        home.admit=true;
        home.openColors(base,current,Collections.singletonList(second));
        if (home.shown != null) home.shown.click(0);
        check(home.shown==null && home.requests==0,
                "single-color Home opened a picker and requested a replacement: " + home.requests);
        home.openColors(base,current,Collections.emptyList());
        check(home.shown==null && home.requests==0, "empty Home palette opened a picker");
        home.admit=false;
        current.catalog.palette=palette;
        check(home.offersAppearanceActions(Row.COLOR) && home.openColors(base,current,palette),
                "a multi-color owned outfit did not offer the real picker");
        check(home.shown.list.checked==1,"Home must project the exact committed appearance");
        home.owned=false;
        preflightRefusal(home,"stale Home owner");
        home.owned=true;
        home.qualified=false;
        preflightRefusal(home,"lost qualification");
        home.qualified=true;
        home.classic.snapshot=new ClassicReadiness.Snapshot(current);
        preflightRefusal(home,"replaced catalog");
        home.classic.snapshot=base;
        home.workspace.page=4;
        preflightRefusal(home,"left source page");
        home.workspace.page=3;
        home.shown.click(0);
        check(home.requests==1 && home.selection==null && home.shown.shown && home.shown.list.checked==1,
                "false admission closed the owned sheet or changed its mark");
        home.admit=true;
        home.shown.click(0);
        check(home.requests==2 && home.selection==first && !home.shown.shown,
                "real Home route did not hand off exact row");
        home.openColors(base,current,palette);
        home.shown.click(1);
        check(home.requests==3 && home.selection==second && !home.shown.shown,
                "the explicitly checked color stopped being selectable in a true choice");

        Object a = new Object(), b = new Object(), c = new Object();
        List<ClassicWardrobeColorSheet.Row<Object>> rows = new ArrayList<>(Arrays.asList(
            new ClassicWardrobeColorSheet.Row<>(a,"same label",0xff440000),
            new ClassicWardrobeColorSheet.Row<>(b,"same label",0xffe5e5e5),
            new ClassicWardrobeColorSheet.Row<>(c,"no swatch",null)));
        List<Object> attempts=new ArrayList<>();
        AlertDialog dialog=ClassicWardrobeColorSheet.create(
            new Context(),rows,0,(owner, choice) -> { attempts.add(choice); return choice==c; });
        rows.clear();
        check(dialog.adapter.rows.size()==3 && dialog.list.checked==0 && attempts.isEmpty(),"initial order");
        CheckedTextView row=(CheckedTextView)dialog.adapter.getView(0,null,null);
        Object marker=row.lead;
        check(row.ink==0xff440000 && row.trail==null,"dark donor tint");
        row=(CheckedTextView)dialog.adapter.getView(1,row,null);
        check(row.ink==0xff333333 && row.trail.color==0xffe5e5e5 && row.lead==marker,"contrast fallback");
        row=(CheckedTextView)dialog.adapter.getView(2,row,null);
        check(row.ink==0xff333333 && row.trail==null && row.lead==marker,"recycled prior color");

        dialog.shown=true;
        dialog.click(1);
        check(attempts.size()==1 && attempts.get(0)==b && dialog.shown && dialog.list.checked==0,
                "declined pick must restore the committed mark and retain exact identity");
        dialog.list.focused=false;
        dialog.click(2);
        check(attempts.size()==1 && dialog.shown && dialog.list.checked==0,"unfocused owner");
        dialog.list.focused=true;
        dialog.click(2);
        check(attempts.size()==2 && attempts.get(1)==c && !dialog.shown,"accepted selection");
        dialog.select.onClick(dialog,1);
        check(attempts.size()==2,"retired sheet dispatched");

        AlertDialog noInitial=ClassicWardrobeColorSheet.create(new Context(),
                Collections.singletonList(new ClassicWardrobeColorSheet.Row<>(a,"other",null)),
                5,(owner, choice) -> false);
        noInitial.shown=true;
        noInitial.click(0);
        check(noInitial.list.checked==-1 && noInitial.shown,"no committed indicator");
    }
}
"""


class ClassicColorSheetTest(unittest.TestCase):
    def test_actual_dialog_uses_qualified_choices_and_restores_declined_mark(self):
        path = "org/mimikko/launcher/companion/"
        owner = (SOURCE / "HomeCompanion.java").read_text()
        actual = owner[owner.index("    private boolean openColors("):
                       owner.index("    private void showWardrobeDialog(")]
        offer = owner[owner.index("public boolean offersAppearanceActions("):
                      owner.index("    @Override public boolean openAppearance(")]
        actual += offer
        sources = {**DOUBLES, path + "ColorProbe": PROBE.replace("/* PRODUCTION ENTRY */", actual),
                   path + "ClassicWardrobeColorSheet": (SOURCE / "ClassicWardrobeColorSheet.java").read_text()}
        with tempfile.TemporaryDirectory() as tmp:
            paths = []
            for name, content in sources.items():
                target = Path(tmp) / (name + ".java")
                target.parent.mkdir(exist_ok=True, parents=True)
                target.write_text(content)
                paths.append(target)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, *paths],
                           check=True)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.companion.ColorProbe"], check=True)

    def test_donor_current_outfit_disables_color_without_alternatives(self):
        original = ROOT / "reference/source/com/mimikko/servant/function/myservant"
        presenter = (original / "b.java").read_text()
        current = presenter.split("private void ayd()", 1)[1].split("private void aye()", 1)[0]
        self.assertIn("this.dfT.getAppearanceColors().size() > 1", current)
        self.assertIn("bVar.m(colorName, z);", current)
        page = (original / "MyServantActivity.java").read_text()
        color = page.split("public void m(String str, boolean z)", 1)[1].split("public void n(", 1)[0]
        self.assertIn("this.dhg.setContent(str);", color)
        self.assertIn("this.dhg.setClickable(z);", color)

    def test_donor_row_metrics_and_leading_marker(self):
        donor = ET.parse(ROOT / "archived/decoded/res/layout/ks.xml").getroot()
        row = ET.parse(RES / "layout/classic_wardrobe_color_row.xml").getroot()
        self.assertEqual(donor.tag, row.tag)
        self.assertEqual(row.get(NS + "drawableStart"), "?android:attr/listChoiceIndicatorSingle")
        for name, actual in [("drawablePadding", "17dp"), ("paddingStart", "20dp"),
                             ("paddingEnd", "20dp"), ("textSize", "14sp")]:
            self.assertEqual(row.get(NS + name), actual)
            self.assertEqual(donor.get(NS + name).replace(".0", "").replace("dip", "dp"), actual)
