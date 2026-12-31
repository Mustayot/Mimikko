#!/usr/bin/env python3
"""Execute actual native drawer overscroll listener and draw against isolated Android peers."""
from pathlib import Path
import argparse
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]


def member(source, signature, optional=False):
    start = source.find("    " + signature + " {")
    if optional and start < 0:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + len("\n    }")]


def strip(source):
    return re.sub(r"(?m)^(?:package|import) .*;\n", "", source)


def main(native, modes, core):
    source = (native / "allapps/AllAppsRecyclerView.java").read_text()
    names = (
        "public boolean onTouchEvent(MotionEvent e)",
        "public boolean onInterceptTouchEvent(MotionEvent e)",
        "protected void dispatchDraw(Canvas canvas)",
        "public float getContentTranslationY()",
        "public void setContentTranslationY(float y)",
        "public void onSearchResultsChanged()",
        "public void scrollToTop()",
        "private class OverScrollHelper implements SwipeDetector.Listener",
        "private class SpringMotionOnScrollListener extends RecyclerView.OnScrollListener",
    )
    members = "\n".join(member(source, name) for name in names)
    members += "\n" + "\n".join(member(source, name, optional=True) for name in (
        "private void installElasticEdges()",
        "public boolean fling(int velocityX, int velocityY)",
        "public void onScrollStateChanged(int state)",
        "private boolean flingEdgeScroll(int dx, int dy)",
        "public void draw(Canvas canvas)",
        "public void onWindowFocusChanged(boolean hasWindowFocus)",
        "protected void onVisibilityChanged(View changedView, int visibility)",
        "protected void onDetachedFromWindow()",
        "protected void onSizeChanged(int w, int h, int oldw, int oldh)",
        "public void onScrolled(int dx, int dy)",
        "private void retireElasticStretch()",
        "private void beginElasticInput()",
    ))
    helper = strip(core.read_text()) if core.exists() else ""
    field = (
        "final DrawerElasticStretch mDrawerElasticStretch = new DrawerElasticStretch(this);"
        if "DrawerElasticStretch mDrawerElasticStretch" in source else ""
    )
    damping = strip((native / "touch/OverScroll.java").read_text())
    fixture = Path(__file__).with_name("DrawerElasticStretchProbe.java.in").read_text()
    with tempfile.TemporaryDirectory() as tmp:
        java = Path(tmp) / "DrawerElasticStretchProbe.java"
        java.write_text(fixture.replace("/* MEMBERS */", members)
                        .replace("/* HELPER */", helper)
                        .replace("/* FIELD */", field)
                        .replace("/* INIT */", "installElasticEdges();" if
                                 "        installElasticEdges();\n" in source else "")
                        .replace("/* DAMPING */", damping))
        subprocess.run(["java", str(java), *modes], check=True, timeout=30)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("native", type=Path)
    parser.add_argument("modes", nargs="*")
    parser.add_argument("--helper-source", type=Path,
                        default=ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerElasticStretch.java",
                        help="Use the exact helper revision when testing an older native patch.")
    args = parser.parse_args()
    main(args.native, args.modes, args.helper_source)
