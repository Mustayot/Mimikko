#!/usr/bin/env python3
"""Compile exact pinned native uninstall and Launcher result routes with host doubles."""
import argparse
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path)
    args = parser.parse_args()
    native = (args.launcher3 / "UninstallDropTarget.java").read_text()
    bits = [
        "public static boolean supportsDrop(Context context, ItemInfo info)",
        "private static ComponentName getUninstallTarget(",
        "public static boolean startUninstallActivity(final Launcher launcher, ItemInfo info)",
    ]
    bits.append("private static Intent systemUninstallIntent(")
    launcher = (args.launcher3 / "Launcher.java").read_text()
    hook = method(launcher, "public void onActivityResult(")
    assert hook.index("mAppUninstall.accept(requestCode)") < hook.index("mFirstRun.onActivityResult(")
    assert "mAppUninstall.dispose();" in method(launcher, "public void onDestroy()")
    home = method(launcher, "boolean requestAppUninstall(") + """
        final AppUninstallRequest mAppUninstall = new AppUninstallRequest();
        boolean deliver(int code, boolean ok) { return mAppUninstall.accept(code); }
        void retire() { mAppUninstall.dispose(); }
    """
    text = Path(__file__).with_name("NativeUninstallProbe.java.in").read_text()
    text = text.replace("$LAUNCHER", home).replace("$TARGET", "\n".join(method(native, sig) for sig in bits))
    with TemporaryDirectory(prefix="native-uninstall-probe-") as temporary:
        directory = Path(temporary)
        test = directory / "NativeUninstallProbe.java"
        test.write_text(text)
        owner = Path("app/src/main/java/com/android/launcher3/AppUninstallRequest.java").read_text()
        source = directory / "AppUninstallRequest.java"
        source.write_text(owner.removeprefix("package com.android.launcher3;\n"))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temporary,
                        str(test), str(source)], check=True)
        subprocess.run(["java", "-cp", temporary, "NativeUninstallProbe"], check=True)
        drop_source = Path(__file__).with_name("NativeUninstallDropProbe.java.in").read_text()

        def native_methods(path, signatures):
            code = (args.launcher3 / path).read_text()
            return "\n".join(method(code, signature) for signature in signatures)

        source_callbacks = ("public void onDropCompleted(", "public void deferCompleteDropAfterUninstallActivity(",
                            "public void onDragObjectRemoved(")
        seams = {
            "TARGET": native_methods("UninstallDropTarget.java", ("public static boolean opensPackageConfirmation(",
                      "public void onDrop(", "public void completeDrop(")),
            "WORKSPACE": native_methods("Workspace.java", source_callbacks),
            "FOLDER": native_methods("folder/Folder.java", source_callbacks),
            "DRAG": native_methods("dragndrop/DragController.java", ("private void drop(", "private void completeUninstallDrop(",
                    "public boolean isDragging(", "private void endDrag(", "private void callOnDragEnd(")),
            "MODEL": native_methods("LauncherModel.java", ("public void onPackageRemoved(", "public void onPackagesRemoved(",
                     "public void onPackagesUnavailable(")),
        }
        icon = (args.launcher3 / "folder/FolderIcon.java").read_text()
        icon_drop = method(icon, "private void onDrop(final ShortcutInfo item, DragView animateView")
        tail = icon_drop.rsplit("} else {", 1)[1]
        assert tail.strip() == "addItem(item);\n        }\n    }", "null preview must not defer FolderIcon restoration"
        package_update = (args.launcher3 / "model/PackageUpdatedTask.java").read_text()
        assert "ItemInfoMatcher.ofPackages(removedPackages, mUser)" in package_update
        info = (args.launcher3 / "InfoDropTarget.java").read_text()
        assert "startDetailsActivityForInfo(d.dragInfo, mLauncher, callback);" in method(info, "public void completeDrop(")
        for key, block in seams.items():
            drop_source = drop_source.replace("$" + key, block)
        drop = directory / "NativeUninstallDropProbe.java"
        drop.write_text(drop_source)
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temporary,
                        str(drop), str(source)], check=True)
        subprocess.run(["java", "-cp", temporary, "NativeUninstallDropProbe"], check=True)



if __name__ == "__main__":
    main()
