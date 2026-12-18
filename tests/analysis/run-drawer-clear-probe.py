#!/usr/bin/env python3
"""Exercise the exact production clear-search methods with view doubles, not Android UI."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile


def main():
    source = Path("app/src/main/java/com/android/launcher3/allapps/DrawerBatchEntry.java").read_text()
    methods = []
    for name in ("canClearSearch", "clearSearch", "updateClearSearch"):
        start = re.search(rf"^    private (?:void|boolean) {name}\(\) \{{", source, re.M)
        end = source.index("\n    }", start.end())
        methods.append(source[start.start():end + len("\n    }")])
    width = re.search(r"clearWidth = dp\(header, (\d+)\);", source).group(1)
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-clear-") as folder:
        probe = Path(folder) / "DrawerClearProbe.java"
        probe.write_text(TEMPLATE.replace("$CLEAR_METHODS", "\n\n".join(methods))
                         .replace("$CLEAR_WIDTH", width))
        subprocess.run(["java", str(probe)], check=True)


TEMPLATE = """final class DrawerClearProbe {
    static final class View {
        static final int VISIBLE = 0, GONE = 8;
        int visibility;
        void setVisibility(int value) { visibility = value; }
    }
    static final class Field {
        boolean enabled = true, focused;
        String query = "";
        int end = 7, writes;
        boolean isEnabled() { return enabled; }
        int length() { return query.length(); }
        void requestFocus() { focused = true; }
        void setText(String value) { query = value; writes++; }
        int getPaddingEnd() { return end; }
        int getPaddingStart() { return 2; }
        int getPaddingTop() { return 3; }
        int getPaddingBottom() { return 5; }
        void setPaddingRelative(int start, int top, int wanted, int bottom) {
            expect(start == 2 && top == 3 && bottom == 5, "preserve other padding");
            end = wanted;
        }
    }
    static final int searchEndPadding = 7, clearWidth = $CLEAR_WIDTH;
    final View clearSearch = new View();
    final Field field = new Field();
    boolean selecting;

$CLEAR_METHODS

    static void expect(boolean condition, String why) {
        if (!condition) throw new AssertionError(why);
    }

    public static void main(String[] args) {
        var probe = new DrawerClearProbe();
        probe.updateClearSearch();
        expect(probe.clearSearch.visibility == View.GONE && probe.field.end == 7, "empty");
        probe.field.query = "test";
        probe.updateClearSearch();
        probe.updateClearSearch();
        expect(probe.clearSearch.visibility == View.VISIBLE && probe.field.end == searchEndPadding + clearWidth, "show once");
        probe.selecting = true;
        probe.clearSearch();
        probe.updateClearSearch();
        expect(probe.field.query.equals("test") && !probe.field.focused
                && probe.clearSearch.visibility == View.GONE && probe.field.end == 7, "selection");
        probe.selecting = false;
        probe.field.enabled = false;
        probe.clearSearch();
        expect(probe.field.writes == 0, "disabled");
        probe.field.enabled = true;
        probe.clearSearch();
        probe.updateClearSearch();
        expect(probe.field.focused && probe.field.query.isEmpty() && probe.field.writes == 1
                && probe.clearSearch.visibility == View.GONE && probe.field.end == 7, "clear and refocus");
        probe.clearSearch();
        expect(probe.field.writes == 1, "no empty rewrite");
        System.out.println("DrawerClearProbe: all visibility, focus and mode guards passed");
    }
}
"""

if __name__ == "__main__":
    if len(sys.argv) != 1:
        raise SystemExit("run from the repository root; no arguments")
    main()
