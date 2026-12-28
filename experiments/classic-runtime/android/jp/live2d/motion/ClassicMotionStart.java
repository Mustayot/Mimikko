package jp.live2d.motion;

import def.bvl;

import java.util.Objects;

/** GL owner only: align a new L3 motion with the order clock without writing model parameters. */
public final class ClassicMotionStart {
    private ClassicMotionStart() {}

    public static void enqueue(d channel, a motion, long start) {
        enqueue(channel, motion, start, start);
    }

    public static void enqueue(d channel, a motion, long start, long fadePreviousAt) {
        Objects.requireNonNull(motion);
        // d.a timestamps preceding fade-outs using this enqueue clock. Keep
        // the new entry on its independent body/lip order clock below.
        bvl.di(fadePreviousAt);
        try {
            channel.a(motion, false);
            // d.a always appends the non-null motion. Initialize just that entry using the
            // same start, fade epoch and natural end as a.a's first-sample initialization.
            d.a entry = (d.a) channel.aLY().get(channel.aLY().size() - 1);
            entry.d = start;
            entry.e = start;
            int duration = motion.aLU();
            entry.f = duration <= 0 ? -1L : start + duration;
        } finally {
            bvl.aMr();
        }
    }
}
