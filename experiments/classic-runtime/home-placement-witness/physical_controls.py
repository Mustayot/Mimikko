"""Offline receipt controls; no provider access."""
import contextlib
import io
import unittest
from physical import Blocked, validate_receipt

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

if __name__=="__main__":
    unittest.main()
