#!/usr/bin/env python3
"""Execute the applied native section caller and frame owner against host view doubles."""
from pathlib import Path
import argparse
import subprocess
import tempfile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("container", type=Path, help="applied pinned AllAppsContainerView.java")
    parser.add_argument("--baseline", action="store_true")
    args = parser.parse_args()
    native = args.container.read_text()
    signatures = (
        "private void jumpToSection(String label)", "private void cancelRailMotion()",
        "private boolean canUseRail()",
        "private boolean ownsRailTarget(int position, AlphabeticalAppsList.AdapterItem target)",
        "public void reset()", "public void onWindowFocusChanged(boolean hasWindowFocus)",
        "protected void onDetachedFromWindow()",
    )
    methods = []
    for signature in signatures:
        start = native.find("    " + signature + " {")
        if not args.baseline:
            assert start >= 0, signature
        if start >= 0:
            methods.append(native[start:native.index("\n    }", start) + len("\n    }")])
    if not args.baseline:
        assert "mSectionRail.bind(this::jumpToSection)" in native
        assert "if (state == RecyclerView.SCROLL_STATE_DRAGGING) cancelRailMotion();" in native
        assert "cancelRailMotion();\n                // A column change" in native
    template = Path(__file__).with_name("DrawerRailMotionProbe.java.in").read_text()
    helper = Path("app/src/main/java/com/android/launcher3/allapps/DrawerRailMotion.java").read_text()
    helper = helper[helper.index("final class DrawerRailMotion"):]
    with tempfile.TemporaryDirectory(prefix="mimikko-rail-motion-") as tmp:
        path = Path(tmp) / "DrawerRailMotionProbe.java"
        path.write_text(template.replace("$NATIVE", "\n".join(methods)).replace("$MOTION", helper))
        result = subprocess.run(["java", str(path)], capture_output=True, text=True)
        if args.baseline:
            assert result.returncode != 0 and "no immediate adapter jump" in result.stderr, result.stderr
            print("Baseline RED: the exact drawer rail route jumped immediately.")
        else:
            assert result.returncode == 0, result.stderr
            print(result.stdout, end="")


if __name__ == "__main__":
    main()
