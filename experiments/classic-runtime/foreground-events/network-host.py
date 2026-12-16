"""Foreground network reactions through real event, selection, motion and speech code; no Android I/O."""
import argparse
import os
from pathlib import Path
import runpy
import subprocess
import tempfile

PLATFORM = {
    "Handler": """package android.os;
public class Handler {
    public Handler(Looper unused) {}
    public Runnable pending;
    public boolean post(Runnable run) { run.run(); return true; }
    public boolean postDelayed(Runnable run, long ms) {
        if (ms != 500 || pending != null) throw new AssertionError("settling window");
        pending = run;
        return true;
    }
    public void removeCallbacks(Runnable task) {
        if (pending == task) pending = null;
    }
    public void fire() {
        SystemClock.now += 500;
        Runnable task = pending;
        pending = null;
        task.run();
    }
}""",
    "Network": "package android.net; public class Network {}",
    "NetworkCapabilities": """package android.net;
public class NetworkCapabilities {
    public static final int TRANSPORT_WIFI = 1, TRANSPORT_CELLULAR = 0, TRANSPORT_VPN = 4;
    final int mask;
    public NetworkCapabilities(int mask) { this.mask = mask; }
    public boolean hasTransport(int transport) { return (mask & (1 << transport)) != 0; }
}""",
    "ConnectivityManager": """package android.net;
public class ConnectivityManager {
    public static class NetworkCallback {
        public void onAvailable(Network network) {}
        public void onCapabilitiesChanged(Network network, NetworkCapabilities caps) {}
        public void onLost(Network network) {}
    }
    public NetworkCallback callback;
    public Network route;
    public int starts, stops;
    public boolean fail;
    public Network getActiveNetwork() { return route; }
    public NetworkCapabilities getNetworkCapabilities(Network link) {
        return new NetworkCapabilities(2);
    }
    public void registerDefaultNetworkCallback(NetworkCallback current, android.os.Handler ui) {
        if (callback != null) throw new AssertionError("duplicate registration");
        callback = current;
        starts++;
        if (fail) throw new SecurityException();
    }
    public void unregisterNetworkCallback(NetworkCallback current) {
        if (callback != current) throw new AssertionError("wrong callback");
        callback = null;
        stops++;
    }
}""",
    "Context": """package android.content;
public class Context {
    public android.net.ConnectivityManager manager = new android.net.ConnectivityManager();
    public boolean denied;
    public Context getApplicationContext() { return this; }
    public int checkSelfPermission(String permission) {
        if (!"android.permission.ACCESS_NETWORK_STATE".equals(permission)) throw new AssertionError();
        return denied ? -1 : 0;
    }
    public <T> T getSystemService(Class<T> type) {
        if (denied) throw new AssertionError("ordinary profile");
        return type.cast(manager);
    }
}""",
}

HOST = """package org.mimikko.launcher.companion;
import android.content.*;
import android.net.*;
import android.media.*;
import android.os.*;
import java.lang.reflect.Proxy;
import java.time.LocalTime;
import java.util.*;

public class NetworkHost implements ClassicPerformer.Surface, ClassicSession.Timer {
    final Context app = new Context();
    final ConnectivityManager cm = app.manager;
    final Handler ui = new Handler(null);
    final ClassicConnectivityInput input = new ClassicConnectivityInput(app, ui);
    final Map<String,Boolean> values = new HashMap<>();
    final SharedPreferences prefs = (SharedPreferences) Proxy.newProxyInstance(
            getClass().getClassLoader(), new Class<?>[] {SharedPreferences.class}, (o, m, args) -> {
                switch (m.getName()) {
                    case "registerOnSharedPreferenceChangeListener":
                    case "unregisterOnSharedPreferenceChangeListener": return null;
                    case "getBoolean": return values.getOrDefault(args[0], (Boolean) args[1]);
                    default: throw new AssertionError(m.getName());
                }
            });
    final AudioManager audio = new AudioManager();
    final ClassicVoice voice = new ClassicVoice(new ClassicPack(), audio, prefs);
    static ClassicActions.Row row(String name) {
        return new ClassicActions.Row(name, "s", "zh", 1, "",
                new ClassicSession.Order(1, 100, "voice", "lip", name, 0, 0));
    }
    final ClassicActions actions = new ClassicActions(Arrays.asList(row("wifi_yes"), row("wifi_no"),
            row("network_yes"), row("network_no"), row("sleep_idle"), row("wifi_yes_noon")),
            "s", "zh", 1, "", new Random(1));
    LocalTime time = LocalTime.NOON;
    boolean live = true;
    final ClassicPerformer performer = new ClassicPerformer(actions,
            new ClassicActionTiming(ClassicActionTiming.l3NamedActionBands()), this, () -> time,
            () -> live, voice::canSpeak, this, voice);
    final ClassicSession session = new ClassicSession(performer, this, () -> {});
    ClassicPerformer.Presentation window;
    final List<String> bodies = new ArrayList<>();
    int checks, lips;
    void check(boolean value, String msg) {
        if (!value) throw new AssertionError(msg);
        checks++;
    }
    public long now() { return SystemClock.now; }
    public boolean schedule(Runnable task, long delay) { return true; }
    public void cancel(Runnable task) {}
    public void resume(ClassicPerformer.Presentation current) { window = current; }
    public void idle() {}
    public void pause() {}
    public void release() {}
    public void lip(String name, long start, int duration) {
        check("lip".equals(name) && start == now() && duration == 100, "lip timing");
        lips++;
    }
    public void body(String name, int in, int out, long start, int duration) {
        check(start == now() && duration == 100 && lips == bodies.size() + 1, "body timing");
        bodies.add(name);
    }
    void frame() { input.frame(window.lease(), prefs, performer); }
    void expect(String name, boolean voiced) {
        int before = bodies.size();
        MediaPlayer.last = null;
        ui.fire();
        check(bodies.size() == before + 1 && name.equals(bodies.get(before)), name);
        check((MediaPlayer.last != null) == voiced, "speech policy: " + name);
    }
    void quiet() {
        int before = bodies.size();
        ui.fire();
        check(bodies.size() == before, "spurious motion");
    }
    void run() {
        performer.bind(session);
        session.resume();
        window.present(null, () -> live);
        app.denied = true;
        new ClassicConnectivityInput(app, ui).frame(window.lease(), prefs, performer);
        check(cm.starts == 0, "ordinary profile registered");
        app.denied = false;
        cm.fail = true;
        ClassicConnectivityInput failing = new ClassicConnectivityInput(app, ui);
        failing.frame(window.lease(), prefs, performer);
        failing.frame(window.lease(), prefs, performer);
        check(cm.starts == 1 && cm.stops == 1 && cm.callback == null, "partial registration");
        cm.fail = false;
        Network one = new Network(), two = new Network();
        NetworkCapabilities wifi = new NetworkCapabilities(2), cell = new NetworkCapabilities(1);
        cm.route = one;
        frame();
        frame();
        ConnectivityManager.NetworkCallback listener = cm.callback;
        listener.onAvailable(one);
        listener.onCapabilitiesChanged(one, wifi);
        check(ui.pending == null && cm.starts == 2, "announced initial wifi");
        listener.onLost(one);
        Runnable superseded = ui.pending;
        listener.onAvailable(two);
        listener.onCapabilitiesChanged(two, cell);
        Runnable settled = ui.pending;
        listener.onLost(one);
        listener.onCapabilitiesChanged(two, cell);
        superseded.run();
        check(bodies.isEmpty() && ui.pending == settled, "late loss or noisy transport");
        expect("network_yes", true);
        MediaPlayer first = MediaPlayer.last;
        values.put("key_servant_network_notice", false);
        voice.onSharedPreferenceChanged(prefs, "key_servant_network_notice");
        first.prepared.accept(first);
        check(first.released && first.starts == 0, "revoked while preparing");
        listener.onLost(two);
        expect("network_no", false);
        values.clear();
        listener.onAvailable(one);
        listener.onCapabilitiesChanged(one, wifi);
        expect("wifi_yes_noon", true);
        audio.mode = 2;
        listener.onLost(one);
        expect("wifi_no", false);
        audio.mode = 0;
        listener.onAvailable(two);
        listener.onCapabilitiesChanged(two, cell);
        expect("network_yes", true);
        time = LocalTime.of(16, 0);
        values.put("muted", true);
        listener.onAvailable(one);
        listener.onCapabilitiesChanged(one, wifi);
        expect("wifi_yes", false);
        values.clear();
        time = LocalTime.MIDNIGHT;
        listener.onLost(one);
        expect("sleep_idle", true);
        time = LocalTime.NOON;
        listener.onAvailable(one);
        listener.onCapabilitiesChanged(one, new NetworkCapabilities(18));
        quiet();
        listener.onCapabilitiesChanged(one, wifi);
        quiet();
        listener.onCapabilitiesChanged(one, new NetworkCapabilities(3));
        quiet();
        listener.onLost(one);
        quiet();
        values.put("key_servant_system_notice", false);
        listener.onAvailable(two);
        listener.onCapabilitiesChanged(two, cell);
        quiet();
        values.clear();
        listener.onLost(two);
        Runnable stale = ui.pending;
        window.lost();
        cm.route = null;
        window.present(null, () -> live);
        frame();
        check(cm.starts == 3 && cm.stops == 2 && ui.pending == null, "renewal");
        stale.run();
        listener.onAvailable(one);
        listener.onCapabilitiesChanged(one, wifi);
        check(ui.pending == null && bodies.size() == 7, "retired listener");
        cm.callback.onAvailable(one);
        cm.callback.onCapabilitiesChanged(one, wifi);
        expect("wifi_yes_noon", true);
        cm.callback.onLost(one);
        live = false;
        quiet();
        input.stop();
        input.stop();
        check(cm.stops == 3 && cm.callback == null, "release");
        session.release();
        System.out.println("PASS: " + checks + " controls; " + lips + " synchronized orders");
    }
    public static void main(String[] args) { new NetworkHost().run(); }
}"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("api", type=Path)
    parser.add_argument("classes", type=Path)
    args = parser.parse_args()
    here = Path(__file__).resolve()
    trial = here.parents[1] / "playback-trial"
    lifecycle = runpy.run_path(str(trial / "voice-construction-host.py"))
    source = here.parents[3] / "app/src/main/java/org/mimikko/launcher/companion"
    with tempfile.TemporaryDirectory(prefix="classic-network-host-") as out:
        root = Path(out)
        files = dict(runpy.run_path(str(trial / "voice-call-host.py"))["MEDIA"],
                     NetworkHost=HOST, HandlerThread=lifecycle["THREAD"], Looper=lifecycle["LOOPER"],
                     **PLATFORM)
        for name, data in files.items():
            (root / (name + ".java")).write_text(data, encoding="utf-8")
        cp = os.pathsep.join(map(str, (args.classes.resolve(), args.api.resolve())))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-cp", cp, "-d", out, str(source / "ClassicConnectivityInput.java"),
                        str(source / "ClassicVoice.java"),
                        *(str(file) for file in sorted(root.glob("*.java")))], check=True)
        subprocess.run(["java", "-cp", out + os.pathsep + cp,
                        "org.mimikko.launcher.companion.NetworkHost"], check=True)


if __name__ == "__main__":
    main()
