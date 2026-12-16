"""Explain two faint backing samples without changing the authorized source pixels."""
import argparse
import ctypes as c
import math
from pathlib import Path

from PIL import ImageChops
from geometry_render import draw, model_trace, read_export, W, H
from gles_smoke import I, P, RGBA, U, function, require, with_context

BACKING = ((302, 77), (300, 725))
FACE = (300, 200)
CORNER = (0, 0)
PAIRS = {"C1.2": (2, (101, 15)), "C4.1": (1, (115, 20))}


def texel_alpha(point, canvas, image, indices, xy, uv):
    """Return uploaded base-level alpha values in each covering bilinear footprint."""
    px, py = ((v + .5) * extent / view
              for v, extent, view in zip(point, canvas, (W, H)))
    (w, h), pixels = image
    footprints = set()
    for t in range(0, len(indices), 3):
        i, j, k = (2 * n for n in indices[t:t + 3])
        ax, ay = px - xy[i], py - xy[i + 1]
        bx, by = xy[j] - xy[i], xy[j + 1] - xy[i + 1]
        cx, cy = xy[k] - xy[i], xy[k + 1] - xy[i + 1]
        determinant = bx * cy - by * cx
        if determinant == 0:
            continue
        b = (ax * cy - ay * cx) / determinant
        d = (bx * ay - by * ax) / determinant
        a = 1.0 - b - d
        if min(a, b, d) < -1e-8:
            continue
        x = math.floor(w * (a * uv[i] + b * uv[j] + d * uv[k]) - .5)
        y = math.floor(h * (a * uv[i + 1] + b * uv[j + 1] + d * uv[k + 1]) - .5)
        for yy in (y, y + 1):
            for xx in (x, x + 1):
                ix, iy = min(max(xx, 0), w - 1), min(max(yy, 0), h - 1)
                footprints.add(pixels[(iy * w + ix) * 4 + 3])
    return tuple(sorted(footprints))


def read_pixel(point):
    value = (c.c_ubyte * 4)()
    function("glReadPixels", None, I, I, I, I, U, U, P)(
        point[0], H - point[1] - 1, 1, 1, RGBA, 0x1401, value)
    return tuple(value)


def analyze(lines, images, pair):
    def replay(**kwargs):
        trace = lines if "observer" in kwargs else [l for l in lines if not l.startswith("hitmesh ")]
        return with_context(W, H, True, lambda: draw(trace, images, False, **kwargs))

    prev = {p: (0, 0, 0, 0) for p in BACKING}
    changes = {p: [] for p in BACKING}

    def observed(draw_index, slot, blend, hit_meshes, canvas, indices, xy, uv):
        for p in BACKING:
            pixel = read_pixel(p)
            if pixel == prev[p]:
                continue
            footprint = texel_alpha(p, canvas, images[slot - 1], indices, xy, uv)
            changes[p].append((draw_index, slot, blend, hit_meshes, prev[p], pixel, footprint))
            prev[p] = pixel

    normal = replay(observer=observed)
    expected_alpha, expected_draws = PAIRS[pair]
    for point, hit, index in zip(BACKING, ("tap_head", "tap_leg"), expected_draws):
        expected = [(index, 1, (1, 771), (hit,), (0, 0, 0, 0),
                     (1, 1, 1, expected_alpha), (expected_alpha,))]
        require(changes[point] == expected, "backing attribution on the pinned host replay")
        print("Sample", point, "draw/slot/blend/hit/before/after/atlas alpha:", changes[point])
    omitted = {entry[0] for diff in changes.values() for entry in diff}
    without = replay(omit=omitted)
    diff = ImageChops.difference(normal.getchannel("A"), without.getchannel("A"))
    print("Pixels whose alpha changes without these draws:", W * H - diff.histogram()[0])
    mipped = replay(mipmaps=True)
    samples = [[frame.getpixel(p)[3] for p in (*BACKING, FACE, CORNER)]
               for frame in (normal, without, mipped)]
    print("Alpha at backing, face and corner; base / omitted / generated mipmaps:", samples)
    require(samples[0] == samples[2] == [expected_alpha, expected_alpha, 255, 0],
            "base and generated mipmaps preserve sampled alpha")
    require(samples[1] == [0, 0, 255, 0], "omit changes backing but not control points")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("classes", "android", "setting"):
        parser.add_argument(name, type=Path)
    parser.add_argument("pair", choices=PAIRS)
    args = parser.parse_args()
    require(Path(__file__).resolve().parents[2] not in args.setting.resolve().parents,
            "private input outside the repository")
    request, images = read_export(args.setting)
    analyze(model_trace(args.classes, args.android, request, "hitmeshes"), images, args.pair)


if __name__ == "__main__":
    main()
