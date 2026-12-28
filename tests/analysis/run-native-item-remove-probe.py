#!/usr/bin/env python3
"""Exercise pinned native item Remove and independently owned workspace-page pruning."""
import argparse
from pathlib import Path
import hashlib
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
NATIVE = "src/com/android/launcher3"
PINNED = {
    "DeleteDropTarget": "e51ca09f97d0cc2b8561bff04d2b294547738cb6ac562b3733fd2d097f49f37f",
    "Launcher": "70be33a03e0a2a5ca9bba3670a630225f857ec3b65a4327c70e7ad233f4ab7ac",
    "Workspace": "0fdf9fcf9433e966c0654052ff726a3d972397e6e865bfb05b053d3b0cb14747",
    "accessibility/LauncherAccessibilityDelegate":
        "8ff6e7cc5be23f793394661c86714547dbf8508861f9c28d81e16e3701cdce9f",
}
FILES = {name: f"{NATIVE}/{name}.java" for name in PINNED}


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("launcher3", type=Path, help="pristine Launcher3 source at the app's pinned revision")
    args.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    options = args.parse_args()
    patch = options.patch.resolve()
    with tempfile.TemporaryDirectory(prefix="mimikko-item-remove-") as directory:
        work = Path(directory)
        (work / NATIVE).mkdir(parents=True)
        for name, file in FILES.items():
            original = (options.launcher3 / file).read_bytes()
            if hashlib.sha256(original).hexdigest() != PINNED[name]:
                raise ValueError(f"{file} is not the pinned Launcher3 input")
            (work / file).parent.mkdir(parents=True, exist_ok=True)
            (work / file).write_bytes(original)
        apply = ["git", "apply", "--unidiff-zero"] + ["--include=" + f for f in FILES.values()]
        subprocess.run([*apply, "--check", patch], cwd=work, check=True)
        subprocess.run([*apply, patch], cwd=work, check=True)
        subprocess.run([*apply, "-R", "--check", patch], cwd=work, check=True)
        source = {k: (work / v).read_text(encoding="utf-8") for k, v in FILES.items()}
        delete = source["DeleteDropTarget"]
        scoped = "private static void removeWorkspaceOrFolderItem("
        helper = method(delete, "public static void removeWorkspaceOrFolderItem(")
        if scoped in delete:
            helper += "\n" + method(delete, scoped)
        accessible = source["accessibility/LauncherAccessibilityDelegate"]
        start = accessible.index("        if (action == REMOVE) {")
        stop = accessible.index("        } else if (action == INFO) {", start)
        action = accessible[start:stop] + "        }"
        owner = ROOT / "app/src/main/java/org/mimikko/launcher/companion/HomePages.java"
        (work / "HomePages.java").write_text(owner.read_text(encoding="utf-8").removeprefix("package org.mimikko.launcher.companion;\n"), encoding="utf-8")
        template = Path(__file__).with_name("NativeItemRemoveProbe.java.in").read_text()
        updated = (template.replace("$ACTION", action).replace("$REMOVE", helper)
                   .replace("$DROP", method(delete, "public void completeDrop("))
                   .replace("$LAUNCHER", "\n".join(method(source["Launcher"], sig) for sig in (
                        "public boolean removeItem(", "private void deleteWidgetInfo(")))
                   .replace("$PRUNE", method(source["Workspace"], "public void stripEmptyScreens()")))
        probe = work / "NativeItemRemoveProbe.java"
        probe.write_text(updated, encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        "-d", directory, probe, work / "HomePages.java"], check=True)
        subprocess.run(["java", "-cp", directory, "NativeItemRemoveProbe"], check=True)


if __name__ == "__main__":
    main()
