#!/usr/bin/env python3
"""Run the exact drawer selection entry and cancel paths with offline synthetic identities."""
from pathlib import Path
import subprocess
import tempfile


def method(source, signature):
    start = source.index("    " + signature + " {\n")
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    launcher = Path("app/src/main/java/com/android/launcher3")
    batch = (launcher / "DrawerBatchAdd.java").read_text()
    selection = (launcher / "DrawerBatchSelection.java").read_text()
    entry = (launcher / "allapps/DrawerBatchEntry.java").read_text()
    native = "\n".join(line[1:] for line in Path("app/launcher3.patch").read_text().splitlines()
                       if line.startswith("+") and not line.startswith("+++"))
    ownership = "\n\n".join(method(native, signature) for signature in (
        "public long companionScreenId()", "private boolean presentsCompanion()",
        "long drawerBatchScreen()",
    ))
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-modes-") as directory:
        compiled = Path(directory)
        probe = (Path(__file__).with_name("DrawerBatchModesProbe.java.in")).read_text()
        methods = "\n\n".join(method(batch, signature) for signature in (
            "private void open(boolean folder)", "boolean selectable(AppInfo app)",
            "boolean active()", "void toggle(AppInfo app)", "void dismiss()", "private void confirm()",
            "boolean cancelFromUser()", "private boolean ownsPage(long screen, CellLayout page)",
        ))
        # Keep the native FrameLayout math unchanged in the projection; validate the
        # logical positions rather than looking for particular source strings.
        layout_start = entry.index("        int width = dp(header, originalArt ? 30 : 48);")
        layout_end = entry.index("        field.setLayoutParams(fieldParams);", layout_start)
        layout = entry[layout_start:layout_end]
        # Run the behavior regression on the predecessor too. Once the owned cancel
        # path exists, exercise it independently of the mocked Android window.
        cancel = (method(entry, "public void cancelFromUser()")
                  if "    public void cancelFromUser() {" in entry else "")
        (compiled / "DrawerBatchModesProbe.java").write_text(
            probe.replace("$BATCH", methods).replace("$CANCEL", cancel).replace("$LAYOUT", layout)
                 .replace("$NATIVE", ownership)
        )
        (compiled / "DrawerBatchCarry.java").write_text(
            (launcher / "DrawerBatchCarry.java").read_text().removeprefix("package com.android.launcher3;\n")
        )
        (compiled / "DrawerBatchSelection.java").write_text(
            selection.removeprefix("package com.android.launcher3;\n")
        )
        (compiled / "CompanionPageTopology.java").write_text(
            (launcher / "CompanionPageTopology.java").read_text()
            .removeprefix("package com.android.launcher3;\n")
        )
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        "DrawerBatchModesProbe.java", "DrawerBatchSelection.java", "DrawerBatchCarry.java",
                        "CompanionPageTopology.java"],
                       cwd=compiled, check=True)
        subprocess.run(["java", "-cp", str(compiled), "DrawerBatchModesProbe"], check=True)


if __name__ == "__main__":
    main()
