#!/bin/sh
# Host-only contract probe. It exercises the production M123 binder, not Android's UI.
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$here/../.." && pwd)
out=$(mktemp -d)
trap 'rm -rf -- "$out"' EXIT HUP INT TERM
cat > "$out/SharedPreferences.java" <<'JAVA'
package android.content;
public interface SharedPreferences {
    boolean getBoolean(String key, boolean fallback);
    Editor edit();
    void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener);
    void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener);
    interface Editor { Editor putBoolean(String key, boolean value); void apply(); }
    interface OnSharedPreferenceChangeListener {
        void onSharedPreferenceChanged(SharedPreferences settings, String key);
    }
}
JAVA
cat > "$out/CheckBox.java" <<'JAVA'
package android.widget;
import java.util.function.Consumer;
public final class CheckBox {
    private boolean checked;
    private Consumer<CheckBox> listener;
    public boolean isChecked() { return checked; }
    public void setChecked(boolean value) { checked = value; }
    public void setOnClickListener(Consumer<CheckBox> handler) { listener = handler; }
    public void click() { checked = !checked; listener.accept(this); }
}
JAVA
cat > "$out/Probe.java" <<'JAVA'
package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
import android.widget.CheckBox;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

public final class Probe {
    private static final class Store implements SharedPreferences {
        final Map<String, Boolean> data = new HashMap<>();
        final List<OnSharedPreferenceChangeListener> listeners = new ArrayList<>();
        private final Path record;
        int writes;

        Store() { record = null; }
        Store(Path record) throws IOException {
            this.record = record;
            if (!Files.exists(record)) return;
            Properties saved = new Properties();
            try (InputStream input = Files.newInputStream(record)) { saved.load(input); }
            for (String key : saved.stringPropertyNames()) data.put(key, Boolean.parseBoolean(saved.getProperty(key)));
        }

        private void persist() {
            if (record == null) return;
            Properties saved = new Properties();
            data.forEach((key, value) -> saved.setProperty(key, Boolean.toString(value)));
            try (OutputStream output = Files.newOutputStream(record)) {
                saved.store(output, "host-only SharedPreferences fixture");
            } catch (IOException error) {
                throw new AssertionError(error);
            }
        }

        @Override public boolean getBoolean(String key, boolean fallback) {
            return data.getOrDefault(key, fallback);
        }
        @Override public Editor edit() {
            return new Editor() {
                private String key;
                private boolean value;
                @Override public Editor putBoolean(String name, boolean v) {
                    key = name; value = v; return this;
                }
                @Override public void apply() {
                    data.put(key, value);
                    writes++;
                    persist();
                    send(key);
                }
            };
        }
        void send(String key) {
            for (OnSharedPreferenceChangeListener listener : new ArrayList<>(listeners)) {
                listener.onSharedPreferenceChanged(this, key);
            }
        }
        @Override public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
            listeners.add(l);
        }
        @Override public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
            listeners.remove(l);
        }
    }

    private static void check(boolean condition, String explanation) {
        if (!condition) throw new AssertionError(explanation);
    }

    public static void main(String[] arguments) throws IOException {
        if (arguments.length != 0) {
            coldJourney(arguments[0], Paths.get(arguments[1]));
            return;
        }
        Store store = new Store();
        CheckBox homeShow = new CheckBox(), homeTouch = new CheckBox();
        CheckBox dialogShow = new CheckBox(), dialogTouch = new CheckBox();
        List<String> changes = new ArrayList<>();
        boolean[] dialogCurrent = {true};
        CompanionDisplayControls home = new CompanionDisplayControls(store, homeShow, homeTouch,
                () -> true, (show, touch, display, input) ->
                        changes.add(show + ":" + touch + ":" + display + ":" + input));
        CompanionDisplayControls dialog = new CompanionDisplayControls(store, dialogShow, dialogTouch,
                () -> dialogCurrent[0]);
        home.attach();
        home.attach();
        dialog.attach();
        check(homeShow.isChecked() && homeTouch.isChecked() && dialogShow.isChecked()
                && dialogTouch.isChecked() && store.writes == 0 && store.listeners.size() == 2,
                "Both supported settings default on, with no redundant attachment or persistence");
        store.edit().putBoolean("muted", true).apply();
        dialogShow.click();
        dialogTouch.click();
        store.send("key_servant_touchable"); // Duplicate platform notification.
        check(!homeShow.isChecked() && !homeTouch.isChecked() && changes.equals(Arrays.asList(
                "false:true:true:false", "false:false:false:true")),
                "Current M123 dialog updates both Home gates exactly once and still works while muted");
        dialogCurrent[0] = false;
        int writes = store.writes;
        dialogShow.click();
        check(store.writes == writes && !CompanionDisplayControls.showsCharacter(store),
                "Retired dialog cannot write before its detach callback");
        dialog.detach();
        home.detach();
        store.edit().putBoolean("key_servant_enable", true).apply();
        check(!homeShow.isChecked() && changes.size() == 2 && store.listeners.isEmpty(),
                "Detached Home neither redraws from nor acts on the preference callback");
        home.attach();
        check(homeShow.isChecked() && !homeTouch.isChecked() && changes.size() == 3
                        && "true:false:true:false".equals(changes.get(2)),
                "Reopening reapplies the committed display choice, without clearing touch choice");
        homeTouch.click();
        check(CompanionDisplayControls.allowsTouch(store) && changes.size() == 4
                        && "true:true:false:true".equals(changes.get(3)),
                "Re-enabled touch remains independent of mute and updates the one Home owner");
        System.out.println("M123 display/input: 6 focused host control groups passed");
    }

    private static void coldJourney(String phase, Path record) throws IOException {
        Store store = new Store(record);
        CheckBox homeShow = new CheckBox(), homeTouch = new CheckBox();
        List<String> changes = new ArrayList<>();
        CompanionDisplayControls home = new CompanionDisplayControls(store, homeShow, homeTouch,
                () -> true, (show, touch, display, input) -> changes.add(show + ":" + touch));
        home.attach();
        if ("toggle-leave".equals(phase)) {
            check(homeShow.isChecked() && homeTouch.isChecked(), "Expected a fresh profile");
            store.edit().putBoolean("muted", true).apply();
            CheckBox dialogShow = new CheckBox(), dialogTouch = new CheckBox();
            boolean[] current = {true};
            CompanionDisplayControls dialog = new CompanionDisplayControls(store, dialogShow,
                    dialogTouch, () -> current[0]);
            dialog.attach();
            dialogShow.click();
            dialogTouch.click();
            current[0] = false; // Owner closed before the queued dismiss cleanup arrives.
            dialog.detach();
            dialogShow.click();
            check(changes.equals(Arrays.asList("false:true", "false:false"))
                            && !homeShow.isChecked() && !homeTouch.isChecked(),
                    "Back returns to the in-place Home settings owner with both choices applied");
            check(store.writes == 3 && store.listeners.size() == 1,
                    "Leaving settings writes nothing and removes only its own listener");
        } else if ("cold-reopen".equals(phase)) {
            check(!homeShow.isChecked() && !homeTouch.isChecked()
                            && store.getBoolean("muted", false) && store.writes == 0
                            && changes.isEmpty(),
                    "New process restores both choices before any click without changing mute");
            homeTouch.click();
            check(!homeShow.isChecked() && homeTouch.isChecked()
                            && store.getBoolean("muted", false) && store.writes == 1,
                    "Re-enable Touch alone while Show is off; do not change mute or restart Home");
        } else if ("cold-readback".equals(phase)) {
            check(!homeShow.isChecked() && homeTouch.isChecked() && store.getBoolean("muted", false)
                            && store.writes == 0 && changes.isEmpty(),
                    "Separate cold process reads the independently persisted Touch value");
        } else {
            throw new AssertionError("Unknown fixture phase");
        }
        home.detach();
        check(store.listeners.isEmpty(), "No callback ownership survives the process path");
        System.out.println("M123 persisted-host " + phase + " passed");
    }
}
JAVA
java -m jdk.compiler/com.sun.tools.javac.Main -source 8 -target 8 -Xlint:-options -d "$out" \
    "$out/SharedPreferences.java" "$out/CheckBox.java" "$out/Probe.java" \
    "$root/app/src/main/java/org/mimikko/launcher/companion/CompanionDisplayControls.java"
java -cp "$out" org.mimikko.launcher.companion.Probe
for phase in toggle-leave cold-reopen cold-readback; do
    java -cp "$out" org.mimikko.launcher.companion.Probe "$phase" "$out/display.properties"
done
