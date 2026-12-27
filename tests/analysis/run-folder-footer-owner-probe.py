#!/usr/bin/env python3
"""Run the actual applied Folder footer and indicator callbacks against a host event queue."""
import argparse
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from importlib.util import module_from_spec, spec_from_file_location

HERE = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("native", type=Path, help="pinned Launcher3 root with maintained patch applied")
parser.add_argument("cases", nargs="*", default=["cancel", "rebind", "indicator", "ordinary"])
args = parser.parse_args()

spec = spec_from_file_location("closed_folder_preview_probe", HERE / "run-closed-folder-preview-probe.py")
reader = module_from_spec(spec)
spec.loader.exec_module(reader)
method = reader.method

java = args.native / "src/com/android/launcher3"
folder = (java / "folder/Folder.java").read_text(encoding="utf-8")
dots = (java / "pageindicators/PageIndicatorDots.java").read_text(encoding="utf-8")
native = method(folder, "public void animateOpen()")
start = native.index("        // Footer animation")
end = native.index("        mPageIndicator.stopAllAnimations();", start)
entry = native[start:end]
retire = "private void retireClassicFolderFooter(" in folder
hooks = dict(rebind=method(folder, "void bind(FolderInfo info)"),
             close=method(folder, "protected void handleClose(boolean animate)"),
             detach=method(folder, "protected void onDetachedFromWindow()"))
if retire:
    assert all("retireClassicFolderFooter();" in hook for hook in hooks.values())
    assert "retireClassicFolderFooter();" in native[:start]

fixture = (HERE / "FolderFooterOwnerProbe.java.in").read_text(encoding="utf-8")
fixture = (fixture.replace("$FOOTER", entry)
           .replace("$RETIRE", method(folder, "private void retireClassicFolderFooter(") if retire else "")
           .replace("$REBIND", "retireClassicFolderFooter();" if "retireClassicFolderFooter();" in hooks["rebind"] else "")
           .replace("$CLOSE", "retireClassicFolderFooter();" if "retireClassicFolderFooter();" in hooks["close"] else "")
           .replace("$DETACH", "retireClassicFolderFooter();" if "retireClassicFolderFooter();" in hooks["detach"] else "")
           .replace("$DOTS", "\n".join(method(dots, signature) for signature in
                   ("public void prepareEntryAnimation(", "public void playEntryAnimation(",
                    *(("public void cancelEntryAnimation(",) if "public void cancelEntryAnimation(" in dots else ())))))
with TemporaryDirectory(prefix="mimikko-folder-footer-") as temp:
    source = Path(temp) / "FolderFooterOwnerProbe.java"
    source.write_text(fixture, encoding="utf-8")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp, str(source)], check=True)
    subprocess.run(["java", "-cp", temp, "FolderFooterOwnerProbe", *args.cases], check=True)
