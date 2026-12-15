"""Host-only exercise of the Home voice adapter; no sound, Android or original data."""

from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


APP = Path(__file__).resolve().parents[2] / "app/src/main/java/org/mimikko/launcher/companion"

DOUBLES = {
    "Context.java": """package android.content;
        public class Context {
            public final android.media.AudioManager audio = new android.media.AudioManager();
            public Context getApplicationContext() { return this; }
            public <T> T getSystemService(Class<T> type) { return type.cast(audio); }
        }""",
    "Looper.java": """package android.os;
        public class Looper { public static Looper getMainLooper() { return new Looper(); } }""",
    "Handler.java": """package android.os;
        public class Handler { public Handler(Looper looper) {} }""",
    "AudioAttributes.java": """package android.media;
        public class AudioAttributes {
            public static final int USAGE_ASSISTANCE_SONIFICATION = 1, CONTENT_TYPE_SONIFICATION = 2;
            public static class Builder {
                public Builder setUsage(int n) { return this; }
                public Builder setContentType(int n) { return this; }
                public AudioAttributes build() { return new AudioAttributes(); }
            }
        }""",
    "AudioFormat.java": """package android.media;
        public class AudioFormat {
            public static final int CHANNEL_OUT_MONO = 1, ENCODING_PCM_16BIT = 2;
            public static class Builder {
                public Builder setSampleRate(int n) { return this; }
                public Builder setChannelMask(int n) { return this; }
                public Builder setEncoding(int n) { return this; }
                public AudioFormat build() { return new AudioFormat(); }
            }
        }""",
    "AudioFocusRequest.java": """package android.media;
        public class AudioFocusRequest {
            public AudioManager.OnAudioFocusChangeListener callback;
            public static class Builder {
                private final AudioFocusRequest request = new AudioFocusRequest();
                public Builder(int gain) {}
                public Builder setAudioAttributes(AudioAttributes attributes) { return this; }
                public Builder setWillPauseWhenDucked(boolean pause) { return this; }
                public Builder setOnAudioFocusChangeListener(
                        AudioManager.OnAudioFocusChangeListener listener, android.os.Handler ui) {
                    request.callback = listener;
                    return this;
                }
                public AudioFocusRequest build() { return request; }
            }
        }""",
    "AudioManager.java": """package android.media;
        public class AudioManager {
            public static final int AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK = 3;
            public static final int AUDIOFOCUS_REQUEST_GRANTED = 1;
            public interface OnAudioFocusChangeListener { void onAudioFocusChange(int change); }
            public AudioFocusRequest current;
            public boolean deny;
            public int abandoned;
            public int requestAudioFocus(AudioFocusRequest request) {
                if (current != null) throw new AssertionError("two requests");
                current = request;
                return deny ? 0 : AUDIOFOCUS_REQUEST_GRANTED;
            }
            public int abandonAudioFocusRequest(AudioFocusRequest request) {
                if (current == null || current != request) throw new AssertionError("wrong request");
                current = null;
                abandoned++;
                return 1;
            }
        }""",
    "AudioTrack.java": """package android.media;
        public class AudioTrack {
            public static final int MODE_STATIC = 0, PLAYSTATE_PLAYING = 3, SUCCESS = 0;
            public static AudioTrack latest;
            public static boolean unsupported;
            public int marker;
            public boolean released, playing;
            public OnPlaybackPositionUpdateListener listener;
            public interface OnPlaybackPositionUpdateListener {
                void onMarkerReached(AudioTrack track);
                void onPeriodicNotification(AudioTrack track);
            }
            public void setPlaybackPositionUpdateListener(
                    OnPlaybackPositionUpdateListener value, android.os.Handler handler) {
                if (handler == null || playing) throw new AssertionError("listener setup");
                listener = value;
            }
            public int setNotificationMarkerPosition(int frames) {
                if (playing) throw new AssertionError("marker after play");
                if (unsupported) return -3;
                marker = frames;
                return SUCCESS;
            }
            public int write(short[] pcm, int offset, int count) { return count; }
            public void play() { playing = true; }
            public int getPlayState() { return playing ? PLAYSTATE_PLAYING : 1; }
            public void pause() { playing = false; }
            public void release() {
                if (released) throw new AssertionError("double release");
                released = true;
            }
            public static class Builder {
                public Builder setAudioAttributes(AudioAttributes attributes) { return this; }
                public Builder setAudioFormat(AudioFormat format) { return this; }
                public Builder setTransferMode(int mode) { return this; }
                public Builder setBufferSizeInBytes(int size) { return this; }
                public AudioTrack build() { return latest = new AudioTrack(); }
            }
        }""",
    "CompanionState.java": """package org.mimikko.launcher.companion;
        class CompanionState { static class Progress { int energy; int level() { return 1; } } }""",
    "Chirp.java": """package org.mimikko.launcher.companion;
        class Chirp {
            static final int RATE = 16000;
            static short[] samples() { throw new AssertionError("not the supplied clip"); }
        }""",
    "Hoot.java": """package org.mimikko.launcher.companion;
        class Hoot { static boolean mouthOpen(long elapsed) { return false; } }""",
}

CHECK = """package org.mimikko.launcher.companion;
import android.content.Context;
import android.media.AudioTrack;
import static org.mimikko.launcher.companion.ReactionController.*;

public class FocusProbe {
    public static void main(String[] args) {
        Context context = new Context();
        FigureAudio audio = new FigureAudio(context);
        audio.setClip(new short[800]);
        long[] time = {0};
        ReactionController controller = new ReactionController(() -> time[0], n -> 0, audio);
        Command command = controller.react(Hit.HEAD, Gesture.TAP, true);
        AudioTrack first = AudioTrack.latest;
        assert command != null && first.playing && context.audio.current != null;
        time[0] = 50; // 800 mono frames at 16 kHz. No draw or animation completion.
        if (first.listener != null && first.marker == 800) first.listener.onMarkerReached(first);
        assert context.audio.current == null : "focus retained at PCM end";
        assert controller.frame().command == command && controller.frame().mouthOpen;
        first.listener.onMarkerReached(first);
        assert context.audio.abandoned == 1;
        controller.setMuted(true);
        assert first.released && context.audio.abandoned == 1;
        controller.setMuted(false);

        assert audio.play(Voice.CHIRP);
        AudioTrack old = AudioTrack.latest;
        android.media.AudioFocusRequest prior = context.audio.current;
        assert audio.play(Voice.CHIRP);
        AudioTrack second = AudioTrack.latest;
        assert old.released && !second.released;
        old.listener.onMarkerReached(old);
        prior.callback.onAudioFocusChange(-1);
        assert context.audio.current != null && context.audio.abandoned == 2 && second.playing;
        context.audio.current.callback.onAudioFocusChange(-1);
        second.listener.onMarkerReached(second);
        assert second.released && context.audio.current == null && context.audio.abandoned == 3;

        AudioTrack.unsupported = true;
        assert audio.play(Voice.CHIRP);
        assert context.audio.current != null;
        audio.stop();
        assert context.audio.current == null && AudioTrack.latest.released;
        context.audio.deny = true;
        assert !audio.play(Voice.CHIRP);
        assert !AudioTrack.latest.playing && AudioTrack.latest.released && context.audio.current == null;
    }
}
"""


class CompanionAudioFocus(unittest.TestCase):
    def test_focus_lifetime_independent_of_motion(self):
        java = shutil.which("java")
        if not java:
            self.skipTest("JDK required for the voice probe")
        with tempfile.TemporaryDirectory() as root:
            for name, code in {**DOUBLES, "FocusProbe.java": CHECK}.items():
                (Path(root) / name).write_text(code, encoding="utf-8")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-encoding", "UTF-8", "-d", root, *sorted(Path(root).glob("*.java")),
                            APP / "FigureAudio.java", APP / "ReactionController.java"], check=True)
            subprocess.run([java, "-ea", "-cp", root,
                            "org.mimikko.launcher.companion.FocusProbe"], check=True)
