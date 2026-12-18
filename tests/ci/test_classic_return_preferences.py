"""Run the production random notice preference reader without an Android View or resource table."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion/CompanionRandomNotices.java"

PREFS = """
package android.content;
public interface SharedPreferences {
    boolean getBoolean(String key, boolean fallback);
    int getInt(String key, int fallback);
    default long getLong(String key, long fallback) { return fallback; }
    default String getString(String key, String fallback) { return fallback; }
    default Editor edit() { throw new AssertionError(); }
    interface Editor {
        Editor putLong(String key, long value);
        void apply();
    }
}
"""

PROBE = """
package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
public final class NoticeFlagsProbe implements SharedPreferences {
    Boolean enabled;
    Integer flags;
    boolean corrupt;
    int reads;
    public boolean getBoolean(String key, boolean fallback) {
        if (!"key_servant_random_notice".equals(key) || !fallback) throw new AssertionError(key);
        reads++;
        if (corrupt) throw new ClassCastException();
        return enabled == null ? fallback : enabled;
    }
    public int getInt(String key, int fallback) {
        if (!"key_servant_random_notice_flag".equals(key) || fallback != 59) throw new AssertionError(key);
        reads++;
        return flags == null ? fallback : flags;
    }
    public static void main(String[] args) {
        NoticeFlagsProbe prefs = new NoticeFlagsProbe();
        if (CompanionRandomNotices.effectiveFlags(prefs) != 59 || prefs.reads != 2)
            throw new AssertionError("legacy default");
        prefs.enabled = false;
        prefs.flags = 132; // Unknown bits are not changed by the editor-free path.
        if (CompanionRandomNotices.effectiveFlags(prefs) != 0 || prefs.reads != 3)
            throw new AssertionError("disabled preferences opened bit mask");
        prefs.enabled = true;
        if (CompanionRandomNotices.effectiveFlags(prefs) != 132 || prefs.reads != 5)
            throw new AssertionError("enabled lost exact stored flags");
        prefs.corrupt = true;
        try {
            CompanionRandomNotices.effectiveFlags(prefs);
            throw new AssertionError("malformed preferences escaped ClassicReturnInput's error gate");
        } catch (ClassCastException expected) {
            if (prefs.reads != 6) throw new AssertionError("malformed fallback read again");
        }
    }
}
"""


RETURN_CASE = {
    "Context.java": """
package android.content;
public final class Context {
    public static final int MODE_PRIVATE = 0;
    public final SharedPreferences profile;
    public Context(SharedPreferences profile) { this.profile = profile; }
    public SharedPreferences getSharedPreferences(String name, int mode) {
        if (!"first_run".equals(name) || mode != MODE_PRIVATE) throw new AssertionError(name);
        return profile;
    }
}
""",
    "SystemClock.java": """
package android.os;
public final class SystemClock {
    public static long elapsedRealtime() { return 1000L; }
}
""",
    "CompanionVoiceControls.java": """
package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
final class CompanionVoiceControls {
    static boolean muted(SharedPreferences settings) { return settings.getBoolean("muted", false); }
}
""",
    "ClassicPerformer.java": """
package org.mimikko.launcher.companion;
final class ClassicPerformer {
    int requests;
    String last;
    void request(String action) { requests++; last = action; }
}
""",
    "MutedReturnProbe.java": """
package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.TimeZone;

public final class MutedReturnProbe implements SharedPreferences, SharedPreferences.Editor {
    boolean muted;
    int flags = 59;
    int writes;
    public boolean getBoolean(String key, boolean fallback) {
        return "muted".equals(key) ? muted : fallback;
    }
    public int getInt(String key, int fallback) { return flags; }
    public long getLong(String key, long fallback) {
        return "key_resume_time".equals(key) ? Instant.now().minusSeconds(172800).toEpochMilli() : fallback;
    }
    public Editor edit() { return this; }
    public Editor putLong(String key, long value) { return this; }
    public void apply() { writes++; }
    static void check(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
    }
    public static void main(String[] args) {
        int hour = Instant.now().atOffset(ZoneOffset.UTC).getHour();
        TimeZone.setDefault(TimeZone.getTimeZone(ZoneOffset.ofHours(12 - hour)));
        MutedReturnProbe prefs = new MutedReturnProbe();
        ClassicPerformer performer = new ClassicPerformer();
        Context context = new Context(prefs);

        prefs.muted = true;
        ClassicReturnInput startsMuted = new ClassicReturnInput(prefs);
        startsMuted.setResumed(true);
        prefs.flags = 32; // A silent settings edit cannot request audio.
        startsMuted.frame(context, performer);
        check(prefs.writes == 0 && performer.requests == 0, "already-muted return requested a cue");

        prefs.muted = false;
        ClassicReturnInput losesVoice = new ClassicReturnInput(prefs);
        losesVoice.setResumed(true);
        prefs.muted = true;
        losesVoice.frame(context, performer);
        check(prefs.writes == 0 && performer.requests == 0, "late mute did not cancel the pending cue");
        prefs.muted = false;
        losesVoice.frame(context, performer);
        check(prefs.writes == 0 && performer.requests == 0, "unmute replayed the retired cue");

        ClassicReturnInput newForeground = new ClassicReturnInput(prefs);
        newForeground.setResumed(true);
        newForeground.frame(context, performer);
        check(prefs.writes == 1 && performer.requests == 1 && "morning_resume".equals(performer.last),
                "unmuted positive control did not reach the request boundary");
        newForeground.frame(context, performer);
        check(performer.requests == 1, "duplicate first-presented request");
    }
}
""",
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicReturnPreferencesTest(unittest.TestCase):
    def test_existing_defaults_gate_mask_and_leave_bad_data_to_owner(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            prefs, probe = path / "SharedPreferences.java", path / "NoticeFlagsProbe.java"
            prefs.write_text(PREFS, encoding="utf-8")
            probe.write_text(PROBE, encoding="utf-8")
            compiled = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                 "-target", "8", "-Xlint:-options", "-d", temp, SOURCE, prefs, probe],
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            run = subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.companion.NoticeFlagsProbe"],
                                 capture_output=True, text=True)
            self.assertEqual(run.returncode, 0, run.stderr)


    def test_global_mute_still_retires_the_local_return_cue(self):
        with tempfile.TemporaryDirectory() as temp:
            work = Path(temp)
            cases = []
            for name, source in {**RETURN_CASE, "SharedPreferences.java": PREFS}.items():
                path = work / name
                path.write_text(source, encoding="utf-8")
                cases.append(path)
            production = [SOURCE.parent / (name + ".java") for name in (
                "ClassicReturnInput", "ClassicReturn", "ClassicActionTiming", "CompanionRandomNotices")]
            compiled = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                 "-target", "8", "-Xlint:-options", "-d", temp, *production, *cases],
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.companion.MutedReturnProbe"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
