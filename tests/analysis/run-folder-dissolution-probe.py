#!/usr/bin/env python3
"""Exercise the native Folder's delayed single-child dissolution and slot ownership."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
NATIVE = "src/com/android/launcher3/folder/Folder.java"
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"


def method(source, signature):
    start = source.index(signature)
    start = source.rfind("\n", 0, start) + 1
    return source[start:source.index("\n    }", start) + 6]


def run():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("launcher3", type=Path, help="Git checkout containing pinned Launcher3")
    args.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    opts = args.parse_args()
    with tempfile.TemporaryDirectory(prefix="mimikko-folder-dissolve-") as tmp:
        work = Path(tmp)
        native = work / NATIVE
        native.parent.mkdir(parents=True)
        native.write_bytes(subprocess.check_output(
            ["git", "-C", str(opts.launcher3), "show", f"{PIN}:{NATIVE}"]))
        patch, = [part for part in re.split(r"(?=^diff --git )", opts.patch.read_text(), flags=re.M)
                  if part.startswith(f"diff --git a/{NATIVE} ")]
        change = work / "folder.patch"
        change.write_text(patch)
        subprocess.run(["git", "apply", "--check", "--unidiff-zero", str(change)], cwd=work, check=True)
        subprocess.run(["git", "apply", "--unidiff-zero", str(change)], cwd=work, check=True)
        subprocess.run(["git", "apply", "-R", "--check", "--unidiff-zero", str(change)], cwd=work, check=True)
        text = native.read_text()
        finish = method(text, "void replaceFolderWithFinalItem()")
        bind = method(text, "void bind(FolderInfo info)")
        remove = method(text, "void onRemove(ShortcutInfo item)")
        assert "replaceFolderWithFinalItem()" in remove
        assert "replaceFolderWithFinalItem()" in method(text, "void onDropCompleted(")
        assert "replaceFolderWithFinalItem()" in method(text, "void closeComplete(")
        owner_method = ""
        bind_scope = ""
        post = ""
        pending = ""
        if "mPendingDissolution" in text:
            pending = "    private Runnable mPendingDissolution;"
            owner_method = method(text, "boolean ownsDissolutionSlot(") + "\n" + method(text, "void dissolveOwnedFolder(")
            post = method(text, "void scheduleSparseFolderCleanup()")
            bind_scope = bind[bind.index("        mPendingDissolution = null;"):
                              bind.index("        ArrayList<ShortcutInfo> children")]
            assert "scheduleSparseFolderCleanup()" in bind
        else:
            # The predecessor posts inside bind; execute precisely that runnable on the double.
            start = bind.index("        mFolderIcon.post(")
            post = "    private void scheduleSparseFolderCleanup() {\n" + bind[start:]
            bind_scope = "        mInfo = info;"
        p = work / "FolderDissolutionProbe.java"
        p.write_text((Path(__file__).with_name("FolderDissolutionProbe.java.in").read_text()
                      .replace("$FIELDS", pending)
                      .replace("$DISSOLVE", finish.replace("@Thunk ", ""))
                      .replace("$OWNS", owner_method).replace("$POST", post).replace("$BIND", bind_scope)))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, p], check=True)
        subprocess.run(["java", "-cp", tmp, "FolderDissolutionProbe"], check=True)


if __name__ == "__main__":
    run()
