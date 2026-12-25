#!/usr/bin/env python3
"""Execute patched native drawer transition/lifecycle methods against observable host views."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
NATIVE = "src/com/android/launcher3/allapps/AllAppsTransitionController.java"
# Blob from Launcher3 pin 51722a312d590cd591ae53a87dcf13c113e8407d.
BLOB = "743b16ef19fdc5abc89afe26fb4b75ef201e3ae5"
TRACK = ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerTransitionTrack.java"


def method(source, signature):
    start = source.index("    " + signature + "(")
    return source[start:source.index("\n    }", start) + 6]


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("upstream", type=Path, help="Pristine pinned Launcher3 controller source")
    parser.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    parser.add_argument("--track", type=Path, default=TRACK)
    args = parser.parse_args()
    actual = subprocess.check_output(["git", "hash-object", str(args.upstream)], text=True).strip()
    if actual != BLOB:
        parser.error("upstream source does not match the pinned Launcher3 blob")
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-transition-") as tmp:
        work = Path(tmp)
        native = work / NATIVE
        native.parent.mkdir(parents=True)
        native.write_bytes(args.upstream.read_bytes())
        patch, = (part for part in re.split(r"(?=^diff --git )", args.patch.read_text(), flags=re.M)
                  if part.startswith(f"diff --git a/{NATIVE} "))
        patch_file = work / "controller.patch"
        patch_file.write_text(patch)
        subprocess.run(["git", "apply", "--unidiff-zero", str(patch_file)], cwd=work, check=True)
        source = native.read_text()
        start = source.index("    // Only synchronous, ordinary Launcher routes")
        end = source.index("    private AnimatorSet mCurrentAnimation;", start)
        methods = source[start:end] + "\n".join(method(source, signature) for signature in (
            "public void onDragStart", "public void preparePull", "private void updateAllAppsBg",
            "public void setProgress", "public boolean animateToAllApps", "public boolean animateToWorkspace",
            "public void finishPullUp", "public void finishPullDown", "private void cancelAnimation",
            "private void cleanUpAnimation", "public void setupViews", "private boolean hasSpringAnimationHandler",
        ))
        methods = (methods.replace("android.view.animation.LinearInterpolator", "LinearInterpolator")
                   .replace("android.support.v4.view.animation.LinearOutSlowInInterpolator",
                            "LinearOutSlowInInterpolator"))
        fixture = Path(__file__).with_name("NativeDrawerTransitionProbe.java.in").read_text()
        probe = work / "NativeDrawerTransitionProbe.java"
        probe.write_text(fixture.replace("$CONTROLLER", methods) + args.track.read_text().split(";", 1)[1])
        subprocess.run(["java", str(probe)], cwd=work, check=True)


if __name__ == "__main__":
    run()
