"""Host diagnostic for authored Cubism 2 physics, not action or Android playback."""
import argparse
import json
from pathlib import Path
import struct

from PIL import ImageChops
from geometry_render import H, W, ascii_field, draw, model_trace, read_export
from gles_smoke import require, with_context

SOURCES = {"x": "SRC_TO_X", "y": "SRC_TO_Y", "angle": "SRC_TO_G_ANGLE"}
TARGETS = {"angle": "TARGET_FROM_ANGLE", "angle_v": "TARGET_FROM_ANGLE_V"}


def physics_data(setting):
    setting = setting.resolve(strict=True)
    skin = setting.parent.parent
    desc = json.loads(setting.read_text(encoding="utf-8"))
    path = skin / (skin.name + ".physics.json")
    require(desc["physics"] == "../" + path.name and not path.is_symlink(), "bound physics file")
    require(path.stat().st_size <= 65536, "physics size")
    rows = json.loads(path.read_text(encoding="utf-8"))["physics_hair"]
    require(isinstance(rows, list) and 0 < len(rows) <= 128, "physics row count")
    data = bytearray(struct.pack(">i", len(rows)))
    for row in rows:
        data.extend(struct.pack(">fff", *(row["setup"][k] for k in ("length", "regist", "mass"))))
        for kinds, records in ((SOURCES, row["src"]), (TARGETS, row["targets"])):
            require(isinstance(records, list) and 0 < len(records) <= 128, "binding count")
            data.extend(struct.pack(">i", len(records)))
            for record in records:
                data.extend(ascii_field(kinds[record["ptype"]]) + ascii_field(record["id"]))
                data.extend(struct.pack(">ff", record["scale"], record["weight"]))
    return data


def changed_pixels(left, right):
    bands = ImageChops.difference(left, right).split()
    diff = bands[0]
    for band in bands[1:]:
        diff = ImageChops.lighter(diff, band)
    return W * H - diff.histogram()[0]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("classes", "android", "setting"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    require(Path(__file__).resolve().parents[2] not in args.setting.resolve().parents,
            "private input outside repository")
    request, images = read_export(args.setting)
    request += physics_data(args.setting)

    def render(mode, tick):
        trace = model_trace(args.classes, args.android, request, mode, str(tick))
        visible = with_context(W, H, True, lambda: draw(trace, images, False))
        with_context(W, H, True, lambda: draw(trace, images, True))
        return visible

    active = render("physics-on", 31)
    disabled = render("physics-off", 31)
    unstimulated = render("physics-still", 31)
    tail = render("physics-on", 240)
    lag = changed_pixels(active, disabled)
    residual = changed_pixels(tail, disabled)
    print("Changed RGBA pixels after removing stimulus, tick 31 and 240:", lag, residual)
    require(lag > 0 and changed_pixels(disabled, unstimulated) == 0, "physics-only deformation")
    require(residual < lag, "deformation relaxes toward neutral")


if __name__ == "__main__":
    main()
