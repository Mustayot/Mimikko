package org.mimikko.launcher.companion;

import android.content.Context;
import android.media.AudioManager;
import android.media.MediaDataSource;
import android.media.MediaPlayer;

import java.time.LocalTime;
import java.util.List;
import java.util.function.BooleanSupplier;

/** Read-only original voice for an explicitly opened Duty Roster occurrence. */
public final class ClassicAlarmVoice {
    // L3 ScheduleType.getAction and beo constants. Not labels or general Planner types.
    public enum Cue {
        GOOD_MORNING("morning"), GOOD_EVENING("night"), BREAKFAST("breakfast"),
        LUNCH("lunch"), DINNER("dinner"), SCHOOL("school_go"), JOB("work_go"), WORK("work"),
        HOMEWORK("homework"), DATE("invite"), CUSTOM("schedule"), BIRTHDAY("birthday_friend");

        final String action;
        Cue(String action) { this.action = action; }

        public static Cue roster(String templateName) {
            if (templateName == null) return null;
            try { return valueOf(templateName); }
            catch (IllegalArgumentException unknown) { return null; }
        }
    }

    // Only an optional original renderer supplies this capability. Ordinary or
    // test Prepared implementations do not gain alarm access by default.
    interface Prepared extends ClassicReadiness.Prepared {
        Source alarmVoice();
    }

    static final class Source {
        private final ClassicPack pack;
        private final ClassicActionTiming timing;

        Source(ClassicPack pack, List<ClassicActionTiming.Band> schedule) {
            this.pack = pack;
            // Named time bands are data; do not read or modify Home's nighttime history.
            timing = new ClassicActionTiming(schedule);
        }

        boolean supports(Cue cue) { return pack.actions.hasVoicedBase(cue.action); }

        ClassicSession.Order choose(Cue cue, LocalTime now) {
            return pack.actions.choose(cue.action, false, timing.timeCode(now), priority -> true);
        }
    }

    /** Carries one already-pinned recording; it cannot open paths or select another source. */
    public static final class Clip {
        private final ClassicReadiness.Snapshot snapshot;
        private final ClassicPack pack;
        private final String key;

        private Clip(ClassicReadiness.Snapshot snapshot, ClassicPack pack, String key) {
            this.snapshot = snapshot;
            this.pack = pack;
            this.key = key;
        }

        /** UI only. A stale selection, mute, or call is not deferred speech. */
        public boolean canStart(Context context) {
            return ClassicReadiness.current() == snapshot && permitsAudibleCue(context)
                    && ClassicReadiness.current() == snapshot;
        }

        /** Worker only. Read immutable verified bytes already held by this exact role. */
        public void bind(MediaPlayer player) {
            int size = pack.size(key);
            player.setDataSource(new MediaDataSource() {
                @Override public int readAt(long position, byte[] buffer, int offset, int count) {
                    return pack.readAt(key, position, buffer, offset, count);
                }
                @Override public long getSize() { return size; }
                @Override public void close() { /* immutable bytes, no external handle */ }
            });
        }
    }

    private ClassicAlarmVoice() { }

    /** Does not prepare a model, choose a line, or read a file. */
    public static boolean available(Cue cue) {
        if (cue == null) return false;
        Source source = source(ClassicReadiness.current());
        return source != null && source.supports(cue);
    }

    /** UI only. One eligible source is selected once when the exact due screen is shown. */
    public static Clip select(Context context, Cue cue) {
        return select(context, cue, LocalTime.now());
    }

    public static Clip select(Context context, Cue cue, LocalTime now) {
        // A sleeping original does not select or read character speech.
        if (cue == null || ClassicActionTiming.sleeping(now)) return null;
        ClassicReadiness.Snapshot snapshot = ClassicReadiness.current();
        Source source = source(snapshot);
        if (source == null || !source.supports(cue) || !permitsAudibleCue(context)
                || ClassicReadiness.current() != snapshot) return null;
        ClassicSession.Order selected = source.choose(cue, now);
        if (selected == null || selected.voice == null || selected.duration <= 0) return null;
        return new Clip(snapshot, source.pack, selected.voice);
    }

    /** L3's visible roster bedtime branch may use the existing system alarm, not a role clip. */
    public static BooleanSupplier nightDefault(Context context, Cue cue, LocalTime now) {
        if (cue == null || !ClassicActionTiming.sleeping(now)) return null;
        ClassicReadiness.Snapshot snapshot = ClassicReadiness.current();
        Source source = source(snapshot);
        // This is not a fallback for an unqualified role or a missing awake recording.
        if (source == null || !source.supports(cue)) return null;
        BooleanSupplier permitted = () -> ClassicReadiness.current() == snapshot
                && permitsAudibleCue(context) && ClassicReadiness.current() == snapshot;
        return permitted.getAsBoolean() ? permitted : null;
    }

    private static Source source(ClassicReadiness.Snapshot snapshot) {
        ClassicWardrobe.Binding binding = snapshot.wardrobe();
        if (binding == null || !binding.l3Activities()) return null;
        ClassicReadiness.Prepared runtime = binding.runtimeForAlarmCue();
        return runtime instanceof Prepared ? ((Prepared) runtime).alarmVoice() : null;
    }

    private static boolean permitsAudibleCue(Context context) {
        try {
            AudioManager audio = context.getSystemService(AudioManager.class);
            return audio != null && audio.getMode() == AudioManager.MODE_NORMAL
                    && !CompanionVoiceControls.muted(CompanionVoiceControls.preferences(context));
        } catch (RuntimeException unavailable) {
            return false;
        }
    }
}
