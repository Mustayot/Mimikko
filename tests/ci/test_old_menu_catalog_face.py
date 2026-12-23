"""Old catalog resources and live -> wheel -> live caption ownership (host only)."""
import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"
DONOR = ROOT / "archived/decoded/res"
APP = "{http://schemas.android.com/apk/res-auto}"
ANDROID = "{http://schemas.android.com/apk/res/android}"


class OldCatalogFace(unittest.TestCase):
    def test_all_38_source_records_are_exact_and_distinct_from_new_menu(self):
        records = [line.split("\t") for line in (ROOT / "app/old-quick-menu-art.tsv").read_text().splitlines()]
        rows = list(ET.parse(DONOR / "xml/x.xml").getroot())
        self.assertEqual(38, len(records))
        self.assertEqual(38, len(set(key for key, _, _ in records)))
        labels = dict(re.findall(r'add\("([^"]+)", "([^"]+)",',
                                 (SRC / "OldQuickMenuCatalog.java").read_text()))
        for row, (key, source, digest) in zip(rows, records, strict=True):
            self.assertEqual(key, row.get(APP + 'r1'))
            self.assertEqual(labels[key], row.get(APP + 'r2'))
            self.assertEqual('drawable-xxhdpi/' + row.get(APP + 'r0').split('/')[1] + '.png', source)
            data = (DONOR / source).read_bytes()
            self.assertEqual(digest, hashlib.sha256(data).hexdigest())
            self.assertEqual((132, 132), tuple(int.from_bytes(data[n:n+4], 'big') for n in (16, 20)))
        profile = (ROOT / 'app/local-shortcut-art.gradle').read_text()
        self.assertLess(profile.index("assets['old_' + fields[0]]"), profile.index('def verified'))
        self.assertLess(profile.index('def verified'), profile.index('createTempDirectory'))
        self.assertIn('android.sourceSets.debug.res.srcDir(output)', profile)
        self.assertNotIn('sourceSets.main', profile)
        binder = (SRC / 'HomeOldQuickMenu.java').read_text()
        self.assertIn('catalogMark(row.visibleCatalogId())', binder)
        self.assertIn('id == null || !BuildConfig.DEBUG', binder)
        self.assertIn('"classic_shortcut_old_" + id', binder)
        for layout in ('gm', 'gn'):
            item = next(v for v in ET.parse(DONOR / ('layout/' + layout + '.xml')).iter()
                        if v.tag == 'ImageView' and v.get(ANDROID + 'id') == '@id/n1')
            self.assertEqual(('@drawable/g8', '@color/dn'),
                             (item.get(ANDROID + 'background'), item.get(ANDROID + 'tint')))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_caption_bind_and_reset_across_exchange(self):
        src = (SRC / 'HomeMenuDialog.java').read_text()
        first = src.index('    private void bindOldLabel(')
        last = src.index('    private void clearOldReveal()', first)
        methods = src[first:last]
        # Exercise actual production methods against a mutable projection and text-only doubles.
        harness = """import java.util.*;
class FaceProbe {
    static class AppInfo {}
    static class Row<T> {
        int index, color; boolean visible;
        Row(int i,int c,boolean v){index=i;color=c;visible=v;} boolean available(){return visible;}
    }
    static class TextView {
        int color,icon; boolean focus; void setTextColor(int c){color=c;} void setFocusable(boolean v){focus=v;}
    }
    class Menu {
        List<Row<AppInfo>> next; int reads;
        List<Row<AppInfo>> rows(){reads++;return next;}
        void bindLabel(TextView t,Row<AppInfo> row,boolean preview){t.color=row.color;t.icon=row.color;}
    }
    enum HomeMenuVersion {QUICK,SHORTCUT};
    HomeMenuVersion version=HomeMenuVersion.QUICK;
    boolean closing,showing=true; boolean isShowing(){return showing;}
    Object exchange; final Menu oldMenu=new Menu(); TextView[] oldLabels=new TextView[6];
    List<Row<AppInfo>> oldSlots=new ArrayList<>();
    static void check(boolean b){if(!b)throw new AssertionError();}
    """ + methods + """
    public static void main(String[] args) {new FaceProbe().run();}
    void run() {
        for(int i=0;i<6;i++){oldLabels[i]=new TextView();oldSlots.add(new Row<>(i,i+1,true));bindOldLabel(oldSlots.get(i));}
        exchange=new Object();showOldSlotCaptions(false);
        for(int i=0;i<6;i++)check(oldLabels[i].color==0 && oldLabels[i].icon==i+1 && !oldLabels[i].focus);
        oldSlots.set(2,new Row<>(2,79,true));bindOldLabel(oldSlots.get(2));
        check(oldLabels[2].color==0 && oldLabels[2].icon==79 && !oldLabels[2].focus);
        oldMenu.next=new ArrayList<>(oldSlots);oldMenu.next.set(2,new Row<>(2,55,false));
        exchange=null;showOldSlotCaptions(true);
        check(oldMenu.reads==1 && oldLabels[2].color==55 && oldLabels[2].icon==55 && !oldLabels[2].focus);
        check(oldLabels[5].color==6 && oldLabels[5].focus);
        closing=true;showOldSlotCaptions(true);closing=false;showing=false;showOldSlotCaptions(true);
        showing=true;version=HomeMenuVersion.SHORTCUT;showOldSlotCaptions(true);check(oldMenu.reads==1);
    }
}"""
        with tempfile.TemporaryDirectory() as tmp:
            d = Path(tmp)
            (d / 'FaceProbe.java').write_text(harness)
            (d / 'Color.java').write_text('package android.graphics; public class Color { public static final int TRANSPARENT=0; }')
            subprocess.run(['java', '-m', 'jdk.compiler/com.sun.tools.javac.Main', '-d', tmp,
                            d / 'FaceProbe.java', d / 'Color.java'], check=True, timeout=30)
            subprocess.run(['java', '-cp', tmp, 'FaceProbe'], check=True, timeout=15)
        close = src[src.index('picker.setOnDismissListener'):src.index('ListView optionsView = picker.getListView()')]
        self.assertLess(close.index('if (exchange != picker) return'), close.index('showOldSlotCaptions(true)'))
        self.assertLess(close.index('picker.show()'), close.index('showOldSlotCaptions(false)'))
