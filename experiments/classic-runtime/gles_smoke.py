"""Replay this experiment's fixed, synthetic GL10 trace in a local Mesa pbuffer."""
import argparse
import ctypes as c
import os
from pathlib import Path
import subprocess

I, U, P, F = c.c_int, c.c_uint, c.c_void_p, c.c_float
END = 0x3038
RGBA = 0x1908
TEX = 0x0DE1
os.environ["LIBGL_ALWAYS_SOFTWARE"] = "true"
egl = c.CDLL("libEGL.so.1")
egl.eglGetProcAddress.argtypes = [c.c_char_p]
egl.eglGetProcAddress.restype = P


def function(name, result, *arguments):
    address = egl.eglGetProcAddress(name.encode("ascii"))
    if not address:
        raise RuntimeError(f"Unavailable: {name}")
    return c.CFUNCTYPE(result, *arguments)(address)


def require(value, operation):
    if not value:
        raise RuntimeError(f"Failed: {operation}")
    return value


def config(*pairs):
    return (I * (len(pairs) + 1))(*pairs, END)


def replay(lines, desktop):
    # Only handle known GL10 operations and a single 3-index mesh.
    clear = function("glClear", None, U)
    get_error = function("glGetError", U)
    get_string = function("glGetString", c.c_char_p, U)
    version = get_string(0x1F02)
    marker = b"Compatibility Profile" if desktop else b"ES-CM 1."
    require(version and marker in version, "unexpected OpenGL profile")
    print(version.decode(), get_string(0x1F01).decode())
    function("glViewport", None, I, I, I, I)(0, 0, 64, 64)
    function("glOrthof", None, F, F, F, F, F, F)(0, 64, 64, 0, -1, 1)
    function("glClearColor", None, F, F, F, F)(0, 0, 0, 0)
    calls = {
        "glFrontFace": (U,), "glEnable": (U,), "glDisable": (U,),
        "glEnableClientState": (U,), "glBlendFunc": (U, U),
        "glColor4f": (F, F, F, F), "glBindTexture": (U, U),
    }
    buffers = {}
    samples = []
    clear(0x4000)
    for line in lines:
        if not line.startswith("GL "):
            continue
        _, name, *args = line.split()
        if name in calls:
            signature = calls[name]
            require(len(args) == len(signature), "call signature")
            values = [float(n) if t is F else int(n) for n, t in zip(args, signature)]
            function(name, None, *signature)(*values)
            if name == "glBindTexture":
                require(values == [TEX, 71], "texture slot")
                function("glTexParameteri", None, U, U, I)(TEX, 0x2801, 0x2600)
                pixel = (c.c_ubyte * 4)(30, 120, 210, 255)
                upload = function("glTexImage2D", None, U, I, I, I, I, I, U, U, P)
                upload(TEX, 0, RGBA, 1, 1, 0, RGBA, 0x1401, pixel)
        elif name in ("glVertexPointer", "glTexCoordPointer"):
            require(args[:3] == ["2", "5126", "0"] and len(args) == 9, "pointer format")
            buffers[name] = (F * 6)(*map(float, args[3:]))
            function(name, None, I, U, I, P)(2, 5126, 0, buffers[name])
        elif name == "glDrawElements":
            require(list(map(int, args)) == [4, 3, 5123, 0, 1, 2], "index range")
            require(len(buffers) == 2, "missing geometry")
            indices = (c.c_ushort * 3)(0, 1, 2)
            function(name, None, U, I, U, P)(4, 3, 5123, indices)
            pixels = (c.c_ubyte * (64 * 64 * 4))()
            function("glReadPixels", None, I, I, I, I, U, U, P)(0, 0, 64, 64, RGBA, 0x1401, pixels)
            require(tuple(pixels[63 * 64 * 4:][:4]) == (30, 120, 210, 255), "sample color")
            require(pixels[63 * 4 + 3] == 0, "transparent background")
            samples.append(pixels[3::4].count(255))
            clear(0x4000)
        elif name == "glDeleteTextures":
            require(list(map(int, args)) == [1, 71, 0], "texture release")
            function(name, None, I, P)(1, c.byref(U(71)))
        else:
            raise RuntimeError(f"Unexpected operation {name}")
        require(get_error() == 0, name)
    require(len(samples) == 3, "frame count")
    for frame, area in enumerate(samples, 1):
        expected = (64 - 3.2 * frame) ** 2 / 2
        require(abs(area - expected) < 64, "coverage")
    require(samples[0] > samples[1] > samples[2], "motion")
    print("PASS: synthetic opaque pixel counts", samples)


def with_context(width, height, desktop, draw):
    display = require(function("eglGetPlatformDisplayEXT", P, U, P, P)(
        0x31DD, None, None), "surfaceless display")
    require(function("eglInitialize", U, P, P, P)(display, None, None), "initialize")
    surface = context = None
    make_current = function("eglMakeCurrent", U, P, P, P, P)
    try:
        require(function("eglBindAPI", U, U)(0x30A2 if desktop else 0x30A0), "bind API")
        attributes = config(0x3033, 1, 0x3040, 8 if desktop else 1, 0x3021, 8, 0x3022, 8,
                            0x3023, 8, 0x3024, 8, 0x3031, 0)
        chosen, count = P(), I()
        select = function("eglChooseConfig", U, P, P, P, I, P)
        require(select(display, attributes, c.byref(chosen), 1, c.byref(count)) and count.value,
                "RGBA pbuffer configuration")
        surface = require(function("eglCreatePbufferSurface", P, P, P, P)(
            display, chosen, config(0x3057, width, 0x3056, height)), "surface")
        context = require(function("eglCreateContext", P, P, P, P, P)(
            display, chosen, None, config(0x3098, 2 if desktop else 1)), "context")
        require(make_current(display, surface, surface, context), "current context")
        return draw()
    finally:
        make_current(display, None, None, None)
        if context:
            function("eglDestroyContext", U, P, P)(display, context)
        if surface:
            function("eglDestroySurface", U, P, P)(display, surface)
        function("eglTerminate", U, P)(display)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("classes", type=Path)
    parser.add_argument("android", type=Path)
    parser.add_argument("--desktop-compat", action="store_true",
                        help="Explicitly test desktop GL compatibility rather than GLES1")
    args = parser.parse_args()
    cp = os.pathsep.join(map(str, (args.classes, args.android)))
    result = subprocess.run(["java", "-cp", cp, "RuntimeSmoke", "--trace"],
                            text=True, check=True, capture_output=True, timeout=10)
    with_context(64, 64, args.desktop_compat,
                 lambda: replay(result.stdout.splitlines(), args.desktop_compat))
