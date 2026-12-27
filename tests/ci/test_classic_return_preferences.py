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
    default java.util.Map<String, ?> getAll() { throw new AssertionError("unexpected profile read"); }
    boolean getBoolean(String key, boolean fallback);
    int getInt(String key, int fallback);
    default long getLong(String key, long fallback) { return fallback; }
    default String getString(String key, String fallback) { return fallback; }
    default Editor edit() { throw new AssertionError(); }
    interface Editor {
        Editor putLong(String key, long value);
        default Editor putString(String key, String value) { throw new AssertionError(key); }
        default Editor putBoolean(String key, boolean value) { throw new AssertionError(key); }
        default Editor putInt(String key, int value) { throw new AssertionError(key); }
        default Editor putStringSet(String key, java.util.Set<String> value) { throw new AssertionError(key); }
        default Editor putFloat(String key, float value) { throw new AssertionError(key); }
        default Editor remove(String key) { throw new AssertionError(key); }
        default boolean commit() { throw new AssertionError("unexpected profile commit"); }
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
public class Context {
    public static final int MODE_PRIVATE = 0;
    public final SharedPreferences profile, home;
    public Context(SharedPreferences profile) { this(profile, profile); }
    public Context(SharedPreferences home, SharedPreferences profile) {
        this.home = home;
        this.profile = profile;
    }
    public SharedPreferences getSharedPreferences(String name, int mode) {
        if (mode == MODE_PRIVATE && "first_run".equals(name)) return profile;
        if (mode == MODE_PRIVATE && "home_bird".equals(name)) return home;
        throw new AssertionError(name);
    }
}
""",
    "SystemClock.java": """
package android.os;
public final class SystemClock {
    public static long elapsed = 1000L;
    public static long elapsedRealtime() { return elapsed; }
}
""",
    "CompanionVoiceControls.java": """
package org.mimikko.launcher.companion;
import android.content.Context;
import android.content.SharedPreferences;
final class CompanionVoiceControls {
    static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("home_bird", Context.MODE_PRIVATE);
    }
    static boolean muted(SharedPreferences settings) { return settings.getBoolean("muted", false); }
}
""",
    "ClassicPerformer.java": """
package org.mimikko.launcher.companion;
final class ClassicPerformer {
    int requests;
    String last;
    java.time.LocalTime requestedAt;
    boolean requestReturn(String action, java.time.LocalTime returnedAt) {
        requests++;
        last = action;
        requestedAt = returnedAt;
        return true;
    }
}
""",
    "GuidePreparationVersion.java": """
package org.mimikko.launcher;
final class Preparation {
    static final int VERSION = 6;
}
""",
    "GuideReturnProfile.java": """
package org.mimikko.launcher;
import android.content.SharedPreferences;
public final class GuideReturnProfile {
    public static void complete(SharedPreferences prefs, String birthday) {
        new GuideProfile(prefs).save("Fixture", GuidePresenter.Career.STUDENT, birthday);
    }
}
""",
    "ReturnBranchProbe.java": """
package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.HashSet;
import java.util.TimeZone;
import org.mimikko.launcher.GuideReturnProfile;

public final class ReturnBranchProbe implements SharedPreferences, SharedPreferences.Editor {
    final Map<String, Object> values = new HashMap<>();
    public Map<String, ?> getAll() { return new HashMap<>(values); }
    public boolean commit() { apply(); return true; }
    final Set<String> reads = new HashSet<>();
    int writes;
    Runnable readMute = () -> {};
    public boolean getBoolean(String key, boolean fallback) {
        reads.add(key);
        if ("muted".equals(key)) readMute.run();
        return (Boolean) values.getOrDefault(key, fallback);
    }
    public int getInt(String key, int fallback) {
        reads.add(key);
        return (Integer) values.getOrDefault(key, fallback);
    }
    public long getLong(String key, long fallback) {
        reads.add(key);
        return (Long) values.getOrDefault(key, fallback);
    }
    public String getString(String key, String fallback) {
        reads.add(key);
        return (String) values.getOrDefault(key, fallback);
    }
    public Editor edit() { return this; }
    public Editor putLong(String key, long value) { values.put(key, value); return this; }
    public Editor putString(String key, String value) { values.put(key, value); return this; }
    public Editor putBoolean(String key, boolean value) { values.put(key, value); return this; }
    public void apply() { writes++; }

    static final String MASK = "key_servant_random_notice_flag";
    static final String ENABLED = "key_servant_random_notice";
    static final String BIRTHDAY = "key_birthday";
    static final String CAREER = "key_career";
    static final String RESUME = "key_resume_time";
    static final String PAUSE = "key_pause_time";

    static void check(boolean ok, String failure) {
        if (!ok) throw new AssertionError(failure);
    }

    static void accepts(ReturnBranchProbe prefs, ReturnBranchProbe profile, String action) {
        ClassicReturnInput input = new ClassicReturnInput();
        ClassicPerformer performer = new ClassicPerformer();
        Context context = new Context(prefs, profile);
        input.resume(context);
        check(prefs.writes == 0 && performer.requests == 0, "resume is not presented yet");
        input.frame(context, performer);
        check(prefs.writes == 1 && performer.requests == (action == null ? 0 : 1)
                && java.util.Objects.equals(performer.last, action), "wrong return cue: " + action);
        input.frame(context, performer);
        check(prefs.writes == 1 && performer.requests == (action == null ? 0 : 1),
                "duplicate first-frame handling");
    }

    public static void main(String[] args) {
        OffsetDateTime utc = OffsetDateTime.now(ZoneOffset.UTC);
        ZoneOffset local = ZoneOffset.ofHours(12 - utc.getHour());
        TimeZone.setDefault(TimeZone.getTimeZone(local));
        OffsetDateTime now = utc.withOffsetSameInstant(local);
        long noon = now.toInstant().toEpochMilli();
        String birthday = now.format(DateTimeFormatter.ofPattern("'2000年'MM月dd日", Locale.ROOT));
        // Run the same save path as completed M143. No initialized account or model fixture.
        ReturnBranchProbe profile = new ReturnBranchProbe();
        GuideReturnProfile.complete(profile, birthday);
        check(profile.reads.equals(java.util.Collections.singleton("key_inited")),
                "guide setup did not check the existing initialized receipt");
        profile.reads.clear(); // Measure the subsequent Home return, not Guide setup reads.

        ReturnBranchProbe firstAwake = new ReturnBranchProbe();
        firstAwake.values.put(RESUME, noon - 86_400_000L);
        firstAwake.values.put(MASK, "not an int");
        profile.values.put(CAREER, true);
        accepts(firstAwake, profile, "birthday");
        check(profile.reads.equals(java.util.Collections.singleton(BIRTHDAY)), "birthday read extra profile fields");
        check(!firstAwake.reads.contains(ENABLED) && !firstAwake.reads.contains(MASK),
                "birthday read the optional M126 branch");
        check("not an int".equals(firstAwake.values.get(MASK)) && profile.writes == 1,
                "return repaired preferences or changed profile");

        profile.reads.clear();
        profile.values.put(BIRTHDAY, 123);
        ReturnBranchProbe absence = new ReturnBranchProbe();
        absence.values.put(RESUME, noon - 1_000L);
        absence.values.put(PAUSE, noon - 7_200_000L);
        absence.values.put(MASK, "not an int");
        accepts(absence, profile, "resume_short");
        check(profile.reads.isEmpty() && !absence.reads.contains(MASK),
                "absence cue read profile or optional reminder categories");

        ReturnBranchProbe disabled = new ReturnBranchProbe();
        disabled.values.put(RESUME, noon - 1_000L);
        disabled.values.put(PAUSE, noon - 1_000L);
        disabled.values.put(ENABLED, false);
        disabled.values.put(MASK, "not an int");
        accepts(disabled, profile, null);
        check(profile.reads.isEmpty() && disabled.reads.contains(ENABLED) && !disabled.reads.contains(MASK),
                "disabled M126 still asked for its profile or categories");

        ReturnBranchProbe malformed = new ReturnBranchProbe();
        malformed.values.put(RESUME, noon - 1_000L);
        malformed.values.put(PAUSE, noon - 1_000L);
        malformed.values.put(MASK, "not an int");
        ClassicReturnInput input = new ClassicReturnInput();
        ClassicPerformer performer = new ClassicPerformer();
        Context context = new Context(malformed, profile);
        input.resume(context);
        input.frame(context, performer);
        check(malformed.reads.contains(MASK) && malformed.writes == 0 && performer.requests == 0,
                "invalid active optional settings did not fail closed");
        malformed.values.put(MASK, 59);
        input.frame(context, performer);
        check(malformed.writes == 0 && performer.requests == 0,
                "correcting optional data replayed an already consumed return");
    }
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
        ClassicReturnInput startsMuted = new ClassicReturnInput();
        startsMuted.resume(context);
        prefs.flags = 32; // A silent settings edit cannot request audio.
        startsMuted.frame(context, performer);
        check(prefs.writes == 0 && performer.requests == 0, "already-muted return requested a cue");

        prefs.muted = false;
        ClassicReturnInput losesVoice = new ClassicReturnInput();
        losesVoice.resume(context);
        prefs.muted = true;
        losesVoice.frame(context, performer);
        check(prefs.writes == 0 && performer.requests == 0, "late mute did not cancel the pending cue");
        prefs.muted = false;
        losesVoice.frame(context, performer);
        check(prefs.writes == 0 && performer.requests == 0, "unmute replayed the retired cue");

        ClassicReturnInput newForeground = new ClassicReturnInput();
        newForeground.resume(context);
        newForeground.frame(context, performer);
        check(prefs.writes == 1 && performer.requests == 1 && "morning_resume".equals(performer.last),
                "unmuted positive control did not reach the request boundary");
        newForeground.frame(context, performer);
        check(performer.requests == 1, "duplicate first-presented request");
    }
}
""",
    "TimedReturnProbe.java": """
package org.mimikko.launcher.companion;

import android.content.Context;
import android.os.SystemClock;
import java.time.ZonedDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

public final class TimedReturnProbe {
    static ZonedDateTime time;
    static ZonedDateTime wall() { return time; }
    static final ZonedDateTime DAY = ZonedDateTime.parse("2026-06-10T12:00:00+08:00");

    static long epoch(ZonedDateTime when) { return when.toInstant().toEpochMilli(); }

    static void check(List<String> failures, boolean ok, String message) {
        if (!ok) failures.add(message);
    }

    static void journey(List<String> failures, String name, ZonedDateTime resumeAt, ZonedDateTime prior,
            ZonedDateTime pauseAt, String expected, boolean duplicate, long frameDelay) {
        ReturnBranchProbe prefs = new ReturnBranchProbe(), profile = new ReturnBranchProbe();
        prefs.values.put(ReturnBranchProbe.RESUME, epoch(prior));
        prefs.values.put(ReturnBranchProbe.PAUSE, epoch(pauseAt));
        prefs.values.put(ReturnBranchProbe.ENABLED, false);
        ClassicReturnInput input = new ClassicReturnInput();
        Context context = new Context(prefs, profile);
        ClassicPerformer output = new ClassicPerformer();

        time = resumeAt;
        SystemClock.elapsed = 20_000;
        input.resume(context);
        check(failures, prefs.writes == 0 && output.requests == 0 && profile.reads.isEmpty()
                && !prefs.reads.contains(ReturnBranchProbe.RESUME) && !prefs.reads.contains(ReturnBranchProbe.PAUSE),
                name + ": read profile/history or produced a cue before a frame");
        time = resumeAt.plusSeconds(frameDelay);
        SystemClock.elapsed += 2_000;
        if (duplicate) input.resume(context);
        input.frame(context, output);
        check(failures, expected == null || resumeAt.toLocalTime().equals(output.requestedAt),
                name + ": performer did not receive the original local time");
        check(failures, Objects.equals(expected, output.last),
                name + ": expected " + expected + " but reached request boundary with " + output.last);
        check(failures, prefs.writes == 1 && Objects.equals(prefs.values.get(ReturnBranchProbe.RESUME), epoch(resumeAt)),
                name + ": marker did not record the actual resume");
        input.frame(context, output);
        check(failures, prefs.writes == 1 && output.requests == (expected == null ? 0 : 1),
                name + ": wrong number of qualified return requests");
    }

    static void retiredBeforeFrame(List<String> failures) {
        ReturnBranchProbe prefs = new ReturnBranchProbe(), profile = new ReturnBranchProbe();
        prefs.values.put(ReturnBranchProbe.RESUME, epoch(DAY.minusHours(4)));
        prefs.values.put(ReturnBranchProbe.PAUSE, epoch(DAY.minusHours(2)));
        prefs.values.put(ReturnBranchProbe.ENABLED, false);
        ClassicReturnInput input = new ClassicReturnInput();
        Context context = new Context(prefs, profile);
        ClassicPerformer output = new ClassicPerformer();
        time = DAY;
        SystemClock.elapsed = 20_000;
        input.resume(context); // An absence cue would have been eligible, but no frame was admitted.
        input.pause();
        input.frame(context, output);
        check(failures, prefs.writes == 0 && output.requests == 0, "retired pre-frame callback emitted a cue");
        time = DAY.plusDays(1);
        SystemClock.elapsed = 20_150;
        input.resume(context);
        input.frame(context, output);
        check(failures, prefs.writes == 1 && output.requests == 1 && "morning_resume".equals(output.last)
                && Objects.equals(prefs.values.get(ReturnBranchProbe.RESUME), epoch(time)),
                "next actual foreground visit borrowed the retired time");
    }

    // Lifecycle statements below are extracted from the current native Launcher patch.
    static final class NativeLauncher extends Context {
        // LAUNCHER_FIELD
        // LAUNCHER_ACCESSOR
        boolean grid, mounted, mDesktopGridActivityResumed;
        NativeLauncher(ReturnBranchProbe prefs, ReturnBranchProbe profile) { super(prefs, profile); }
        boolean waitForDesktopGrid() { return grid; }
        void onResume() {
            // LAUNCHER_RESUME
            mounted = true;
        }
        void onPause() {
            // LAUNCHER_PAUSE
            mounted = false;
        }
        void mountReplacement(ClassicPerformer output) {
            if (!mounted) throw new AssertionError("binder is not authorized to render yet");
            classicHomeReturnInput().frame(this, output);
        }
    }

    static void deferredBindAndRemount(List<String> failures) {
        ReturnBranchProbe prefs = new ReturnBranchProbe(), profile = new ReturnBranchProbe();
        prefs.values.put(ReturnBranchProbe.RESUME, epoch(DAY.minusDays(1)));
        prefs.values.put(ReturnBranchProbe.PAUSE, epoch(DAY.minusHours(3)));
        prefs.values.put(ReturnBranchProbe.ENABLED, false);
        NativeLauncher launcher = new NativeLauncher(prefs, profile);
        ClassicPerformer first = new ClassicPerformer(), replacement = new ClassicPerformer();

        time = DAY.withHour(6).minusSeconds(1);
        SystemClock.elapsed = 20_000;
        launcher.grid = true;
        launcher.onResume();
        check(failures, !launcher.mounted && prefs.writes == 0 && profile.reads.isEmpty()
                && !prefs.reads.contains(ReturnBranchProbe.RESUME) && !prefs.reads.contains(ReturnBranchProbe.PAUSE),
                "grid-deferred activity read early data or mounted a role");
        time = time.plusSeconds(2);
        SystemClock.elapsed += 2_000;
        launcher.grid = false;
        launcher.onResume(); // A duplicate delivery still represents the same Activity visit.
        launcher.mountReplacement(first); // The first underlay arrives asynchronously after dawn.
        launcher.mountReplacement(replacement);
        check(failures, first.requests == 0 && replacement.requests == 0 && prefs.writes == 1
                && Objects.equals(prefs.values.get(ReturnBranchProbe.RESUME), epoch(time.minusSeconds(2))),
                "late bind chose a dawn cue or replacement took the same visit");
        time = DAY.minusHours(2);
        launcher.onPause();
        check(failures, prefs.writes == 2
                && Objects.equals(prefs.values.get(ReturnBranchProbe.PAUSE), epoch(time)),
                "activity pause did not record the actual previously presented visit");

        time = DAY;
        SystemClock.elapsed += 10_000;
        prefs.values.put(ReturnBranchProbe.RESUME, epoch(DAY.minusHours(4)));
        launcher.onResume();
        launcher.mountReplacement(first);
        time = DAY.plusSeconds(2);
        launcher.mountReplacement(replacement);
        check(failures, first.requests == 1 && "resume_short".equals(first.last)
                && DAY.toLocalTime().equals(first.requestedAt) && replacement.requests == 0 && prefs.writes == 3,
                "warm remount replayed return or initial owner lost its visit");
    }

    static void pauseWithoutARoleFrame(List<String> failures, long secondsAway, String expected, boolean replace) {
        ReturnBranchProbe prefs = new ReturnBranchProbe(), profile = new ReturnBranchProbe();
        ZonedDateTime returned = DAY.plusHours(2);
        long coldRecord = epoch(returned.minusHours(8));
        prefs.values.put(ReturnBranchProbe.RESUME, epoch(DAY.minusHours(5)));
        prefs.values.put(ReturnBranchProbe.PAUSE, coldRecord);
        prefs.values.put(ReturnBranchProbe.ENABLED, false);
        NativeLauncher launcher = new NativeLauncher(prefs, profile);
        ClassicPerformer voice = new ClassicPerformer(), nextSurface = new ClassicPerformer();

        time = returned.minusSeconds(secondsAway + 30);
        SystemClock.elapsed = 20_000;
        launcher.onResume(); // Ordinary workspace/Services only, no qualified role frame.
        time = returned.minusSeconds(secondsAway);
        SystemClock.elapsed += 30_000;
        launcher.onPause(); // The same user visits another application.
        time = returned.minusSeconds(1);
        launcher.onPause(); // A duplicate native retirement must not replace the real pause.
        check(failures, prefs.writes == 0 && prefs.reads.equals(java.util.Collections.singleton("muted"))
                && Objects.equals(prefs.values.get(ReturnBranchProbe.PAUSE), coldRecord),
                "unpresented ordinary Home began reading history or persisting pauses");
        if (replace) launcher = new NativeLauncher(prefs, profile);
        time = returned;
        SystemClock.elapsed += secondsAway * 1000;
        launcher.onResume();
        launcher.mountReplacement(voice); // The first eligible role frame of this new visit.
        launcher.mountReplacement(nextSurface);
        System.out.println("HOME_PAUSE_CUE elapsed=" + secondsAway + "s replacement=" + replace
                + " cue=" + voice.last);
        check(failures, Objects.equals(expected, voice.last) && voice.requests == (expected == null ? 0 : 1)
                && nextSurface.requests == 0 && prefs.writes == 1 && profile.reads.isEmpty()
                && Objects.equals(prefs.values.get(ReturnBranchProbe.RESUME), epoch(returned))
                && Objects.equals(prefs.values.get(ReturnBranchProbe.PAUSE), coldRecord),
                "expected " + expected + " after exact " + secondsAway + "s pause (replacement="
                        + replace + ") but selected " + voice.last);
    }

    static void coldMuteReadCrossingDawn(List<String> failures, boolean observedMute) {
        ReturnBranchProbe prefs = new ReturnBranchProbe(), profile = new ReturnBranchProbe();
        prefs.values.put(ReturnBranchProbe.RESUME, epoch(DAY.minusDays(1)));
        prefs.values.put(ReturnBranchProbe.PAUSE, epoch(DAY.minusHours(3)));
        prefs.values.put("muted", observedMute);
        NativeLauncher launcher = new NativeLauncher(prefs, profile);
        ClassicPerformer output = new ClassicPerformer();

        ZonedDateTime beforeLoad = DAY.withHour(6).minusSeconds(1);
        time = beforeLoad;
        SystemClock.elapsed = 20_000;
        prefs.readMute = () -> {
            time = beforeLoad.plusSeconds(2);
            SystemClock.elapsed = 22_000;
        };
        launcher.onResume();
        check(failures, time.equals(beforeLoad.plusSeconds(2)) && prefs.reads.equals(
                java.util.Collections.singleton("muted")) && prefs.writes == 0 && profile.reads.isEmpty(),
                "cold mute read did not block, or resume read more than master mute");
        prefs.readMute = () -> {};
        prefs.values.put("muted", false); // An observed true gate must survive an unmute before draw.
        launcher.mountReplacement(output);
        if (observedMute) {
            check(failures, output.requests == 0 && prefs.writes == 0,
                    "observed cold mute request was rearmed by an unmute");
        } else {
            check(failures, output.requests == 0 && prefs.writes == 1
                    && Objects.equals(prefs.values.get(ReturnBranchProbe.RESUME), epoch(beforeLoad)),
                    "cold mute read moved the sleeping 05:59:59 resume to 06:00:01 and chose " + output.last);
        }
    }

    public static void main(String[] args) {
        List<String> failures = new ArrayList<>();
        if (args.length != 0) {
            pauseWithoutARoleFrame(failures, 60, null, false);
            pauseWithoutARoleFrame(failures, 2 * 60 * 60, "resume_short", false);
            pauseWithoutARoleFrame(failures, 5 * 60 * 60 + 1, "resume_long", false);
            pauseWithoutARoleFrame(failures, 60, "resume_long", true);
            if (!failures.isEmpty()) throw new AssertionError(String.join("\\n", failures));
            return;
        }
        journey(failures, "one-hour boundary", DAY.minusSeconds(1), DAY.minusHours(2),
                DAY.minusHours(1), null, false, 2);
        journey(failures, "three-hour boundary and duplicate resume", DAY.minusSeconds(1), DAY.minusHours(4),
                DAY.minusHours(3), "resume_short", true, 2);
        journey(failures, "sleeping resume before first frame at dawn",
                DAY.withHour(6).minusSeconds(1), DAY.minusDays(1), DAY.minusHours(2), null, false, 2);
        journey(failures, "wall clock rolled back after resume", DAY, DAY.minusHours(3),
                DAY.minusHours(2), "resume_short", false, -7_200);
        retiredBeforeFrame(failures);
        deferredBindAndRemount(failures);
        coldMuteReadCrossingDawn(failures, false);
        coldMuteReadCrossingDawn(failures, true);
        if (!failures.isEmpty()) throw new AssertionError(String.join("\\n", failures));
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


    def test_completed_guide_profile_reaches_only_the_original_return_branch(self):
        self.check_return_frame("ReturnBranchProbe")

    def test_global_mute_still_retires_the_local_return_cue(self):
        self.check_return_frame("MutedReturnProbe")

    def test_delayed_owned_frame_keeps_the_actual_home_resume_time(self):
        self.check_return_frame("TimedReturnProbe", controlled_time=True)

    def test_same_launcher_remembers_a_real_pause_without_a_role_frame(self):
        self.check_return_frame("TimedReturnProbe", "warm-pause", controlled_time=True)

    def test_original_resume_uses_its_activity_pause_clock(self):
        donor = (ROOT / "reference/source/com/mimikko/servant/utils/ResumeUtils.java").read_text()
        on_pause = donor.split("public void pause() {", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.dkc.GK().accept(Long.valueOf(Calendar.getInstance", on_pause)
        self.assertIn("this.ckU = SystemClock.elapsedRealtime();", on_pause)
        on_resume = donor.split("public void resume() {", 1)[1].split("\n    }", 1)[0]
        self.assertIn("a(this.dkc.get(), Long.valueOf(calendar.getTimeInMillis()), 1)", on_resume)

    def check_return_frame(self, class_name, *arguments, controlled_time=False):
        with tempfile.TemporaryDirectory() as temp:
            work = Path(temp)
            cases = []
            for name, source in {**RETURN_CASE, "SharedPreferences.java": PREFS}.items():
                if name == "TimedReturnProbe.java":
                    patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
                    launcher = patch.split("diff --git a/src/com/android/launcher3/Launcher.java ", 1)[1].split("\ndiff --git ", 1)[0]
                    lines = [line[1:] for line in launcher.splitlines() if line.startswith("+") and not line.startswith("+++")]
                    field = next(line for line in lines if "final ClassicReturnInput mClassicHomeReturn =" in line)
                    accessor = next(line for line in lines if "public ClassicReturnInput classicHomeReturnInput()" in line)
                    start = lines.index("        mClassicHomeReturn.resume(this);")
                    self.assertEqual(lines[start + 2], "        if (waitForDesktopGrid()) return;")
                    stop = lines.index("        mClassicHomeReturn.pause();")
                    self.assertEqual(lines[stop + 1], "        mHomeResumed = false;")
                    self.assertEqual(lines.count("        mClassicHomeReturn.pause();"), 2)
                    source = (source.replace("// LAUNCHER_FIELD", field).replace("// LAUNCHER_ACCESSOR", accessor)
                              .replace("// LAUNCHER_RESUME", "\n".join(lines[start:start + 3]))
                              .replace("// LAUNCHER_PAUSE", lines[stop]))
                    home = (SOURCE.parent / "HomeCompanion.java").read_text(encoding="utf-8")
                    self.assertIn("returnInput = launcher.classicHomeReturnInput();", home)
                    self.assertNotIn("returnInput.setResumed(", home)
                path = work / name
                path.write_text(source, encoding="utf-8")
                cases.append(path)
            production = [SOURCE.parent / (name + ".java") for name in (
                "ClassicReturnInput", "ClassicReturn", "ClassicActionTiming", "CompanionRandomNotices")]
            if controlled_time:
                # Control only wall-clock reads, not scheduling/admission decisions.
                return_input = production[0].read_text(encoding="utf-8")
                return_input = return_input.replace("ZonedDateTime.now()", "TimedReturnProbe.wall()")
                return_input = return_input.replace("ZonedDateTime::now", "TimedReturnProbe::wall")
                return_input = return_input.replace("System.currentTimeMillis()",
                                                    "TimedReturnProbe.epoch(TimedReturnProbe.wall())")
                path = work / "ClassicReturnInput.java"
                path.write_text(return_input, encoding="utf-8")
                production[0] = path
            production += [SOURCE.parent.parent / filename for filename in ("GuideProfile.java", "GuidePresenter.java")]
            compiled = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                 "-target", "8", "-Xlint:-options", "-d", temp, *production, *cases],
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", temp, f"org.mimikko.launcher.companion.{class_name}", *arguments],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
