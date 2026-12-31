"""Offline receipt controls; no provider access."""
import contextlib
import io
import unittest
from physical import APP, Blocked, inspect_build, inspect_test, positive, validate_receipt
from copy import deepcopy

def receipt(variant):
    rows=["P1_DRIVER_HARDWARE_GLES1=mali API=33",f"P1_NATIVE_SYNTHETIC_{variant}=PASS"]
    if variant=="bad":
        rows.append("bad-pin rejected; no presented frame")
    else:
        sx,sy,ox,oy=(.85,.95,.18,-.12) if variant=="B" else (1,1,0,0)
        for index,(name,w,h) in enumerate((("portrait",720,1080),("landscape-shaped",960,720),
                ("restored-portrait",720,1080),("fresh-return",720,1080))):
            if index in (0,3):
                rows.append("first-latch PASS")
            def point(c):
                return f"{round((1+(.02*c-.64)*sx+ox)*w/2)},{round(h/2-((-.028*c+.896)*sy+oy)*w/2)}"
            rows.append(f"{name} EGL={w}x{h} blue={point(12)} orange={point(44)} gaze=PASS")
    return "\n".join(rows)

class Receipts(unittest.TestCase):
    def test_qualified_exact_variants(self):
        for variant in ("A","B","bad"):
            with contextlib.redirect_stdout(io.StringIO()):
                validate_receipt(variant,receipt(variant))

    def test_refuse_driver_and_wrong_geometry(self):
        value=receipt("A")
        for invalid in (value.replace("mali","swiftshader"),value.replace("API=33","API=28"),
                        value.replace("portrait EGL=720x1080","portrait EGL=400x560"),
                        value.replace("gaze=PASS","gaze=FAIL"),value.replace("first-latch PASS","missing"),
                        value.replace("P1_NATIVE_SYNTHETIC_A=PASS","P1_NATIVE_SYNTHETIC_B=PASS"),
                        value+"\nP1_DRIVER_HARDWARE_GLES1=adreno API=33"):
            with self.assertRaises(Blocked),contextlib.redirect_stdout(io.StringIO()):
                validate_receipt("A",invalid)
        with self.assertRaises(Blocked),contextlib.redirect_stdout(io.StringIO()):
            validate_receipt("bad",receipt("bad").replace("no presented frame","presented frame"))

class ProviderControls(unittest.TestCase):
    def test_short_and_qualified_names_and_negative_states(self):
        summary={"id":"f"*40,"status":"passed"}
        result={"status":"done","framework":"espresso",
            "app_details":{"url":"bs://a","bundle_id":APP},
            "test_suite_details":{"url":"bs://b","bundle_id":APP+".test"},
            "devices":[{"device":"Google Pixel 7","os_version":"13.0","sessions":[summary]}]}
        self.assertIs(inspect_build(result,"a","b"),summary)
        detail={"status":"passed","testcases":{"count":1,"status":{"passed":1,"failed":0},
            "data":[{"class":"PhysicalPlacementTest","testcases":[{"name":"testPlacement","status":"passed"}]}]}}
        case=inspect_test(detail)
        self.assertTrue(positive(result,summary,detail,case))
        detail["testcases"]["data"][0]["class"]="org.mimikko.launcher.companion.PhysicalPlacementTest"
        self.assertIs(inspect_test(detail),case)
        for datum in (result,summary,detail):
            saved=datum["status"]
            for failed in ("failed","timeout","error","skipped","running"):
                datum["status"]=failed
                self.assertFalse(positive(result,summary,detail,case))
            datum["status"]=saved
        detail["testcases"]["status"]["failed"]=1
        self.assertFalse(positive(result,summary,detail,case))
        detail["testcases"]["data"][0]["class"]="OtherPlacementTest"
        with self.assertRaises(Blocked):
            inspect_test(detail)
        wrong=deepcopy(result)
        wrong["test_suite_details"]["bundle_id"]="other.test"
        with self.assertRaises(Blocked):
            inspect_build(wrong,"a","b")

if __name__=="__main__":
    unittest.main()
