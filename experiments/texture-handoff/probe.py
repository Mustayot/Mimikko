"""Synthetic GLES texture compatibility probe. No Android, Cubism or file inputs."""

import ctypes as c
from contextlib import ExitStack, contextmanager

I, U, P = c.c_int, c.c_uint, c.c_void_p
egl = c.CDLL("libEGL.so.1")
gl = c.CDLL("libGLESv2.so.2")
END, TEXTURE, RGBA = 0x3038, 0x0DE1, 0x1908
ONE, SRC_ALPHA, ONE_MINUS_SRC_ALPHA = 1, 0x0302, 0x0303
# Width, height, premultiplied RGBA. These are NOT original dimensions or colors.
SLOTS = [(4, 4, (128, 0, 0, 128)), (8, 4, (0, 128, 0, 128)), (4, 8, (0, 0, 128, 128))]
EXPECTED = [(128, 0, 0, 128), (64, 128, 0, 192), (32, 64, 128, 224)]


def bind(lib, name, result, *args):
    fn = getattr(lib, name)
    fn.restype, fn.argtypes = result, args
    return fn


def attrs(*values):
    return (I * (len(values) + 1))(*values, END)


def require(ok, label):
    if not ok:
        raise RuntimeError(label)


def checked(result, fn, args):
    if not result:
        raise RuntimeError(f"{fn.__name__}: EGL 0x{egl.eglGetError():04x}")
    return result


@contextmanager
def surface(version):
    with ExitStack() as cleanup:
        display = egl.eglGetDisplay(None)
        egl.eglInitialize(display, None, None)
        cleanup.callback(egl.eglTerminate, display)
        egl.eglBindAPI(0x30A0)  # OpenGL ES
        config, count = P(), I()
        # Pbuffer, ES1 or ES2, RGBA8888, depth >=16, no stencil requirement.
        request = attrs(0x3033, 1, 0x3040, 1 if version == 1 else 4,
                        0x3024, 8, 0x3023, 8, 0x3022, 8, 0x3021, 8, 0x3025, 16)
        egl.eglChooseConfig(display, request, c.byref(config), 1, c.byref(count))
        require(count.value, f"No ES{version} pbuffer configuration")
        buffer = egl.eglCreatePbufferSurface(display, config, attrs(0x3057, 2, 0x3056, 1))
        cleanup.callback(egl.eglDestroySurface, display, buffer)
        context = egl.eglCreateContext(display, config, None, attrs(0x3098, version))
        cleanup.callback(egl.eglDestroyContext, display, context)
        egl.eglMakeCurrent(display, buffer, buffer, context)
        cleanup.callback(egl.eglMakeCurrent, display, None, None, None)
        yield


def pipeline():
    program = gl.glCreateProgram()
    for kind, source in [
        (0x8B31, b"attribute vec2 p; varying vec2 uv;"
         b"void main(){gl_Position=vec4(p,0.,1.);uv=(p+1.)*.5;}"),
        (0x8B30, b"precision mediump float; uniform sampler2D atlas; varying vec2 uv;"
         b"void main(){gl_FragColor=texture2D(atlas,uv);}"),
    ]:
        shader = gl.glCreateShader(kind)
        gl.glShaderSource(shader, 1, c.byref(c.c_char_p(source)), None)
        gl.glCompileShader(shader)
        gl.glAttachShader(program, shader)
        gl.glDeleteShader(shader)
    gl.glBindAttribLocation(program, 0, b"p")
    gl.glLinkProgram(program)
    linked = I()
    gl.glGetProgramiv(program, 0x8B82, c.byref(linked))
    require(linked.value, "Shader compilation/link failed")
    gl.glUseProgram(program)
    gl.glEnableVertexAttribArray(0)
    gl.glViewport(0, 0, 1, 1)  # Leave the second pixel outside the draw.
    gl.glEnable(0x0BE2)  # Blend
    gl.glDisable(0x0BD0)  # Dither


def upload(name, width, height, color):
    gl.glBindTexture(TEXTURE, name)
    require(not gl.glGetError(), "Texture bind failed")
    gl.glTexParameteri(TEXTURE, 0x8191, 1)  # GL_GENERATE_MIPMAP from GL11
    require(gl.glGetError() == 0x0500, "Expected ES2+ to reject automatic generation")
    gl.glTexParameteri(TEXTURE, 0x2801, 0x2703)  # LINEAR_MIPMAP_LINEAR
    gl.glTexParameteri(TEXTURE, 0x2800, 0x2601)  # LINEAR
    for axis in (0x2802, 0x2803):
        gl.glTexParameteri(TEXTURE, axis, 0x812F)  # CLAMP_TO_EDGE
    # L3 aui's manual branch stops when EITHER dimension reaches 1.
    level = 0
    while True:
        pixels = bytes(color) * (width * height)
        gl.glTexImage2D(TEXTURE, level, RGBA, width, height, 0, RGBA, 0x1401, pixels)
        if min(width, height) == 1:
            break
        width, height, level = width // 2, height // 2, level + 1
    require(not gl.glGetError(), "Manual upload failed")


def draw(names, factor=ONE):
    vertices = (c.c_float * 6)(-1, -1, 3, -1, -1, 3)
    gl.glVertexAttribPointer(0, 2, 0x1406, 0, 0, vertices)
    gl.glClear(0x4000)  # Fresh context defaults to transparent black.
    gl.glBlendFunc(factor, ONE_MINUS_SRC_ALPHA)
    samples = []
    for name in names:
        gl.glBindTexture(TEXTURE, name)
        gl.glDrawArrays(4, 0, 3)
        pixels = (c.c_ubyte * 8)()
        gl.glReadPixels(0, 0, 2, 1, RGBA, 0x1401, pixels)
        require(not gl.glGetError() and not any(pixels[4:]), "Draw or transparency failed")
        samples.append(tuple(pixels[:4]))
    return samples


def run(previous):
    print(gl.glGetString(0x1F02).decode(), gl.glGetString(0x1F01).decode())
    require(not any(gl.glIsTexture(n) for n in previous), "Old textures remained live")
    pipeline()
    names = (U * len(SLOTS))()
    gl.glGenTextures(len(names), names)
    require(not gl.glGetError() and all(names), "Pipeline setup failed")
    for name, slot in zip(names, SLOTS):
        upload(name, *slot)
    manual = [draw([n])[0] for n in names]
    print("Manual levels, slots sampled separately:", manual)
    require(manual == [SLOTS[0][2], (0, 0, 0, 255), (0, 0, 0, 255)], "Control changed")
    for name in names:
        gl.glBindTexture(TEXTURE, name)
        gl.glGenerateMipmap(TEXTURE)
    require(not gl.glGetError(), "Explicit generation failed")
    result = draw(names)
    print("Generated levels, cumulative layers:", result)
    require(result == EXPECTED, "Explicit mipmaps did not restore the expected pixels")
    require(draw(names[::-1])[-1] != EXPECTED[-1], "Reversed slots went undetected")
    require(draw(names, SRC_ALPHA)[-1] != EXPECTED[-1], "Double alpha went undetected")
    return list(names)


if __name__ == "__main__":
    bind(egl, "eglGetError", I)
    for symbol, result, args in [
        ("GetDisplay", P, [P]), ("Initialize", U, [P, P, P]), ("BindAPI", U, [U]),
        ("ChooseConfig", U, [P, P, P, I, P]), ("CreatePbufferSurface", P, [P, P, P]),
        ("CreateContext", P, [P, P, P, P]), ("MakeCurrent", U, [P, P, P, P]),
        ("DestroyContext", U, [P, P]), ("DestroySurface", U, [P, P]), ("Terminate", U, [P]),
    ]:
        bind(egl, "egl" + symbol, result, *args).errcheck = checked
    bind(gl, "glGetString", c.c_char_p, U)
    bind(gl, "glIsTexture", c.c_ubyte, U)
    bind(gl, "glCreateShader", U, U)
    bind(gl, "glCreateProgram", U)
    bind(gl, "glGetError", U)
    for symbol, args in [
        ("ShaderSource", [U, I, P, P]), ("CompileShader", [U]), ("AttachShader", [U, U]),
        ("DeleteShader", [U]), ("BindAttribLocation", [U, U, c.c_char_p]), ("LinkProgram", [U]),
        ("GetProgramiv", [U, U, P]), ("UseProgram", [U]), ("EnableVertexAttribArray", [U]),
        ("Viewport", [I] * 4), ("Enable", [U]), ("Disable", [U]), ("BindTexture", [U, U]),
        ("TexParameteri", [U, U, I]), ("TexImage2D", [U, I, I, I, I, I, U, U, P]),
        ("VertexAttribPointer", [U, I, U, c.c_ubyte, I, P]), ("Clear", [U]),
        ("BlendFunc", [U, U]), ("DrawArrays", [U, I, I]), ("ReadPixels", [I, I, I, I, U, U, P]),
        ("GenTextures", [I, P]), ("GenerateMipmap", [U]),
    ]:
        bind(gl, "gl" + symbol, None, *args)
    try:
        with surface(1):
            print("ES1 context available; no ES1 draw attempted")
    except RuntimeError as error:
        print("ES1 unavailable:", error)
    with surface(2):
        stale = run([])
    with surface(2):
        run(stale)
    print("PASS: synthetic ES2+ path only")
