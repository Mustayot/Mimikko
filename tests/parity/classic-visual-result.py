"""Classify only a complete Android raw instrumentation receipt; never print raw output."""
import re
import sys
from pathlib import Path


def classify(status, data):
    if status or len(data) > 65536:
        return 2, "BLOCKED synthetic Android instrumentation transport or deadline"
    raw = data.replace(b"\r\n", b"\n")
    # am instrument -w -r, API 28: the runner's stream starts/ends with a
    # newline; TextStatusReporter prints that bundle and the Android result.
    failed = re.fullmatch(
        rb"INSTRUMENTATION_RESULT: stream=\nCLASSIC_ANDROID_VISUAL_SYNTHETIC=FAIL "
        rb"\([A-Za-z0-9_$]+\): ([^\r\n]+)\n\nINSTRUMENTATION_CODE: 0\n", raw)
    if failed:
        # Classify only concrete trial reports, not setup/input or launch errors.
        reason = failed[1]
        if reason.startswith((b"Visible phase", b"Cleared-atlas phase", b"No exact",
                              b"Unexpected synthetic view size", b"Synthetic ")):
            return 1, "FAIL synthetic Android visible/blank trial"
        return 2, "BLOCKED synthetic Android probe setup or unclassified failure"
    result = re.fullmatch(
        rb"INSTRUMENTATION_RESULT: stream=\nCLASSIC_ANDROID_VISUAL_SYNTHETIC=PASS\n"
        rb"EGL actual ([1-9][0-9]{0,4})x([1-9][0-9]{0,4}), renderer [^\r\n]+\n"
        rb"synthetic GLES/TextureView visible pixels ([1-9][0-9]{0,9})/([1-9][0-9]{0,9})\n"
        rb"cleared GLES/TextureView visible pixels 0/0\nGenerated fixture only; no original media\.\n"
        rb"\nINSTRUMENTATION_CODE: -1\n", raw)
    if result:
        width, height, egl, view = map(int, result.groups())
        if max(egl, view) <= width * height:
            return 0, (f"PASS synthetic Android {width}x{height}: EGL/TextureView visible "
                       f"{egl}/{view}, cleared 0/0")
    return 2, "BLOCKED incomplete or conflicting synthetic Android evidence"


if __name__ == "__main__":
    with Path(sys.argv[2]).open("rb") as stream:
        code, message = classify(int(sys.argv[1]), stream.read(65537))
    print(message)
    sys.exit(code)
