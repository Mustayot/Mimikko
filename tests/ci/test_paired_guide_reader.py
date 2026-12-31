"""Synthetic input-safety controls; these are not observations of the official APK."""
from copy import deepcopy
from contextlib import redirect_stdout
from io import StringIO
import json
import os
import subprocess
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from xml.etree import ElementTree as ET

from PIL import Image, ImageDraw

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import paired_guide_reader as r
import classic_parity as p


def tree(track, welcome):
    pkg = p.PACKAGES[track]
    root = ET.Element("hierarchy", rotation="0")
    def node(parent, kind, name="", box="[0,0][1080,1920]", clickable=False):
        return ET.SubElement(parent, "node", {"package": pkg, "class": kind, "bounds": box,
            "resource-id": pkg+":id/"+name if name else "", "enabled":"true",
            "clickable": "true" if clickable else "false"})
    window = node(root, r.FRAME)
    n, w, l, a = r.NAMES[track]
    if welcome:
        if track == "l1":
            pager = node(window, "android.support.v4.view.ViewPager", "aej")
            node(pager, "android.widget.ImageView", "sm", "[140,100][940,800]")
        else:
            pager = window
            node(pager, r.FRAME, "first_run_welcome_title", "[140,100][940,800]")
        node(pager,r.FRAME,n,"[400,1480][680,1610]",True)
    else:
        node(window,r.WEB,w,"[40,200][1040,1490]")
        node(window,r.FRAME if track=="l1" else "android.widget.Button",l,"[40,1550][300,1660]",True)
        node(window,r.FRAME if track=="l1" else "android.widget.Button",a,"[780,1550][1040,1660]",True)
    return root


class Stub:
    def __init__(self, track):
        self.track, self.actions = track, []
    def profile(self): return "a"*64
    def installed(self, track, expected): assert track == self.track
    def act(self,pkg,op): self.actions.append(op)
    def shell(self,*args):
        assert args == ("dumpsys","window","windows")
        return self.report()
    def report(self, token="abc", component=None):
        return "  mCurrentFocus=Window{"+token+" u0 "+p.PACKAGES[self.track]+"/"+(component or r.COMPONENTS[self.track])+"}"
    def snapshot(self,out,i):
        xml = tree(self.track, i in (0,3))
        (out / f"{i}.xml").write_bytes(ET.tostring(xml))
        image = Image.new("RGB",p.SIZE,"#999999")
        draw = ImageDraw.Draw(image)
        # Simulated blocks of document text, displaced once by the swipe.
        for idx,y in enumerate(range(250,1550,30)):
            y -= 64 if i in (2,4) else 0
            for col in range(20):
                x = 100 + 35*col + idx % 23
                draw.rectangle([x,y,x+8+(idx+col)%13,y+10],fill="white")
        image.save(out / f"{i}.png")


class Safety(unittest.TestCase):
    def test_unique_targets_for_both_tracks(self):
        for t in r.NAMES:
            self.assertEqual(r.surface(tree(t,True),t,True),(540,1545))
            self.assertEqual(r.surface(tree(t,False),t,False),(40,200,1040,1490))
            for welcome in (True,False):
                with self.assertRaises(ValueError):r.surface(tree(t,not welcome),t,welcome)

    def test_ambiguous_hidden_wrongclass_overlay_and_foreign_target_fail_closed(self):
        for t in r.NAMES:
            for defect in ("duplicate","foreign","input-disabled","wrong-class","hidden","overlay","consent"):
                root = tree(t,True)
                target = list(root.iter())[-1]
                if defect=="duplicate":root[0].append(deepcopy(target))
                if defect=="foreign":target.set("package","other")
                if defect=="input-disabled":target.set("enabled","false")
                if defect=="wrong-class":target.set("class","android.widget.Button")
                if defect=="hidden":target.set("bounds","[400,0][400,0]")
                if defect in ("overlay","consent"):
                    cover=deepcopy(target)
                    cover.set("resource-id",p.PACKAGES[t]+":id/"+(r.NAMES[t][3] if defect=="consent" else "other"))
                    root[0].append(cover)
                with self.subTest(t=t,defect=defect), self.assertRaises(ValueError):r.surface(root,t,True)

    def test_reader_refuses_overlapping_navigation_and_wrong_owner(self):
        for t in r.NAMES:
            base=tree(t,False)
            for before,after in (("[40,200][1040,1490]","[40,200][1040,1600]"),
                                 ("[780,1550][1040,1660]","[200,1550][450,1660]")):
                root=deepcopy(base)
                next(v for v in root.iter() if v.get("bounds")==before).set("bounds",after)
                with self.assertRaises(ValueError): r.surface(root,t,False)
            s=Stub(t)
            with patch.object(s,"shell",return_value="mCurrentFocus=Window{abc u0 other/.Guide}"),self.assertRaises(ValueError):
                r.focused(s,t)

    def test_unrelated_swipe_obstruction_both_tracks(self):
        for t in r.NAMES:
            base = tree(t, False)
            web = base[0][0]
            cover = {"class":"android.widget.Button", "package":p.PACKAGES[t],
                     "resource-id":p.PACKAGES[t]+":id/other", "enabled":"true",
                     "clickable":"true", "bounds":"[420,650][650,1120]"}
            for key in ("clickable", "long-clickable", "scrollable", "checkable", "focusable"):
                root = deepcopy(base)
                ET.SubElement(root[0], "node", {**cover, "clickable":"false", key:"true"})
                with self.subTest(track=t, control=key), self.assertRaisesRegex(ValueError,"obstructed document"):
                    r.surface(root,t,False)
            # A non-intersecting interactive sibling is not an obstruction.
            root = deepcopy(base)
            ET.SubElement(root[0], "node", {**cover,"bounds":"[100,650][300,1120]"})
            self.assertEqual(r.surface(root,t,False),(40,200,1040,1490))
            # WebView descendants are part of the document, not unrelated overlays.
            ET.SubElement(web,"node",cover)
            base[0].set("scrollable","true")
            self.assertEqual(r.surface(base,t,False),(40,200,1040,1490))

    def test_exact_wms_focus(self):
        for t in r.NAMES:
            s = Stub(t)
            self.assertEqual(r.focused(s,t),("abc",r.COMPONENTS[t]))
            for report in (s.report(component=".SettingsActivity"), s.report()+"\n"+s.report(),
                           s.report().replace("u0 ","u10 "),"mCurrentFocus=null"):
                with self.subTest(track=t,report=report),patch.object(s,"shell",return_value=report),self.assertRaises(ValueError):
                    r.focused(s,t)
            if t=="l1":
                with patch.object(s,"shell",return_value=s.report(component=".feature_launcher_init.activity.GuideActivity")):
                    self.assertEqual(r.focused(s,t),("abc",r.COMPONENTS[t]))

    def test_changed_focus_during_capture_both_tracks(self):
        for t in r.NAMES:
            # Every observation and input has a same-token pre/post guard. Exercise
            # every guard, including final reopen, and both token and component changes.
            for changed_at, clicks in ((1,0),(2,0),(3,0),(4,0),(5,0),(6,1),(7,1),
                                       (8,1),(9,1),(10,2),(11,2),(12,2),(13,2),
                                       (14,3),(15,3),(16,3),(17,3),(18,4),(19,4),(20,4)):
                for change in ("token","component"):
                    with self.subTest(track=t,guard=changed_at,change=change),TemporaryDirectory() as tmp,patch.object(r.time,"sleep"):
                        parent=Path(tmp)
                        apk=parent/"synthetic.apk"; apk.write_bytes(b"synthetic")
                        steps=p.load_plan((p.ci.ROOT/p.PLAN).read_bytes())["steps"]
                        prior={"profile":"a"*64,"apk":p.L1 if t=="l1" else p.digest(b"synthetic"),
                               "track":t,"plan":p.plan_hash(steps),"frames":[{"pixels":"f"*64,"ui":"e"*64} for _ in steps]}
                        (parent/"record.json").write_bytes(p.encode(prior))
                        device=Stub(t)
                        good=device.report()
                        bad=device.report(token="def") if change=="token" else device.report(component=".SettingsActivity")
                        # The first query establishes identity; only subsequent token changes
                        # can be distinguished from a valid initial token.
                        if changed_at==1 and change=="token":
                            continue
                        reports=[good]*(changed_at-1)+[bad]
                        with patch.object(device,"shell",side_effect=reports),self.assertRaisesRegex(ValueError,"input window"):
                            r.capture(device,t,apk,parent)
                        self.assertEqual(len(device.actions),clicks)
                        saved = json.loads((parent/"reader/record.json").read_bytes())
                        self.assertIs(saved["complete"], False)
                        self.assertEqual(len(saved["samples"]), clicks + int(changed_at in (5,9,13,17)))

    def prior(self, work, name, t):
        parent=work/name; parent.mkdir()
        apk=work/(name+".apk"); apk.write_bytes(b"synthetic")
        steps=p.load_plan((p.ci.ROOT/p.PLAN).read_bytes())["steps"]
        prior={"profile":"a"*64,"apk":p.L1 if t=="l1" else p.digest(b"synthetic"),
               "track":t,"plan":p.plan_hash(steps),"frames":[{"pixels":"f"*64,"ui":"e"*64} for _ in steps]}
        (parent/"record.json").write_bytes(p.encode(prior))
        return parent, apk

    def test_partial_pair_stops_input_preserves_prefix_and_compares_other_track(self):
        for blocked in r.NAMES:
            with self.subTest(blocked=blocked),TemporaryDirectory() as tmp,patch.object(r.time,"sleep"):
                work=Path(tmp)
                for name,t in (("official","l1"),("candidate","candidate")):
                    parent,apk=self.prior(work,name,t)
                    device=Stub(t)
                    if t==blocked:
                        original=device.snapshot
                        def snapshot(out,i):
                            original(out,i)
                            if i==2:
                                # Exact observed rejection class: missing reader marker
                                # after the swipe. Do not infer the actual device's marker.
                                file=out/"2.xml"; root=ET.fromstring(file.read_bytes())
                                root[0].remove(root[0][0]); file.write_bytes(ET.tostring(root))
                        with patch.object(device,"snapshot",side_effect=snapshot),self.assertRaisesRegex(ValueError,"next=0 reader=0 disagree=1 agree=1"):
                            r.capture(device,t,apk,parent)
                        self.assertEqual(device.actions,[["tap",540,1545],["swipe",540,1060,540,630,480]])
                    else:
                        self.assertEqual(r.capture(device,t,apk,parent),0)
                        self.assertEqual(len(device.actions),4)
                    saved=json.loads((parent/"reader/record.json").read_bytes())
                    self.assertEqual((saved["complete"],len(saved["samples"])),(False,2) if t==blocked else (True,5))
                log=StringIO()
                with redirect_stdout(log):
                    self.assertEqual(r.compare(work),2)
                self.assertIn("Paired pre-consent open inner document MATCH",log.getvalue())
                self.assertNotIn("Paired pre-consent scroll",log.getvalue())
                self.assertIn("incomplete pair; compared only 2 qualified checkpoints",log.getvalue())
                blocked_dir=work/("official" if blocked=="l1" else "candidate")/"reader"
                # A partial record marked complete without additional proof is invalid.
                saved=json.loads((blocked_dir/"record.json").read_bytes()); saved["complete"]=True
                (blocked_dir/"record.json").write_bytes(p.encode(saved))
                with self.assertRaisesRegex(ValueError,"invalid pair record"):r.compare(work)
                # A missing record is an explicit block, not an empty green pair.
                (blocked_dir/"record.json").unlink()
                with redirect_stdout(StringIO()) as log:
                    self.assertEqual(r.compare(work),2)
                self.assertIn("compared only 0 qualified checkpoints",log.getvalue())

    def test_uncorroborated_scroll_not_admitted_and_profile_change_invalidates_prefix(self):
        for t in r.NAMES:
            with self.subTest(track=t),TemporaryDirectory() as tmp,patch.object(r.time,"sleep"):
                work=Path(tmp)
                parent,apk=self.prior(work,"a",t)
                device=Stub(t); original=device.snapshot
                def snapshot(out,i):
                    original(out,i)
                    if i==2:(out/"2.png").write_bytes((out/"1.png").read_bytes())
                with patch.object(device,"snapshot",side_effect=snapshot),self.assertRaisesRegex(ValueError,"scroll displacement not observed"):
                    r.capture(device,t,apk,parent)
                saved=json.loads((parent/"reader/record.json").read_bytes())
                self.assertEqual((saved["complete"],len(saved["samples"])),(False,2))
                self.assertEqual(len(device.actions),2)
                parent,apk=self.prior(work,"b",t)
                device=Stub(t)
                with patch.object(device,"profile",side_effect=["a"*64,"b"*64]),self.assertRaisesRegex(ValueError,"profile changed"):
                    r.capture(device,t,apk,parent)
                self.assertFalse((parent/"reader/record.json").exists())

    def test_optional_shell_block_does_not_skip_ordinary_capture_or_hide_other_failure(self):
        # Execute the real final shell segment with an inert Python-command stub.
        # No device, SDK or network is involved. Ordinary capture failure must
        # abort; only the optional reader's typed exit 2 permits the next track.
        script=(p.ci.ROOT/"tests/parity/offline.sh").read_text()
        segment=script[script.index('python3 -B tools/verification/classic_parity.py capture'):]
        stub="""set -euo pipefail
args=(); track=candidate; work=/private; apk=/private/apk; ANDROID_SERIAL=emulator-5554
python3() {
  case "$2" in
    */classic_parity.py) echo STANDARD; return "$STANDARD";;
    */paired_guide_reader.py) echo READER; return "$READER";;
    *) return 91;;
  esac
}
"""
        for opt,name,ordinary,reader,code,ran in (("true","official",0,2,0,True),
                ("true","candidate",0,2,0,True),("true","base",0,2,0,False),
                ("false","official",0,2,0,False),("true","official",2,0,2,False),
                ("true","candidate",0,1,1,True)):
            with self.subTest(opt=opt,name=name,ordinary=ordinary,reader=reader):
                proc=subprocess.run(["bash","-c",stub+segment],capture_output=True,text=True,
                    env={**os.environ,"MIMIKKO_PAIRED_READER":opt,"name":name,"STANDARD":str(ordinary),"READER":str(reader)})
                self.assertEqual(proc.returncode,code,proc.stderr)
                self.assertIn("STANDARD",proc.stdout)
                self.assertEqual("READER" in proc.stdout,ran)

    def test_end_to_end_synthetic_pair_and_wrong_scroll_control(self):
        with TemporaryDirectory() as tmp,patch.object(r.time,"sleep") as wait:
            work=Path(tmp)
            for name,t in (("official","l1"),("candidate","candidate")):
                parent=work/name; parent.mkdir()
                apk=work/(name+".apk"); apk.write_bytes(b"synthetic")
                steps=p.load_plan((p.ci.ROOT / p.PLAN).read_bytes())["steps"]
                prior={"profile":"a"*64,"apk":p.L1 if t=="l1" else p.digest(b"synthetic"),
                       "track":t,"plan":p.plan_hash(steps),"frames":[{"pixels":"f"*64,"ui":"e"*64} for _ in steps]}
                (parent/"record.json").write_bytes(p.encode(prior))
                device=Stub(t)
                self.assertEqual(r.capture(device,t,apk,parent),0)
                self.assertEqual(device.actions,[["tap",540,1545],["swipe",540,1060,540,630,480],
                                                ["back"],["tap",540,1545]])
            self.assertEqual(wait.call_count,8)
            # Images match, but independently constructed official/maintained UI projections differ.
            self.assertEqual(r.compare(work),1)
            samples = work/"candidate"/"reader"
            (samples/"2.png").write_bytes((samples/"1.png").read_bytes())
            with self.assertRaisesRegex(ValueError, "not corroborated"):
                r.corroborate_scroll(samples,(40,200,1040,1490))
            with self.assertRaisesRegex(ValueError,"evidence changed"):
                r.compare(work)
