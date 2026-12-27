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
    parser.add_argument("--baseline", action="store_true")
    args = parser.parse_args()
    native = (args.launcher3 / "UninstallDropTarget.java").read_text()
    bits = [
        "public static boolean supportsDrop(Context context, ItemInfo info)",
        "private static ComponentName getUninstallTarget(",
        "public static boolean startUninstallActivity(\n",
    ]
    if args.baseline:
        bits.append("protected static void sendUninstallResult(")
        home = "boolean deliver(int code, boolean ok) { return false; } void retire() {}"
    else:
        bits.append("private static Intent systemUninstallIntent(")
        launcher = (args.launcher3 / "Launcher.java").read_text()
        hook = method(launcher, "public void onActivityResult(")
        assert hook.index("mAppUninstall.accept(") < hook.index("mFirstRun.onActivityResult(")
        assert "mAppUninstall.dispose();" in method(launcher, "public void onDestroy()")
        home = method(launcher, "boolean requestAppUninstall(").replace(
            "UninstallDropTarget.DropTargetResultCallback", "DropTargetResultCallback") + """
            final AppUninstallRequest mAppUninstall = new AppUninstallRequest();
            boolean deliver(int code, boolean ok) { return mAppUninstall.accept(code, ok); }
            void retire() { mAppUninstall.dispose(); }
        """
    text = Path(__file__).with_name("NativeUninstallProbe.java.in").read_text()
    text = text.replace("$LAUNCHER", home).replace("$TARGET", "\n".join(method(native, sig) for sig in bits))
    with TemporaryDirectory(prefix="native-uninstall-probe-") as temporary:
        directory = Path(temporary)
        test = directory / "NativeUninstallProbe.java"
        test.write_text(text)
        inputs = [str(test)]
        if not args.baseline:
            owner = Path("app/src/main/java/com/android/launcher3/AppUninstallRequest.java").read_text()
            source = directory / "AppUninstallRequest.java"
            source.write_text(owner.removeprefix("package com.android.launcher3;\n"))
            inputs.append(str(source))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temporary, *inputs], check=True)
        subprocess.run(["java", "-cp", temporary, "NativeUninstallProbe"], check=True)


if __name__ == "__main__":
    main()
