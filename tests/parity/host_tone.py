# Synthesize the only audio for the instrumented API-28 probe in the disposable build.
import ctypes as c
import math
from pathlib import Path

class Info(c.Structure):
    _fields_ = [("frames", c.c_int64), ("samplerate", c.c_int), ("channels", c.c_int),
                ("format", c.c_int), ("sections", c.c_int), ("seekable", c.c_int)]

audio = c.CDLL("libsndfile.so.1")
audio.sf_open.argtypes = [c.c_char_p, c.c_int, c.POINTER(Info)]
audio.sf_open.restype = c.c_void_p
audio.sf_write_short.argtypes = [c.c_void_p, c.POINTER(c.c_short), c.c_int64]
audio.sf_write_short.restype = c.c_int64
audio.sf_close.argtypes = [c.c_void_p]
audio.sf_close.restype = c.c_int
output = Path("app/src/androidTest/assets/host-tone.ogg")
output.parent.mkdir(parents=True, exist_ok=True)
rate = 16000
count = rate
samples = (c.c_short * count)(*(round(2048 * math.sin(math.tau * 440 * i / rate))
                                for i in range(count)))
info = Info(0, rate, 1, 0x200000 | 0x0060)  # SF_FORMAT_OGG | SF_FORMAT_VORBIS
handle = audio.sf_open(bytes(output), 0x20, c.byref(info))  # SFM_WRITE
if not handle:
    raise RuntimeError("Cannot synthesize Vorbis test tone")
try:
    if audio.sf_write_short(handle, samples, count) != count:
        raise RuntimeError("Short write")
finally:
    if audio.sf_close(handle) != 0:
        raise RuntimeError("Cannot finalize tone")
