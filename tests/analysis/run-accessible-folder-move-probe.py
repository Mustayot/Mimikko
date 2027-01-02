#!/usr/bin/env python3
"""Run the applied native accessibility move-out branch on ordinary synthetic folder views."""
from pathlib import Path
import argparse
import subprocess
import tempfile


def extract(source, signature, optional=False):
    start = source.find("    " + signature)
    if start < 0 and optional:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("delegate", type=Path, help="applied pinned LauncherAccessibilityDelegate.java")
    parser.add_argument("launcher", type=Path, help="applied Launcher.java")
    parser.add_argument("--baseline", action="store_true")
    args = parser.parse_args()
    source = args.delegate.read_text()
    start = source.index("        } else if (action == MOVE_TO_WORKSPACE) {")
    stop = source.index("        } else if (action == RESIZE) {", start)
    move = source[start:stop].replace("        } else if", "        if", 1) + "        }"
    methods = "\n".join(extract(source, signature, args.baseline) for signature in (
        "private boolean moveFolderChildToWorkspace(",
        "private static boolean ownsFolderChild(", "protected long findSpaceOnWorkspace(",
    ))
    launcher = args.launcher.read_text()
    owner = extract(launcher, "public boolean ownsCompanionDesktopCell(")
    # Current native ownership resolves the companion ID through the typed marker.
    # The existing folder-placement fixture is explicitly legacy and has no marker.
    owner += "\n" + extract(launcher, "public long companionScreenId(", args.baseline)
    template = Path(__file__).with_name("AccessibleFolderMoveProbe.java.in").read_text()
    test = template.replace("$ACTION", move).replace("$METHODS", methods).replace("$OWNER", owner)
    with tempfile.TemporaryDirectory(prefix="mimikko-accessible-folder-") as scratch:
        path = Path(scratch) / "AccessibleFolderMoveProbe.java"
        path.write_text(test)
        command = ["java", str(path)] + (["predecessor"] if args.baseline else [])
        result = subprocess.run(command, capture_output=True, text=True)
        assert result.returncode == 0, result.stderr
        print(result.stdout, end="")


if __name__ == "__main__":
    main()
