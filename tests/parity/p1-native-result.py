"""Strict test-only instrumentation receipt; no private media or ordinary APK."""
import re
import sys
from pathlib import Path

variant, status, path = sys.argv[1:]
raw = Path(path).read_bytes()[:65537].replace(b"\r\n", b"\n")
if status != "0" or len(raw) > 65536:
    print("BLOCKED P1 instrumentation transport"); sys.exit(2)
if variant not in {"A", "B", "bad"}:
    sys.exit(2)
prefix = f"INSTRUMENTATION_RESULT: stream=\nP1_NATIVE_SYNTHETIC_{variant}=PASS\n".encode()
if not raw.startswith(prefix):
    failed = re.fullmatch(rb"INSTRUMENTATION_RESULT: stream=\nP1_NATIVE_SYNTHETIC_(A|B|bad)=FAIL stage=([a-z-]+) type=([A-Za-z]+)\n(?:[A-Za-z0-9=,+ -]*\n)*\nINSTRUMENTATION_CODE: 0\n",raw)
    if failed:
        print("BLOCKED/FAIL P1 synthetic witness at",failed[2].decode(),failed[3].decode())
        for line in raw.decode().splitlines():
            if re.fullmatch(r"expected=[0-9]+x[0-9]+ texture=[0-9]+x[0-9]+ layer=[0-9]+x[0-9]+ presented=[01] rejected=[01] egl=[0-9]+x[0-9]+",line) or line=="first-latch PASS" or re.fullmatch(r"cause=[A-Za-z0-9 -]{1,240}",line):
                print(line)
    else:
        print("BLOCKED incomplete P1 native receipt")
    sys.exit(2)
suffix = b"\nINSTRUMENTATION_CODE: -1\n"
if not raw.endswith(suffix):
    sys.exit(2)
body=raw[len(prefix):-len(suffix)]
if variant == "bad":
    assert body == b"bad-pin rejected; no presented frame\n"
else:
    rows=[line for line in body.decode().splitlines() if line!="first-latch PASS"]
    assert len(rows)==4
    sx,sy,ox,oy=(.85,.95,.18,-.12) if variant=="B" else (1,1,0,0)
    for name,w,h,line in zip(("portrait","landscape-shaped","restored-portrait","fresh-return"),
            (720,960,720,720),(1080,720,1080,1080),rows):
        m=re.fullmatch(rf"{name} EGL={w}x{h} blue=(\d+),(\d+) orange=(\d+),(\d+) gaze=PASS",line)
        assert m, line
        expected=[]
        for c in (12,44):
            expected.extend(((1+(.02*c-.64)*sx+ox)*w/2,h/2-((-.028*c+.896)*sy+oy)*w/2))
        assert all(abs(int(got)-want)<=.501 for got,want in zip(m.groups(),expected)), line
print(prefix.decode().splitlines()[-1])
print(body.decode().strip())
