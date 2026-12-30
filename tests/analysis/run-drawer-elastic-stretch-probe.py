#!/usr/bin/env python3
"""Execute actual native drawer overscroll listener and draw against isolated Android peers."""
from pathlib import Path
import re
import subprocess
import sys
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


def main(native):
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
    )
    members = "\n".join(member(source, name) for name in names)
    members += "\n" + "\n".join(member(source, name, optional=True) for name in (
        "public void draw(Canvas canvas)",
        "public void onWindowFocusChanged(boolean hasWindowFocus)",
        "protected void onVisibilityChanged(View changedView, int visibility)",
        "protected void onDetachedFromWindow()",
        "protected void onSizeChanged(int w, int h, int oldw, int oldh)",
        "public void onScrolled(int dx, int dy)",
        "private void retireElasticStretch()",
        "private void beginElasticInput()",
    ))
    core = ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerElasticStretch.java"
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
                        .replace("/* DAMPING */", damping))
        subprocess.run(["java", str(java)], check=True, timeout=30)


if __name__ == "__main__":
    main(Path(sys.argv[1]))
