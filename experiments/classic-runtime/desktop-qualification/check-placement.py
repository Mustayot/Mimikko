#!/usr/bin/env python3
"""Compare a reviewed V*M against the archived model layout, without opening any media."""
import argparse
import json
import math
import os
import stat
import struct
from pathlib import Path


def f32(value):
    try:
        number = struct.unpack(">f", struct.pack(">f", value))[0]
    except (OverflowError, struct.error) as error:
        raise ValueError("unsupported coefficient") from error
    if not math.isfinite(number):
        raise ValueError("non-finite coefficient")
    return number


def number(value):
    if type(value) not in (int, float):
        raise ValueError("non-numeric layout")
    return f32(value)


def model_factor(canvas, descriptor):
    """L3 L2DBaseModel.eM and Live2dModel.a, in source application order."""
    width, height = map(number, canvas)
    if min(width, height) <= 0 or not isinstance(descriptor, dict):
        raise ValueError("invalid canvas or descriptor")
    layout = descriptor.get("layout", {})
    if not isinstance(layout, dict):
        raise ValueError("unsupported layout")
    layout = {key: number(value) for key, value in layout.items()}

    sx = f32(2.0 / width)
    tx = f32(-f32(width * sx) / 2.0)
    ty = f32(-f32(height * -sx) / 2.0)
    if "width" in layout:
        sx = f32(layout["width"] / width)
    if "height" in layout:
        sx = f32(layout["height"] / height)

    tx, ty = layout.get("x", tx), layout.get("y", ty)
    extent_x, extent_y = f32(width * sx), f32(height * -sx)
    if "center_x" in layout:
        tx = f32(layout["center_x"] - f32(extent_x / 2.0))
    if "center_y" in layout:
        ty = f32(layout["center_y"] - f32(extent_y / 2.0))
    if "top" in layout:
        ty = layout["top"]
    if "bottom" in layout:
        ty = f32(layout["bottom"] - extent_y)
    if "left" in layout:
        tx = layout["left"]
    if "right" in layout:
        tx = f32(layout["right"] - extent_x)
    if sx == 0.0:
        raise ValueError("singular original model factor")
    return sx, -sx, tx, ty


def composed(canvas, descriptor, view):
    x, y, tx, ty = model_factor(canvas, descriptor)
    vx, vy, ox, oy = map(number, view)
    if vx <= 0 or vy <= 0:
        raise ValueError("unsupported viewport factor")
    sx, sy = f32(vx * x), f32(vy * y)
    if sx == 0.0 or sy == 0.0:
        raise ValueError("singular composed placement")
    return (sx, 0., 0., 0., 0., sy, 0., 0.,
            0., 0., 1., 0., f32(f32(vx * tx) + ox), f32(f32(vy * ty) + oy), 0., 1.)


def unique(items):
    result = {}
    for key, value in items:
        if key in result:
            raise ValueError("duplicate field")
        result[key] = value
    return result


def read_descriptor(path):
    # Fail before reading a special file or following a descriptor symlink.
    # Nonblocking open is needed even though only regular files can pass fstat.
    if not hasattr(os, "O_NOFOLLOW") or not hasattr(os, "O_NONBLOCK"):
        raise ValueError("safe descriptor open unavailable")
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    try:
        if not stat.S_ISREG(os.fstat(fd).st_mode):
            raise ValueError("descriptor must be a regular file")
        with os.fdopen(fd, "rb", closefd=False) as stream:
            data = stream.read(262145)
    finally:
        os.close(fd)
    if len(data) > 262144:
        raise ValueError("descriptor too large")
    return json.loads(data, object_pairs_hook=unique)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("descriptor", type=Path, help="already readable local model descriptor")
    cli.add_argument("--canvas", nargs=2, type=float, required=True, metavar=("WIDTH", "HEIGHT"))
    cli.add_argument("--view", nargs=4, type=float, required=True, metavar=("SX", "SY", "TX", "TY"))
    cli.add_argument("--placement", nargs=16, type=float, required=True,
                     help="reviewed column-major placement before adapting the viewport")
    args = cli.parse_args()
    try:
        expected = composed(args.canvas, read_descriptor(args.descriptor), args.view)
        declared = tuple(map(number, args.placement))
    except (OSError, ValueError, OverflowError, RecursionError):
        print("BLOCKED unsupported descriptor, canvas, viewport, or placement")
        return 2
    if expected != declared:
        print("DIFFERENT archived descriptor placement; inspect the reviewed matrix")
        return 1
    print("MATCH archived descriptor placement (local matrix only)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
