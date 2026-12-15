"""Verify pixel and timing equality for a local M266 idle or sleep transcode."""
import argparse
from hashlib import sha256
from pathlib import Path

from PIL import Image


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--clip", choices=("idle", "sleep"), default="idle")
    args = parser.parse_args()
    frame_count = {"idle": 120, "sleep": 90}[args.clip]
    metrics = (115, 115)
    frame_bytes = metrics[0] * metrics[1] * 4
    source = args.input.read_bytes()
    if len(source) != frame_count * frame_bytes:
        raise ValueError(f"Expected the {frame_count} original {args.clip} frames")
    rgba = [source[i:i + frame_bytes] for i in range(0, len(source), frame_bytes)]
    frames = [Image.frombytes("RGBA", metrics, raw) for raw in rgba]
    actual_ms = lambda count: round(count * 1000 / 60)
    times = [actual_ms(i + 1) - actual_ms(i) for i in range(len(frames))]

    with args.output.open("xb") as output:
        frames[0].save(output, format="WEBP", append_images=frames[1:], save_all=True,
                       duration=times, loop=0, lossless=True, exact=True, method=6)
    with Image.open(args.output) as decoded:
        if decoded.size != metrics or decoded.info.get("loop") != 0:
            raise ValueError("Invalid M266 raster dimensions or loop")
        offset_ms = 0
        for i in range(decoded.n_frames):
            decoded.seek(i)
            decoded.load()
            start = decoded.info["timestamp"]
            duration = decoded.info["duration"]
            if start != offset_ms or duration <= 0:
                raise ValueError("Decoded animation has a gap, overlap or empty frame")
            offset_ms = start + duration
            pixels = decoded.convert("RGBA").tobytes()
            active = [j for j in range(len(rgba)) if actual_ms(j) < offset_ms
                      and actual_ms(j + 1) > start]
            if not active or any(pixels != rgba[j] for j in active):
                raise ValueError("Lossless animation check failed at encoded frame " + str(i))
        if offset_ms != actual_ms(frame_count) or decoded.n_frames < 2:
            raise ValueError("Incorrect compressed animation timing")
        print("Verified", decoded.n_frames, "lossless distinct ranges over", offset_ms, "ms")
    print("sha256", sha256(args.output.read_bytes()).hexdigest())


if __name__ == "__main__":
    main()
