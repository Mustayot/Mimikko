"""Run the real foreground alarm worker against controlled platform and source peers."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
SERVERS = {
    "android/app/Activity.java": """package android.app;
        public class Activity {
            public final android.media.AudioManager audio = new android.media.AudioManager();
            public <T> T getSystemService(Class<T> c) { return c.cast(audio); }
            public android.content.ContentResolver getContentResolver() {
                return new android.content.ContentResolver();
            }
        }""",
    "android/content/ContentResolver.java": """package android.content;
        public class ContentResolver {
            public static int opens;
            public android.content.res.AssetFileDescriptor openAssetFileDescriptor(android.net.Uri u,
                    String mode, android.os.CancellationSignal cancel) {
                if (u != android.media.RingtoneManager.configured || !"r".equals(mode))
                    throw new AssertionError("unknown or writable provider");
                opens++;
                return new android.content.res.AssetFileDescriptor();
            }
        }""",
    "android/content/res/AssetFileDescriptor.java": """package android.content.res;
        public class AssetFileDescriptor implements AutoCloseable {
            public long getStartOffset() { return 0; }
            public long getDeclaredLength() { return 0; }
            public java.io.FileDescriptor getFileDescriptor() { return null; }
            public void close() { }
        }""",
    "android/media/AudioAttributes.java": """package android.media;
        public class AudioAttributes {
            public static final int USAGE_ALARM=4, CONTENT_TYPE_SONIFICATION=2, CONTENT_TYPE_SPEECH=1;
            int usage, type;
            public static class Builder {
                final AudioAttributes a = new AudioAttributes();
                public Builder setUsage(int use) { a.usage=use; return this; }
                public Builder setContentType(int type) { a.type=type; return this; }
                public AudioAttributes build() { return a; }
            }
        }""",
    "android/media/AudioManager.java": """package android.media;
        public class AudioManager {
            public static final int AUDIOFOCUS_GAIN_TRANSIENT=2, AUDIOFOCUS_REQUEST_GRANTED=1;
            public Runnable during = () -> {};
            public int grants, drops;
            public int requestAudioFocus(AudioFocusRequest r) {
                if (r.attrs.usage != AudioAttributes.USAGE_ALARM
                        || r.attrs.type != MediaPlayer.expectedContent) throw new AssertionError("wrong alarm focus");
                grants++; during.run(); return AUDIOFOCUS_REQUEST_GRANTED;
            }
            public void abandonAudioFocusRequest(AudioFocusRequest r) { drops++; }
        }""",
    "android/media/AudioFocusRequest.java": """package android.media;
        public class AudioFocusRequest {
            AudioAttributes attrs;
            public static class Builder {
                private final AudioFocusRequest request = new AudioFocusRequest();
                public Builder(int kind) {}
                public Builder setAudioAttributes(AudioAttributes a) { request.attrs = a; return this; }
                public Builder setOnAudioFocusChangeListener(java.util.function.IntConsumer c, android.os.Handler h) { return this; }
                public AudioFocusRequest build() { return request; }
            }
        }""",
    "android/media/MediaPlayer.java": """package android.media;
        public class MediaPlayer {
            public static int binds, prepares, starts, releases, defaultBinds;
            public static int expectedContent = AudioAttributes.CONTENT_TYPE_SPEECH;
            public void setAudioAttributes(AudioAttributes a) {
                if (a.usage != AudioAttributes.USAGE_ALARM || a.type != expectedContent)
                    throw new AssertionError("new recording used an unrelated stream");
            }
            public void bindPinnedClip() { binds++; }
            public void setDataSource(java.io.FileDescriptor f) { throw new AssertionError("wrong source"); }
            public void setDataSource(java.io.FileDescriptor f, long x, long y) {
                if (expectedContent != AudioAttributes.CONTENT_TYPE_SONIFICATION || x != 0 || y != 0)
                    throw new AssertionError("wrong alarm descriptor");
                defaultBinds++;
            }
            public void prepare() { prepares++; }
            public void setOnCompletionListener(java.util.function.Consumer<MediaPlayer> f) {}
            public interface Failed { boolean run(MediaPlayer p, int what, int extra); }
            public void setOnErrorListener(Failed f) {}
            public void start() { starts++; }
            public void release() { releases++; }
        }""",
    "android/media/RingtoneManager.java": """package android.media;
        public class RingtoneManager {
            public static final int TYPE_ALARM = 4;
            public static int queries;
            public static android.net.Uri configured;
            public static android.net.Uri getActualDefaultRingtoneUri(android.app.Activity a, int type) {
                if (type != TYPE_ALARM) throw new AssertionError("wrong configured tone category");
                queries++;
                return configured;
            }
        }""",
    "android/net/Uri.java": """package android.net;
        public class Uri { public static Uri parse(String value) { throw new AssertionError("unapproved URI"); } }
    """,
    "android/os/CancellationSignal.java": """package android.os;
        public class CancellationSignal { public void cancel() { } }""",
    "android/os/Looper.java": """package android.os;
        public class Looper { public static Looper getMainLooper() { return new Looper(); } }""",
    "android/os/Handler.java": """package android.os;
        public class Handler {
            public static final java.util.concurrent.BlockingQueue<Runnable> UI = new java.util.concurrent.LinkedBlockingQueue<>();
            public static Runnable stop;
            public Handler(Looper looper) {}
            public void post(Runnable r) { UI.add(r); }
            public void postDelayed(Runnable r, long time) {
                if (time != 30000) throw new AssertionError("alarm cap changed");
                stop = r;
            }
            public void removeCallbacks(Runnable r) { if (r == stop) stop = null; }
        }""",
    "org/mimikko/launcher/companion/ClassicAlarmVoice.java": """package org.mimikko.launcher.companion;
        public class ClassicAlarmVoice {
            public enum Cue { BREAKFAST }
            public static Clip approved;
            public static int picks;
            public static java.util.function.BooleanSupplier night;
            public static Clip select(android.app.Activity a, Cue cue, java.time.LocalTime now) {
                return select(a, cue);
            }
            public static java.util.function.BooleanSupplier nightDefault(android.app.Activity a, Cue cue,
                                                                          java.time.LocalTime now) {
                return night;
            }
            public static Clip select(android.app.Activity a, Cue cue) {
                if (cue != Cue.BREAKFAST) throw new AssertionError("wrong cue");
                picks++; return approved;
            }
            public static final class Clip {
                public boolean qualified = true;
                public boolean canStart(android.app.Activity a) { return qualified; }
                public void bind(android.media.MediaPlayer player) { player.bindPinnedClip(); }
            }
        }""",
    "org/mimikko/launcher/planner/AlarmPlaybackHost.java": """package org.mimikko.launcher.planner;
        import android.app.Activity;
        import android.media.MediaPlayer;
        import android.os.Handler;
        import java.util.concurrent.TimeUnit;
        import org.mimikko.launcher.companion.ClassicAlarmVoice;

        final class AlarmToneGrants {
            static boolean hasRead(android.content.ContentResolver r, android.net.Uri u) {
                throw new AssertionError("companion needed a grant");
            }
        }
        public final class AlarmPlaybackHost {
            static int checks;
            static boolean visible = true, generation = true;
            static final AlarmTone TONE = AlarmTone.restore(0, null, "example.mimikko");
            static final ClassicAlarmVoice.Cue CUE = ClassicAlarmVoice.Cue.BREAKFAST;
            static void check(boolean yes) { checks++; if (!yes) throw new AssertionError("check " + checks); }
            static Runnable prepared() throws Exception {
                Runnable r = Handler.UI.poll(5, TimeUnit.SECONDS); check(r != null); return r;
            }
            static AlarmTonePlayback offer(Activity activity) {
                AlarmTonePlayback attempt = new AlarmTonePlayback(activity);
                offer(attempt);
                return attempt;
            }
            static void offer(AlarmTonePlayback attempt) {
                attempt.playCompanion(TONE, CUE, () -> generation, () -> visible && generation,
                        () -> { throw new AssertionError("success or invalidated cue should not report media error"); });
            }
            public static void main(String[] args) {
                try {
                    Activity a = new Activity();
                    AlarmTonePlayback absent = offer(a);
                    check(ClassicAlarmVoice.picks == 1 && MediaPlayer.binds == 0);
                    ClassicAlarmVoice.approved = new ClassicAlarmVoice.Clip();
                    offer(absent);
                    check(ClassicAlarmVoice.picks == 1 && MediaPlayer.binds == 0);

                    AlarmTonePlayback live = offer(a);
                    prepared().run();
                    check(MediaPlayer.binds == 1 && MediaPlayer.prepares == 1
                            && MediaPlayer.starts == 1 && a.audio.grants == 1);
                    check(Handler.stop != null);
                    live.stop();
                    check(a.audio.drops == 1 && MediaPlayer.releases == 1 && Handler.stop == null);

                    AlarmTonePlayback covered = offer(a);
                    Runnable callback = prepared();
                    visible = false;
                    callback.run();
                    check(MediaPlayer.releases == 2 && MediaPlayer.starts == 1 && a.audio.grants == 1);
                    covered.stop();
                    visible = true;

                    AlarmTonePlayback oldGeneration = offer(a);
                    callback = prepared();
                    generation = false;
                    callback.run();
                    check(MediaPlayer.releases == 3 && MediaPlayer.starts == 1);
                    oldGeneration.stop();
                    generation = true;

                    a.audio.during = () -> ClassicAlarmVoice.approved.qualified = false;
                    AlarmTonePlayback replaced = offer(a);
                    prepared().run();
                    check(MediaPlayer.binds == 4 && MediaPlayer.releases == 4 && MediaPlayer.starts == 1
                            && a.audio.grants == 2 && a.audio.drops == 2);
                    replaced.stop();
                    a.audio.during = () -> {};
                    ClassicAlarmVoice.approved = null;
                    MediaPlayer.expectedContent = android.media.AudioAttributes.CONTENT_TYPE_SONIFICATION;
                    android.media.RingtoneManager.configured = new android.net.Uri();
                    final boolean[] eligible = {true};
                    ClassicAlarmVoice.night = () -> eligible[0];
                    AlarmTonePlayback night = offer(a);
                    Runnable nightReady = Handler.UI.poll(2, TimeUnit.SECONDS);
                    check(nightReady != null); // Baseline: the confirmed night branch discards the one shot.
                    nightReady.run();
                    check(android.media.RingtoneManager.queries == 1
                            && android.content.ContentResolver.opens == 1 && MediaPlayer.defaultBinds == 1
                            && MediaPlayer.binds == 4 && MediaPlayer.starts == 2);
                    offer(night);
                    check(android.media.RingtoneManager.queries == 1 && Handler.stop != null);
                    night.stop();

                    AlarmTonePlayback muted = offer(a);
                    Runnable mutedReady = prepared();
                    eligible[0] = false;
                    mutedReady.run();
                    check(MediaPlayer.starts == 2 && Handler.stop == null);
                    muted.stop();
                    eligible[0] = true;
                    a.audio.during = () -> eligible[0] = false;
                    AlarmTonePlayback replacedNight = offer(a);
                    prepared().run();
                    check(MediaPlayer.starts == 2 && a.audio.grants == a.audio.drops);
                    replacedNight.stop();

                    a.audio.during = () -> {};
                    eligible[0] = true;
                    AlarmTonePlayback staleNight = offer(a);
                    Runnable staleReady = prepared();
                    generation = false;
                    staleReady.run();
                    generation = true;
                    check(MediaPlayer.starts == 2 && Handler.stop == null);
                    staleNight.stop();

                    android.media.RingtoneManager.configured = null;
                    final int[] failed = {0};
                    AlarmTonePlayback unset = new AlarmTonePlayback(a);
                    unset.playCompanion(TONE, CUE, () -> true, () -> true, () -> failed[0]++);
                    prepared().run();
                    check(failed[0] == 1 && MediaPlayer.starts == 2 && MediaPlayer.defaultBinds == 4);
                    unset.stop();
                    System.out.println("Original alarm worker: " + checks + " controls");
                    System.exit(0);
                } catch (Throwable failure) {
                    failure.printStackTrace();
                    System.exit(1);
                }
            }
        }""",
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicRosterAlarmPlaybackTest(unittest.TestCase):
    def test_ready_focus_and_role_replacement_fence_the_pinned_player(self):
        with tempfile.TemporaryDirectory() as folder:
            out = Path(folder)
            paths = []
            for name, body in SERVERS.items():
                path = out / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(body, encoding="utf-8")
                paths.append(path)
            actual = [PLANNER / (name + ".java") for name in ("AlarmTone", "AlarmTonePlayback")]
            result = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                     "-source", "8", "-target", "8", "-Xlint:-options", "-d", folder,
                                     *actual, *paths], capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            result = subprocess.run(["java", "-cp", folder,
                                     "org.mimikko.launcher.planner.AlarmPlaybackHost"],
                                    capture_output=True, text=True, timeout=15)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Original alarm worker: ", result.stdout)
