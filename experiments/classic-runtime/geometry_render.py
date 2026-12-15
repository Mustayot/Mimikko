"""Private desktop replay of a reviewed historical model through staged Java GL10."""
import argparse
import ctypes as c
import json
import os
from pathlib import Path
import re
import struct
import subprocess

from PIL import Image, ImageChops
from gles_smoke import F, I, P, RGBA, TEX, U, function, require, with_context

W, H = 640, 900


def ascii_field(s):
    require(re.fullmatch(r"[A-Za-z0-9_.:-]{1,128}", s), "hit identifier")
    return struct.pack(">H", len(s)) + s.encode("ascii")


def read_export(setting):
    require(not setting.is_symlink(), "ordinary setting")
    setting = setting.resolve(strict=True)
    color, skin = setting.parent, setting.parent.parent
    require(setting.stat().st_size <= 65536, "setting size")
    desc = json.loads(setting.read_text(encoding="utf-8"))
    require(setting.name == color.name + ".model.json", "color")
    model = skin / (skin.name + ".moc")
    require(desc["model"] == "../" + model.name, "model")
    require(desc["hit_areas"] == "../" + model.stem + ".hitarea.json", "hit file")
    hit_file = skin / (model.stem + ".hitarea.json")
    require(not model.is_symlink() and not hit_file.is_symlink(), "ordinary export")
    require(model.stat().st_size <= 16 * 1024 * 1024, "model size")
    data = model.read_bytes()
    require(data.startswith(b"moc"), "legacy model")
    require(hit_file.stat().st_size <= 65536, "hit data size")
    hits = json.loads(hit_file.read_text(encoding="utf-8"))["hitareas"]
    textures = desc["textures"]
    require(isinstance(hits, list) and isinstance(textures, list), "export lists")
    require(0 < len(hits) <= 128 and 0 < len(textures) <= 16, "export bounds")
    require(len(set(textures)) == len(textures), "distinct atlas names")
    request = struct.pack(">I", len(data)) + data + struct.pack(">II", len(textures), len(hits))
    for hit in hits:
        request += ascii_field(hit["areaId"]) + struct.pack(">i", hit["action"])
        request += ascii_field(hit["actionName"])
    images = []
    pixels = 0
    for slot in textures:
        require(re.fullmatch(r"textures/[A-Za-z0-9_-]+\.png", slot), "atlas name")
        path = color / slot
        require(path.resolve(strict=True) == path, "atlas path")
        with Image.open(path, formats=["PNG"]) as image:
            pixels += image.width * image.height
            require(max(image.size) <= 4096 and pixels <= 24 * 1024 * 1024, "atlas bounds")
            images.append((image.size, image.convert("RGBA").convert("RGBa").tobytes()))
    return request, images


def draw(lines, images, blank, *, observer=None, omit=(), mipmaps=False):
    """Replay without changes unless the separate backing experiment opts in."""
    version = function("glGetString", c.c_char_p, U)(0x1F02)
    require(version and b"Compatibility Profile" in version, "desktop GL compatibility")
    error = function("glGetError", U)
    function("glViewport", None, I, I, I, I)(0, 0, W, H)
    function("glClearColor", None, F, F, F, F)(0, 0, 0, 0)
    function("glClear", None, U)(0x4000)
    ids = (U * len(images))()
    function("glGenTextures", None, I, P)(len(ids), ids)
    bind = function("glBindTexture", None, U, U)
    parameter = function("glTexParameteri", None, U, U, I)
    upload = function("glTexImage2D", None, U, I, I, I, I, I, U, U, P)
    generate_mipmaps = function("glGenerateMipmap", None, U) if mipmaps else None
    live = set(range(1, len(images) + 1))
    for tex, ((width, height), data) in zip(ids, images):
        bind(TEX, tex)
        for name in (0x2800, 0x2801):
            parameter(TEX, name, 0x2601)
        if mipmaps:
            parameter(TEX, 0x2801, 0x2703)  # GL_LINEAR_MIPMAP_LINEAR
        for name in (0x2802, 0x2803):
            parameter(TEX, name, 0x812F)
        upload(TEX, 0, RGBA, width, height, 0, RGBA, 0x1401, bytes(len(data)) if blank else data)
        if generate_mipmaps:
            generate_mipmaps(TEX)
        require(error() == 0, "atlas upload")
    calls = {"glFrontFace": (U,), "glEnable": (U,), "glDisable": (U,),
             "glEnableClientState": (U,), "glBlendFunc": (U, U), "glColor4f": (F, F, F, F)}
    used = set()
    draws = 0
    bound = None
    blend = None
    hit_meshes = []
    projected = False
    for line in lines:
        name, *args = line.split()
        if name == "Live2D":
            continue
        if name == "frame":
            require(not projected, "single frame")
            projected = True
            width, height = map(float, args[:2])
            function("glOrthof", None, F, F, F, F, F, F)(0, width, height, 0, -1, 1)
            if not blank:
                print("Canvas, resolved hits/declared, face/miss samples:", *args)
        elif name == "hitmesh":
            require(len(args) == 1 and observer is not None, "diagnostic hit mesh")
            hit_meshes.append(args[0])
        elif name in calls:
            types = calls[name]
            require(len(types) == len(args), "call signature")
            values = [float(n) if t is F else int(n) for n, t in zip(args, types)]
            function(name, None, *types)(*values)
            if name == "glBlendFunc":
                blend = tuple(values)
        elif name == "glBindTexture":
            target, bound = map(int, args)
            require(target == TEX and bound in live, "slot")
            bind(TEX, ids[bound - 1])
        elif name == "glDrawElements":
            count = int(args[0])
            require(projected and bound in live and count > 0 and count % 3 == 0, "draw")
            indices = list(map(int, args[1:1 + count]))
            require(len(indices) == count and min(indices) >= 0 and max(indices) < 65536, "indices")
            size = 2 * (max(indices) + 1)
            require(len(args) == 1 + count + 2 * size, "vertex range")
            xy = (F * size)(*map(float, args[1 + count:1 + count + size]))
            uv = (F * size)(*map(float, args[-size:]))
            function("glVertexPointer", None, I, U, I, P)(2, 5126, 0, xy)
            function("glTexCoordPointer", None, I, U, I, P)(2, 5126, 0, uv)
            index_buffer = (c.c_ushort * count)(*indices)
            draws += 1
            if draws not in omit:
                function("glDrawElements", None, U, I, U, P)(4, count, 5123, index_buffer)
            if observer is not None:
                observer(draws, bound, blend, tuple(hit_meshes), (width, height), indices, xy, uv)
                hit_meshes.clear()
            used.add(bound)
        elif name == "glDeleteTextures":
            slot = int(args[0])
            live.remove(slot)
            function("glDeleteTextures", None, I, P)(1, c.byref(U(ids[slot - 1])))
        else:
            raise ValueError("Unexpected GL10 operation")
        require(error() == 0, name)
    require(draws and len(used) == len(images) and not live, "draw every slot and release")
    pixels = (c.c_ubyte * (W * H * 4))()
    function("glReadPixels", None, I, I, I, I, U, U, P)(0, 0, W, H, RGBA, 0x1401, pixels)
    require(error() == 0, "pixel readback")
    frame = Image.frombytes("RGBa", (W, H), bytes(pixels)).transpose(Image.Transpose.FLIP_TOP_BOTTOM)
    visible = W * H - frame.getchannel(3).histogram()[0]
    submitted = draws - len({n for n in omit if 1 <= n <= draws})
    print("Draws, bound slots, nonzero alpha:", submitted, sorted(used), visible)
    require(0 < visible < W * H if not blank else not any(pixels), "RGBA coverage")
    return frame.convert("RGBA")


def model_trace(classes, android, request, mode=None):
    cp = os.pathsep.join(map(str, (classes, android)))
    argv = ["java", "-Xmx256m", "-cp", cp,
            "org.mimikko.launcher.companion.ClassicGeometryTrace"]
    result = subprocess.run(argv + ([mode] if mode else []), input=request,
                            stdout=subprocess.PIPE, check=True, timeout=20)
    return result.stdout.decode().splitlines()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("classes", "android", "setting", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    os.umask(0o077)
    repo = Path(__file__).resolve().parents[2]
    for path in (args.setting, args.output):
        require(repo not in path.resolve().parents, "private paths outside the repository")
    request, images = read_export(args.setting)
    frames = []
    for pose in (False, True):
        lines = model_trace(args.classes, args.android, request, "pose" if pose else None)
        frames.append(with_context(W, H, True, lambda: draw(lines, images, False)))
        with_context(W, H, True, lambda: draw(lines, images, True))
    diff = ImageChops.difference(*[frame.convert("RGB") for frame in frames])
    red, green, blue = diff.split()
    changed = W * H - ImageChops.lighter(ImageChops.lighter(red, green), blue).histogram()[0]
    require(frames[0].getpixel((300, 200))[3] > 127, "visible face point")
    require(frames[0].getpixel((0, 0))[3] == 0, "clear corner")
    require(changed > 0, "diagnostic angle deformation")
    print("Changed RGB pixels:", changed)
    with args.output.open("xb") as stream:
        frames[0].save(stream, format="PNG")


if __name__ == "__main__":
    main()
