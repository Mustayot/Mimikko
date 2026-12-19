"""Ordinary mode-8 presentation over synthetic labels and icon-marker views."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"
A = "{http://schemas.android.com/apk/res/android}"


class OrdinaryHiddenPickerTest(unittest.TestCase):
    def test_source_geometry_ordinary_binding_and_owned_confirm(self):
        donor = ROOT / "archived/decoded/res"
        j8 = ET.parse(donor / "layout/j8.xml").getroot()
        marker = j8.find("ImageView")
        self.assertEqual(marker.get(A + "layout_width"), "@dimen/iy")
        self.assertEqual(marker.get(A + "layout_height"), "@dimen/iy")
        dims = ET.parse(donor / "values/dimens.xml").getroot()
        self.assertIn(dims.find("./dimen[@name='iy']").text, ("16.0dip", "16dp"))
        ui = (SRC / "HiddenAppsUi.java").read_text()
        add = ui[ui.index("    private void addApps()"):ui.index("    private void finishPickerRow(")]
        self.assertIn("int columns = HiddenAppPresentation.pickerColumns(preferred, widthDp,", add)
        self.assertIn("columns > 1 && !labels.needsDetail(app.title)", add)
        self.assertIn("if (compact && !fitsCompactLabel(check, widthPx / columns))", add)
        self.assertIn("this::cancelPicker", add)
        self.assertIn("picker == selection && selection.canConfirm()", add)
        self.assertIn("apply(selection.selection(), true)) manage()", add)
        self.assertIn("compact && !sourceArt ? new HiddenAppPickerCell(home) : new CheckBox(home)", ui)
        self.assertIn("check.setButtonDrawable((Drawable) null)", ui)
        self.assertIn("if (sourceArt) {", ui)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_synthetic_labels_window_fallback_and_drawn_marker(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            doubles = {
                "Context.java": """package android.content; public class Context {}""",
                "Color.java": """package android.graphics;
                    public class Color { public static final int WHITE=-1; }""",
                "Paint.java": """package android.graphics;
                    public class Paint {
                        public static final int ANTI_ALIAS_FLAG=1;
                        public enum Style { FILL, STROKE }
                        public enum Cap { ROUND }
                        public enum Join { ROUND }
                        int color;
                        public Paint(int flags) {}
                        public void setStyle(Style s) {}
                        public void setColor(int value){color=value;}
                        public void setStrokeWidth(float w){}
                        public void setStrokeCap(Cap c){}
                        public void setStrokeJoin(Join j){}
                    }""",
                "Path.java": """package android.graphics;
                    public class Path {
                        public void reset(){}
                        public void moveTo(float a,float b){}
                        public void lineTo(float a,float b){}
                    }""",
                "Canvas.java": """package android.graphics;
                    public class Canvas {
                        public int circles,paths,firstColor;
                        public float x,y,r;
                        public void drawCircle(float x,float y,float r,Paint m){
                            this.x=x;this.y=y;this.r=r;
                            if(circles++==0)firstColor=m.color;
                        }
                        public void drawPath(Path p,Paint m){paths++;}
                    }""",
                "CheckBox.java": """package android.widget;
                    public class CheckBox {
                        public static final int LAYOUT_DIRECTION_RTL=1;
                        public int width=100, height=88, top=8, direction, invalidated;
                        public boolean checked;
                        public CheckBox(android.content.Context c){}
                        public int getWidth(){return width;}
                        public int getHeight(){return height;}
                        public int getPaddingTop(){return top;}
                        public int getLayoutDirection(){return direction;}
                        public boolean isChecked(){return checked;}
                        public void invalidate(){invalidated++;}
                        protected void onDraw(android.graphics.Canvas c){}
                        protected void drawableStateChanged(){}
                        public Resources getResources(){return new Resources();}
                        public static class Resources {
                            public float density=1;
                            public Resources getDisplayMetrics(){return this;}
                        }
                    }""",
            }
            sources = []
            for name, text in doubles.items():
                p = folder / name
                p.write_text(text)
                sources.append(p)
            probe = folder / "OrdinaryHiddenPickerProbe.java"
            probe.write_text((ROOT / "tests/analysis/OrdinaryHiddenPickerProbe.java.in").read_text())
            java = shutil.which("java")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SRC / "HiddenAppPresentation.java", SRC / "HiddenAppPickerCell.java",
                            *sources, probe], check=True, timeout=30)
            subprocess.run([java, "-cp", tmp, "com.android.launcher3.OrdinaryHiddenPickerProbe"],
                           check=True, timeout=20)
