#!/usr/bin/env python3
"""Run the exact Overview target, native drag phases and controller with JVM view doubles."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(source, signature, optional=False):
    start = source.find("    " + signature + " {")
    if start < 0 and optional:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + len("\n    }")]


def drag_sample(touch, action):
    step = touch[touch.index("case MotionEvent.ACTION_" + action + ":"):]
    start = step.index("// Update the last motion position")
    end = step.index("updateDragViewTranslationDuringDrag();", start) + len(
        "updateDragViewTranslationDuringDrag();")
    assert step.index("handleReorderingDrop(mDragView, ev, " +
                      ("true" if action == "UP" else "false") + ")", start) > end
    return step[start:end]


def run(native, header, drop):
    launcher = (native / "Launcher.java").read_text()
    pager = (native / "PagedView.java").read_text()
    layer = (native / "dragndrop/DragLayer.java").read_text()
    touch = method(pager, "public boolean onTouchEvent(MotionEvent ev)")
    template = Path(__file__).with_name("OverviewPageTargetProbe.java.in").read_text()
    header_methods = [
        "void showTarget(boolean dragging)",
        "boolean hitsTarget(float screenX, float screenY)",
        "void captureDropPage(DragLayer layer, CellLayout page)",
        "boolean ownsDropPage(CellLayout page)",
        "boolean hitsTarget(DragLayer layer, CellLayout page)",
        "private int dropPosition(DragLayer layer, CellLayout page)",
    ]
    controller = [
        "void beginOverviewPageDrop()",
        "boolean trackOverviewPageDrop(CellLayout page, long screen, MotionEvent event, boolean released)",
        "void finishOverviewPageDrop()",
        "private void interruptOverviewPageDrop()",
        "void cancelOverviewPageDrop()",
        "long removableOverviewPage()",
        "private boolean canUseOverview()",
        "private boolean canActivateOverviewHeader()",
    ]
    for key, value in {
        "HEADER": "\n".join(method(header.read_text(), name, i != 0)
                            for i, name in enumerate(header_methods)),
        "CONTROLLER": "\n".join(method(launcher, name) for name in controller),
        "LAYER_MAP": method(layer, "public float getDescendantRectRelativeToSelf(View descendant, Rect r)"),
        "MOTION": method(pager, "private void updateDragViewTranslationDuringDrag()"),
        "MOVE": drag_sample(touch, "MOVE"),
        "UP": drag_sample(touch, "UP"),
        "STATE": drop.read_text().split("package com.android.launcher3;", 1)[1],
    }.items():
        template = template.replace("@" + key + "@", value)
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-target-") as scratch:
        source = Path(scratch, "OverviewPageTargetProbe.java")
        source.write_text(template)
        subprocess.run(["java", str(source)], check=True)
    setup = launcher[launcher.index("mOverviewHeader = new WorkspaceOverviewHeader(this,"):]
    assert setup.index("mDragLayer.addView(mOverviewHeader, top);") < setup.index(
        "mOverviewHomeButton = mOverviewHeader.homeButton();")
    assert "this::canActivateOverviewHeader, this::chooseOverviewHomePage" in setup
    assert "mWorkspaceMenu.openSystemSettings()" in setup
    assert "mOverviewHomeButton = findViewById(R.id.overview_home_screen)" not in launcher
    assert "overview_home_screen" not in (
        native.parents[3] / "res/layout/overview_panel.xml").read_text()
    assert "android.R.drawable.ic_menu_delete" in header.read_text()
    assert "interruptOverviewPageDrop();" in method(launcher, "public void startBinding()")
    assert "interruptOverviewPageDrop();" in method(launcher, "public void onWindowFocusChanged(boolean hasFocus)")
    assert "mWorkspacePageRemoval.request(removableOverviewPage())" in launcher
    print("OverviewPageTargetProbe: ordinary wiring, explicit Remove and native revocation fences PASS")


if __name__ == "__main__":
    if len(sys.argv) != 4:
        raise SystemExit("usage: run-overview-page-target-probe.py patched/src/com/android/launcher3 header.java drop.java")
    run(*(Path(arg) for arg in sys.argv[1:]))
