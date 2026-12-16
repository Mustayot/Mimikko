"""Exercise actual ClassicVoice constructors against injected Android lifecycle doubles."""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile

LOOPER = """package android.os;
public final class Looper {}"""

HANDLER = """package android.os;
public class Handler {
    public static boolean fail;
    public Handler(Looper looper) {
        if (fail) throw new IllegalStateException("handler");
    }
    public boolean post(Runnable run) { run.run(); return true; }
}"""

THREAD = """package android.os;
public class HandlerThread {
    public static int starts, quits;
    public HandlerThread(String name) {}
    public void start() { starts++; }
    public Looper getLooper() { return new Looper(); }
    public boolean quitSafely() { quits++; return true; }
}"""

TEST = """package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.HandlerThread;
import java.lang.reflect.Proxy;

public final class VoiceConstructionHost {
    static int tracked, removed;
    static void check(boolean truth) {
        if (!truth) throw new AssertionError("ClassicVoice lifecycle");
    }
    static SharedPreferences settings(boolean registerFails, boolean unregisterFails) {
        return (SharedPreferences) Proxy.newProxyInstance(SharedPreferences.class.getClassLoader(),
                new Class<?>[] {SharedPreferences.class}, (receiver, method, values) -> {
                    switch (method.getName()) {
                        case "registerOnSharedPreferenceChangeListener":
                            tracked++;
                            if (registerFails) throw new IllegalStateException("register");
                            return null;
                        case "unregisterOnSharedPreferenceChangeListener":
                            removed++;
                            if (unregisterFails) throw new IllegalStateException("unregister");
                            return null;
                        default: throw new AssertionError(method.getName());
                    }
                });
    }
    public static void main(String[] args) {
        Handler.fail = true;
        try {
            new ClassicVoice(null, null, settings(false, false));
            throw new AssertionError("expected handler failure");
        } catch (IllegalStateException expected) {
            check("handler".equals(expected.getMessage()));
        }
        check(HandlerThread.starts == 1 && HandlerThread.quits == 1 && tracked == 0 && removed == 0);
        Handler.fail = false;
        PlaybackTrialOwner owner = new PlaybackTrialOwner(ignored -> {});
        int[] closedSurface = {0};
        try {
            owner.setup(() -> {
                owner.ownSurface(() -> closedSurface[0]++);
                return new ClassicVoice(null, null, settings(true, true));
            });
            throw new AssertionError("expected partial registration failure");
        } catch (IllegalStateException expected) {
            check("register".equals(expected.getMessage()) && expected.getSuppressed().length == 1);
        }
        check(HandlerThread.starts == 2 && HandlerThread.quits == 2 && tracked == 1 && removed == 1);
        owner.close();
        check(closedSurface[0] == 1);
        ClassicVoice voice = new ClassicVoice(null, null, settings(false, true));
        try {
            voice.release();
            throw new AssertionError("expected unregistration failure");
        } catch (IllegalStateException expected) {
            check("unregister".equals(expected.getMessage()));
        }
        check(HandlerThread.starts == 3 && HandlerThread.quits == 3 && tracked == 2 && removed == 2);
        System.out.println("PASS: handler, partial registration and terminal release failure controls");
    }
}"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("api", type=Path)
    parser.add_argument("classes", type=Path)
    args = parser.parse_args()
    source = (Path(__file__).resolve().parents[3]
              / "app/src/main/java/org/mimikko/launcher/companion/ClassicVoice.java")
    with tempfile.TemporaryDirectory(prefix="classic-voice-host-") as out:
        root = Path(out)
        for name, data in (("Looper", LOOPER), ("Handler", HANDLER),
                           ("HandlerThread", THREAD), ("VoiceConstructionHost", TEST)):
            (root / (name + ".java")).write_text(data, encoding="utf-8")
        classpath = os.pathsep.join(map(str, (args.classes.resolve(), args.api.resolve())))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-cp", classpath, "-d", out, str(source),
                        *(str(file) for file in sorted(root.glob("*.java")))], check=True)
        subprocess.run(["java", "-cp", out + os.pathsep + classpath,
                        "org.mimikko.launcher.companion.VoiceConstructionHost"], check=True)


if __name__ == "__main__":
    main()
