"""Exercise the actual role cue selector and exact immutable clip against platform peers."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
CORE = ROOT / "app/src/main/java/org/mimikko/launcher/companion"

DOUBLES = {
    "android/content/Context.java": """package android.content;
        public class Context {
            public final android.media.AudioManager audio = new android.media.AudioManager();
            public <T> T getSystemService(Class<T> type) { return type.cast(audio); }
        }""",
    "android/media/AudioManager.java": """package android.media;
        public class AudioManager {
            public static final int MODE_NORMAL = 0;
            public Runnable queried = () -> {};
            public int mode;
            public int getMode() { queried.run(); return mode; }
        }""",
    "android/media/MediaDataSource.java": """package android.media;
        public abstract class MediaDataSource {
            public abstract int readAt(long p, byte[] b, int off, int n);
            public abstract long getSize();
            public abstract void close();
        }""",
    "android/media/MediaPlayer.java": """package android.media;
        public class MediaPlayer {
            public MediaDataSource input;
            public void setDataSource(MediaDataSource in) { input = in; }
        }""",
    "org/mimikko/launcher/companion/AlarmVoiceHost.java": """
        package org.mimikko.launcher.companion;
        import android.content.Context;
        import android.media.MediaPlayer;
        import java.time.LocalTime;
        import java.util.Arrays;
        import java.util.ArrayList;
        import java.util.List;
        import java.util.Random;

        final class ClassicReadiness {
            interface Prepared { }
            static final class Snapshot {
                ClassicWardrobe.Binding binding;
                ClassicWardrobe.Binding wardrobe() { return binding; }
            }
            static Snapshot active = new Snapshot();
            static Snapshot current() { return active; }
        }
        final class ClassicWardrobe {
            static final class Binding {
                ClassicReadiness.Prepared prepared;
                boolean l3;
                boolean l3Activities() { return l3; }
                ClassicReadiness.Prepared runtimeForAlarmCue() { return prepared; }
            }
        }
        final class CompanionVoiceControls {
            static boolean muted;
            static Object preferences(Context c) { return c; }
            static boolean muted(Object p) { return muted; }
        }
        final class ClassicPlaybackProof {
            ClassicSession.Order idle, tap; String tapName;
            static boolean sameOrder(ClassicSession.Order a, ClassicSession.Order b) { return a == b; }
        }
        final class ClassicPack {
            final ClassicActions actions;
            int reads, picks;
            String last;
            ClassicPack(ClassicActions candidate) { actions = candidate; }
            int size(String key) { last = key; return 3; }
            int readAt(String key, long position, byte[] target, int offset, int size) {
                if (!key.equals(last) || position != 1 || size != 1) throw new AssertionError("wrong track range");
                reads++; target[offset] = 42;
                return 1;
            }
        }
        public final class AlarmVoiceHost {
            private static final ClassicAlarmVoice.Cue BREAKFAST = ClassicAlarmVoice.Cue.BREAKFAST;
            private static final LocalTime MORNING = LocalTime.of(8, 30);
            private static int controls;
            private static void require(boolean condition, String message) {
                controls++;
                if (!condition) throw new AssertionError(message);
            }
            private static ClassicActions.Row row(String category, String language, String voice) {
                return new ClassicActions.Row(category, "role", language, 1, "",
                    new ClassicSession.Order(5, 400, voice, null, null, 0, 0));
            }
            private static ClassicPack install(boolean l3, boolean timedVoiced, boolean selectedProfile) {
                List<ClassicActions.Row> rows = Arrays.asList(
                        row("breakfast", "zh", "sealed-base"),
                        row("breakfast_morning", "zh", timedVoiced ? "sealed-timed" : null));
                return install(l3, selectedProfile, rows, ClassicActionTiming.l3NamedActionBands());
            }
            private static ClassicPack install(boolean l3, boolean selectedProfile,
                    List<ClassicActions.Row> rows, List<ClassicActionTiming.Band> schedule) {
                ClassicPack[] holder = new ClassicPack[1];
                ClassicActions actions = new ClassicActions(rows, "role",
                        selectedProfile ? "zh" : "wrong", 1, "", new Random(1) {
                            @Override public int nextInt(int bound) {
                                holder[0].picks++;
                                return super.nextInt(bound);
                            }
                        });
                ClassicPack pack = holder[0] = new ClassicPack(actions);
                ClassicAlarmVoice.Source selected = new ClassicAlarmVoice.Source(pack, schedule);
                ClassicWardrobe.Binding binding = new ClassicWardrobe.Binding();
                binding.l3 = l3;
                binding.prepared = (ClassicAlarmVoice.Prepared) () -> selected;
                ClassicReadiness.active = new ClassicReadiness.Snapshot();
                ClassicReadiness.active.binding = binding;
                return pack;
            }
            public static void main(String[] ignored) {
                String[] keys = {"morning", "night", "breakfast", "lunch", "dinner", "school_go",
                        "work_go", "work", "homework", "invite", "schedule", "birthday_friend"};
                for (ClassicAlarmVoice.Cue cue : ClassicAlarmVoice.Cue.values()) {
                    require(ClassicAlarmVoice.Cue.roster(cue.name()) == cue
                            && cue.action.equals(keys[cue.ordinal()]), "source name " + cue);
                }
                List<ClassicActions.Row> all = new ArrayList<>();
                for (ClassicAlarmVoice.Cue cue : ClassicAlarmVoice.Cue.values()) {
                    all.add(row(cue.action, "zh", "sealed-default"));
                }
                ClassicPack defaults=install(true,true,all,ClassicActionTiming.l3NamedActionBands());
                List<java.util.function.BooleanSupplier> defaultProofs = new ArrayList<>();
                for (ClassicAlarmVoice.Cue cue : ClassicAlarmVoice.Cue.values()) {
                    java.util.function.BooleanSupplier proof=ClassicAlarmVoice.defaultEligibility(cue);
                    require(proof!=null&&proof.getAsBoolean(),"fresh draft lacked exact eligible template "+cue);
                    defaultProofs.add(proof);
                }
                require(defaults.picks==0 && defaults.reads==0,"draft default selected/read a recording");
                ClassicPack replacement=install(true,true,all,ClassicActionTiming.l3NamedActionBands());
                for (java.util.function.BooleanSupplier proof : defaultProofs) {
                    require(!proof.getAsBoolean(),"replacement profile inherited old draft proof despite same cue");
                }
                require(replacement.picks==0 && replacement.reads==0,"proof retirement selected/read media");
                install(false,true,true);
                require(ClassicAlarmVoice.defaultEligibility(BREAKFAST)==null,"non-L3 default qualified");
                install(true,true,false);
                require(ClassicAlarmVoice.defaultEligibility(BREAKFAST)==null,"foreign profile default qualified");
                install(true,true,true);
                require(ClassicAlarmVoice.defaultEligibility(null)==null
                        && ClassicAlarmVoice.defaultEligibility(ClassicAlarmVoice.Cue.LUNCH)==null,
                        "untyped or missing cue default qualified");
                ClassicReadiness.active = new ClassicReadiness.Snapshot();
                require(ClassicAlarmVoice.defaultEligibility(BREAKFAST)==null,"stock role default qualified");
                require(ClassicAlarmVoice.Cue.roster("generic-alarm") == null
                        && ClassicAlarmVoice.Cue.roster(null) == null, "untagged alarm guessed a category");
                Context app = new Context();
                require(!ClassicAlarmVoice.available(BREAKFAST)
                        && ClassicAlarmVoice.select(app, BREAKFAST, MORNING) == null, "stock authorized a clip");
                install(false, true, true);
                require(!ClassicAlarmVoice.available(BREAKFAST), "non-L3 source advertised a role cue");
                install(true, true, false);
                require(!ClassicAlarmVoice.available(BREAKFAST), "nonmatching voice profile advertised a role cue");
                ClassicPack pack = install(true, true, true);
                require(ClassicAlarmVoice.available(BREAKFAST) && pack.picks == 0,
                        "availability chose a random source or lost exact base voice");
                require(!ClassicAlarmVoice.available(ClassicAlarmVoice.Cue.SCHOOL), "unbound row advertised a voice");
                require(ClassicAlarmVoice.select(app, BREAKFAST, LocalTime.MIDNIGHT) == null && pack.picks == 0,
                        "sleep route chose a replacement or consumed a row");
                require(ClassicAlarmVoice.nightDefault(app, BREAKFAST, LocalTime.of(22, 59)) == null
                        && ClassicAlarmVoice.nightDefault(app, BREAKFAST, LocalTime.of(6, 0)) == null,
                        "an awake occurrence gained a default fallback");
                require(ClassicAlarmVoice.nightDefault(app, BREAKFAST, LocalTime.of(23, 0)) != null
                        && ClassicAlarmVoice.nightDefault(app, BREAKFAST, LocalTime.of(5, 59)) != null,
                        "original night boundaries lost the default tone grant");
                require(ClassicAlarmVoice.nightDefault(app, null, LocalTime.MIDNIGHT) == null
                        && ClassicAlarmVoice.nightDefault(app, ClassicAlarmVoice.Cue.SCHOOL,
                                                         LocalTime.MIDNIGHT) == null,
                        "untyped or unqualified roster cue gained a default sound");
                java.util.function.BooleanSupplier night = ClassicAlarmVoice.nightDefault(app, BREAKFAST,
                                                                                           LocalTime.MIDNIGHT);
                require(night != null && night.getAsBoolean() && pack.reads == 0 && pack.picks == 0,
                        "night alarm selected or read original role media");
                CompanionVoiceControls.muted = true;
                require(!night.getAsBoolean() && ClassicAlarmVoice.nightDefault(app, BREAKFAST,
                                                                                LocalTime.MIDNIGHT) == null,
                        "master mute allowed a nighttime system alarm");
                CompanionVoiceControls.muted = false;
                app.audio.mode = 1;
                require(!night.getAsBoolean() && ClassicAlarmVoice.nightDefault(app, BREAKFAST,
                                                                                LocalTime.MIDNIGHT) == null,
                        "call mode allowed a nighttime system alarm");
                app.audio.mode = 0;
                ClassicReadiness.Snapshot exactNightRole = ClassicReadiness.active;
                app.audio.queried = () -> ClassicReadiness.active = new ClassicReadiness.Snapshot();
                require(!night.getAsBoolean(), "a role replaced during the policy read kept its grant");
                app.audio.queried = () -> {};
                require(ClassicAlarmVoice.nightDefault(app, BREAKFAST, LocalTime.MIDNIGHT) == null,
                        "unavailable role acquired a replacement system alarm");
                ClassicReadiness.active = exactNightRole;
                CompanionVoiceControls.muted = true;
                require(ClassicAlarmVoice.select(app, BREAKFAST, MORNING) == null && pack.picks == 0,
                        "mute admitted a role cue");
                CompanionVoiceControls.muted = false;
                app.audio.mode = 1;
                require(ClassicAlarmVoice.select(app, BREAKFAST, MORNING) == null && pack.picks == 0,
                        "call mode admitted a role cue");
                app.audio.mode = 0;
                MediaPlayer player = new MediaPlayer();
                ClassicAlarmVoice.Clip clip = ClassicAlarmVoice.select(app, BREAKFAST, MORNING);
                require(clip != null && clip.canStart(app) && pack.picks == 1 && pack.reads == 0,
                        "eligible current binding did not choose exactly one original row");
                clip.bind(player);
                byte[] sample = new byte[3];
                require("sealed-timed".equals(pack.last) && player.input.getSize() == 3
                        && player.input.readAt(1, sample, 1, 1) == 1 && sample[1] == 42 && pack.reads == 1,
                        "the nominated clip did not use its pinned bytes");
                CompanionVoiceControls.muted = true;
                require(!clip.canStart(app), "mute during prepare allowed start");
                CompanionVoiceControls.muted = false;
                app.audio.queried = () -> ClassicReadiness.active = new ClassicReadiness.Snapshot();
                require(!clip.canStart(app), "role replaced during policy read allowed start");
                app.audio.queried = () -> {};
                ClassicPack silent = install(true, false, true);
                require(ClassicAlarmVoice.select(app, BREAKFAST, MORNING) == null && silent.picks == 1,
                        "a timed no-voice order rerolled or chose the base line");
                ClassicAlarmVoice.Clip base = ClassicAlarmVoice.select(app, BREAKFAST, LocalTime.NOON);
                require(base != null && base.canStart(app), "plain action absent outside named band");
                base.bind(new MediaPlayer());
                require("sealed-base".equals(silent.last), "wrong plain source");
                List<ClassicActionTiming.Band> schedule = ClassicActionTiming.l3NamedActionBands();
                List<ClassicActions.Row> onlyMorning = Arrays.asList(row("breakfast_morning", "zh", "only-timed"));
                ClassicPack timedOnly = install(true, true, onlyMorning, schedule);
                require(ClassicAlarmVoice.available(BREAKFAST) && timedOnly.picks == 0 && timedOnly.reads == 0,
                        "time-coded-only original row was not offered by the picker");
                require(ClassicAlarmVoice.select(app, BREAKFAST, LocalTime.NOON) == null && timedOnly.picks == 0,
                        "timed-only cue played outside its matching band");
                require(ClassicAlarmVoice.nightDefault(app, BREAKFAST, LocalTime.MIDNIGHT) == null,
                        "a timed-only role cue granted a new nighttime default");
                ClassicAlarmVoice.Clip timed = ClassicAlarmVoice.select(app, BREAKFAST, MORNING);
                require(timed != null && timed.canStart(app) && timedOnly.picks == 1,
                        "awake roster blocked the exact time-coded winner");
                timed.bind(new MediaPlayer());
                require("only-timed".equals(timedOnly.last), "timed-only roster selected another clip");

                CompanionVoiceControls.muted = true;
                require(ClassicAlarmVoice.select(app, BREAKFAST, MORNING) == null && timedOnly.picks == 1,
                        "mute rerolled the timed-only cue");
                CompanionVoiceControls.muted = false;
                install(false, true, onlyMorning, schedule);
                require(!timed.canStart(app) && !ClassicAlarmVoice.available(BREAKFAST),
                        "a stale or non-L3 binding retained the timed grant");
                install(true, false, onlyMorning, schedule);
                require(!ClassicAlarmVoice.available(BREAKFAST), "another voice profile's timed cue leaked");
                install(true, true, Arrays.asList(row("breakfast_latenight", "zh", "sleep-only")), schedule);
                require(!ClassicAlarmVoice.available(BREAKFAST), "a sleeping-only code was offered awake");
                install(true, true, onlyMorning, Arrays.asList(
                        new ClassicActionTiming.Band(LocalTime.of(6, 0), LocalTime.of(10, 0), "other"),
                        new ClassicActionTiming.Band(LocalTime.of(7, 0), LocalTime.of(9, 0), "morning")));
                require(!ClassicAlarmVoice.available(BREAKFAST),
                        "a fully shadowed time code was offered to the roster");
                System.out.println("Original roster role signal: " + controls + " controls");
            }
        }""",
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicRosterAlarmVoiceTest(unittest.TestCase):
    def test_exact_roster_cue_current_snapshot_policy_and_pinned_recording(self):
        with tempfile.TemporaryDirectory() as folder:
            out = Path(folder)
            paths = []
            for name, body in DOUBLES.items():
                path = out / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(body, encoding="utf-8")
                paths.append(path)
            actual = [CORE / (name + ".java") for name in
                      ("ClassicAlarmVoice", "ClassicActionTiming", "ClassicActions", "ClassicSession")]
            result = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                     "-source", "8", "-target", "8", "-Xlint:-options", "-d", folder, *actual, *paths],
                                    capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            result = subprocess.run(["java", "-cp", folder,
                                     "org.mimikko.launcher.companion.AlarmVoiceHost"],
                                    capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Original roster role signal: ", result.stdout)
            print(result.stdout.strip())
