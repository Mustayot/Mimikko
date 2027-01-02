#!/usr/bin/env python3
"""Run the actual pinned Launcher Home-intent callback against native surface doubles."""
import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory


def method(source, name, optional=False):
    start = re.search(r"^    (?:(?:private|protected|public) )?[A-Za-z][^\n{]*? " + name + r"\(", source, re.M)
    if not start and optional:
        return ""
    assert start, name
    return source[start.start():source.index("\n    }", start.end()) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher", type=Path)
    parser.add_argument("--workspace-menu", type=Path, default=Path(__file__).resolve().parents[2]
                        / "app/src/main/java/com/android/launcher3/WorkspaceMenu.java")
    launcher_dir = Path(__file__).resolve().parents[2] / "app/src/main/java/com/android/launcher3"
    parser.add_argument("--modal-only", choices=("quick-menu", "bottom-panel", "notes-drawer"))
    args = parser.parse_args()
    source = args.launcher.read_text(encoding="utf-8")
    native = "\n".join((method(source, "onNewIntent"), method(source, "canRetargetHomeIntent", True),
                        method(source, "cancelManualPinLanding")))
    landing = method((launcher_dir / "ManualPinPageLanding.java").read_text(encoding="utf-8"), "retire")
    owner = args.workspace_menu.read_text(encoding="utf-8")
    menus = "\n".join(method(owner, name, optional=name in ("hasHomeIntentOverlay", "hasShowingQuickMenu"))
                      for name in ("hasFloatingModeMenu", "retireFloatingModeMenu", "retireExplicitDrawerVisit", "dismiss",
                                   "closeBottomPanel", "hasHomeIntentOverlay", "hasShowingQuickMenu"))
    notes_touch = (launcher_dir / "NotesDrawerTouch.java").read_text(encoding="utf-8")
    secure_notes = (launcher_dir / "SecureNotesDrawer.java").read_text(encoding="utf-8")
    notes = "\n".join(method(notes_touch, name, optional=name == "hasHomeIntentOverlay")
                      for name in ("hasHomeIntentOverlay", "close"))
    note_owner = method(secure_notes, "isOpen")
    first_run = launcher_dir.parents[2] / "org/mimikko/launcher/FirstRun.java"
    guide = method(first_run.read_text(encoding="utf-8"), "ownsHomeReentry", True)
    probe = Path(__file__).with_name("HomeIntentReturnProbe.java.in").read_text(encoding="utf-8")
    with TemporaryDirectory(prefix="mimikko-home-return-") as scratch:
        path = Path(scratch) / "HomeIntentReturnProbe.java"
        path.write_text(probe.replace("/* NATIVE METHODS */", native)
                        .replace("/* MENU OWNER METHODS */", menus)
                        .replace("/* NOTES TOUCH METHODS */", notes)
                        .replace("/* SECURE NOTES QUERY */", note_owner)
                        .replace("/* GUIDE OWNER QUERY */", guide)
                        .replace("/* LANDING RETIRE */", landing), encoding="utf-8")
        subprocess.run(["java", str(path), *([args.modal_only] if args.modal_only else [])], check=True)


if __name__ == "__main__":
    main()
