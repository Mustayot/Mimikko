#!/usr/bin/env python3
"""Measure pinned drawer header policies with host geometry doubles, not Android layout."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(text, signature):
    start = text.index("    " + signature + " {")
    return text[start:text.index("\n    }", start) + len("\n    }")]


def run(native):
    code = (native / "allapps/search/AppsSearchContainerLayout.java").read_text()
    batch = Path("app/src/main/java/com/android/launcher3/allapps/DrawerBatchEntry.java").read_text()
    start = batch.index("        int width = dp(header, originalArt ? 30 : 48);")
    end = batch.index("        field.setLayoutParams(fieldParams);", start)
    # Run the same geometry controls on the pre-recovery header.
    configure = "public void useClassicSearchRow(int fieldHeight, int inset, int buttonHeight)"
    body = method(code, configure) if configure in code else "    " + configure + " {}"
    scroll = code[code.index("                    int searchTopMargin ="):]
    scroll = scroll[:scroll.index(";") + 1]
    probe = TEMPLATE.replace("@CONFIGURE@", body).replace("@SCROLL@", scroll)
    measure = method(code, "protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec)")
    probe = probe.replace("@MEASURE@", measure)
    probe = probe.replace("@BUTTONS@", batch[start:end])
    with tempfile.TemporaryDirectory(prefix="drawer-header-") as tmp:
        test = Path(tmp, "DrawerHeaderProbe.java")
        test.write_text(probe)
        subprocess.run(["java", str(test)], check=True)
    chrome = Path("app/src/main/java/com/android/launcher3/allapps/ClassicDrawerSearchChrome.java").read_text()
    assert chrome.index("R.bool.local_drawer_search_art") < chrome.index("R.drawable.drawer_search_mark")
    assert chrome.index("R.drawable.drawer_search_mark") < chrome.index("if (mark == null || box == null)")
    assert "IME_ACTION_SEARCH" in chrome and "setTextColor(Color.WHITE)" in chrome
    assert chrome.index("field.setLayoutParams(params)") < chrome.index(".useClassicSearchRow(")
    assert "params.height, dp(field, 8), dp(field, 48)" in chrome
    assert "params.height, dp(field, 8), dp(field, 30)" in chrome
    assert "field.setVisibility(View.INVISIBLE)" in batch
    assert "ClassicDrawerSearchChrome.bind(" in (native / "allapps/AllAppsContainerView.java").read_text()
    print("DrawerHeaderProbe: local binding and invisible selection anchor PASS")


TEMPLATE = """class HeaderBase {
    public static void main(String[] args) { DrawerHeaderProbe.main(args); }
    protected void onMeasure(int w, int h) {}
}

class DrawerHeaderProbe extends HeaderBase {
    static final int GONE = 8;
    static class MarginLayoutParams {
        static final int WRAP_CONTENT = -2;
        int height, topMargin, bottomMargin, end;
        int getMarginEnd() { return end; }
        void setMarginEnd(int value) { end = value; }
    }
    static class FrameLayout {
        static class LayoutParams extends MarginLayoutParams {
            LayoutParams(int width, int height, int gravity) { this.height = height; }
        }
    }
    static class LayoutParams extends FrameLayout.LayoutParams {
        LayoutParams() { super(0, 0, 0); }
    }
    static final class View {
        LayoutParams params = new LayoutParams();
        int visibility;
        LayoutParams getLayoutParams() { return params; }
        void setLayoutParams(LayoutParams p) { params = p; }
        void setVisibility(int value) { visibility = value; }
    }
    static final class Insets { int top; }
    static final class Launcher {
        final Insets insets = new Insets();
        boolean vertical;
        Launcher getDeviceProfile() { return this; }
        boolean isVerticalBarLayout() { return vertical; }
        Launcher getDragLayer() { return this; }
        Insets getInsets() { return insets; }
    }
    static final class Gravity { static final int END = 1, BOTTOM = 2; }
    int dp(Object ignored, int value) { return value; }
    final Launcher mLauncher = new Launcher();
    final View mSearchInput = new View(), mDivider = new View();
    final MarginLayoutParams params = new MarginLayoutParams();
    final int mMinHeight = 60, mSearchBoxHeight = 48;
    boolean mClassicSearchRow;
    int paddingTop, left = 8, right = 8;
    MarginLayoutParams getLayoutParams() { return params; }
    void setLayoutParams(MarginLayoutParams p) { check(p == params, "unexpected header owner"); }
    void setPadding(int l, int t, int r, int b) { left = l; paddingTop = t; right = r; }
    int getPaddingTop() { return paddingTop; }

@CONFIGURE@
@MEASURE@

    int top() {
        Insets insets = mLauncher.insets;
@SCROLL@
        return searchTopMargin;
    }

    static void check(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
    }

    void exercise(int height, boolean wrapping, int status, boolean landscape, boolean originalArt) {
        Object header = this;
        View field = mSearchInput;
        params.height = 60;
        params.bottomMargin = -8;
        field.params.height = height;
        field.params.bottomMargin = 8;
        int target = originalArt ? 30 : 48;
        if (wrapping) useClassicSearchRow(height, 8, target);
@BUTTONS@
        mLauncher.vertical = landscape;
        mLauncher.insets.top = status;
        onMeasure(320, 600);
        if (!wrapping) {
            check(params.height == 60 + (landscape ? 0 : status) && params.bottomMargin == -8
                    && paddingTop == 0 && left == 8 && right == 8 && mDivider.visibility != GONE,
                    "stock geometry changed");
            check(top() == status + 4, "stock scroll range");
            return;
        }
        check(params.height == -2 && params.bottomMargin == 0 && mDivider.visibility == GONE,
                "included j9 must wrap the row, with no negative overlap or stock divider");
        check(paddingTop == (landscape ? 0 : status) && left == 0 && right == 0,
                "only one top inset; do not double the leading 8dp");
        int row = fieldParams.topMargin + fieldParams.height + fieldParams.bottomMargin;
        check(row == Math.max(height + 16, target), "fit text while keeping full tap targets");
        check(actionParams.height == target && folderParams.height == target, "profile button height");
        check(actionParams.bottomMargin >= 0 && actionParams.bottomMargin + target <= row
                && actionParams.bottomMargin == folderParams.bottomMargin, "both buttons inside");
        check(Math.abs(2 * actionParams.bottomMargin + target - 2 * fieldParams.bottomMargin - height) <= 1,
                "centers must agree to rounding");
        if (!landscape) check(top() == status + fieldParams.topMargin, "drag travel follows field");
        mLauncher.insets.top = 0;
        onMeasure(320, 600);
        check(paddingTop == 0, "stale inset on next pass");
    }
    public static void main(String[] args) {
        for (boolean vertical : new boolean[]{false, true}) {
            for (int status : new int[]{0, 24, 39}) {
                new DrawerHeaderProbe().exercise(48, false, status, vertical, false);
                for (int h : new int[]{30, 31, 32, 38, 47, 52, 75}) {
                    new DrawerHeaderProbe().exercise(h, true, status, vertical, false);
                    new DrawerHeaderProbe().exercise(h, true, status, vertical, true);
                }
            }
        }
        System.out.println("DrawerHeaderProbe: 42 shared wrapping and 6 stock fallback inset, row and travel cases PASS");
        System.out.println("DrawerHeaderProbe: 42 additional j9 inset, row and travel cases PASS");
    }
}
"""


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-drawer-header-probe.py patched/src/com/android/launcher3")
    run(Path(sys.argv[1]))
