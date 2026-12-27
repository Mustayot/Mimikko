package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.LongSupplier;

/** UI submissions and exact swapped body history for one presentation. No graphics calls under the lock. */
final class ClassicMotionState {
    private Track lip;
    private Body pending, confirmed;
    private final ArrayList<Track> fading = new ArrayList<>();
    private long epoch, sequence;

    synchronized Consumer<ClassicRenderLoop.Scene> lip(String key, long start, int duration) {
        // L3 clears the mouth queue immediately, unlike a body transition.
        lip = new Track(start + duration, scene -> scene.lip(key, start));
        return lip.command;
    }

    synchronized Consumer<ClassicRenderLoop.Scene> body(String key, int in, int out, long start, int duration) {
        Body next = new Body(epoch, ++sequence, key, in, out, start, duration);
        pending = next;
        return scene -> stage(next, scene);
    }

    synchronized Consumer<ClassicRenderLoop.Scene> omitBody() {
        // A winning bodyless order displaces the pending slot, not the previously
        // sampled body or its fading tails. Apply the same omission on replacement.
        pending = null;
        long owner = epoch;
        return scene -> {
            synchronized (this) {
                if (owner != epoch) return;
            }
            scene.omitBody();
        };
    }

    private void stage(Body next, ClassicRenderLoop.Scene scene) {
        synchronized (this) {
            if (next.epoch != epoch || (confirmed != null && next.sequence <= confirmed.sequence)) return;
        }
        // The native scene coalesces its as-yet-unsampled command. Only its exact
        // unmasked swap can confirm which order actually entered the drawn queue.
        scene.stageBody(next.key, next.in, next.out, next.start, live -> sampled(next, live));
    }

    private synchronized void sampled(Body next, BooleanSupplier live) {
        if (next.epoch != epoch || (confirmed != null && next.sequence <= confirmed.sequence)
                || !live.getAsBoolean()) return;
        fading.removeIf(track -> track.end <= next.start);
        if (confirmed != null && confirmed.end > next.start && confirmed.out > 0) {
            fading.add(confirmed.interrupted(next.start));
        }
        confirmed = next;
        if (pending == next) pending = null;
    }

    synchronized void clear() {
        epoch++;
        fading.clear();
        confirmed = pending = null;
        lip = null;
    }

    synchronized Consumer<ClassicRenderLoop.Scene> restore(LongSupplier clock) {
        long owner = epoch;
        Track mouth = lip;
        Body queued = pending;
        return scene -> {
            // The GL worker can finish a successful current swap after the UI
            // queues this scene. Read committed history here, but do not steal an
            // order submitted after this scene was queued from its own GL command.
            Track[] tails;
            Body active;
            synchronized (this) {
                if (owner != epoch) return;
                tails = fading.toArray(new Track[0]);
                active = confirmed;
            }
            long now = clock.getAsLong();
            if (mouth != null && now < mouth.end) mouth.command.accept(scene);
            for (Track tail : tails) {
                if (now < tail.end) tail.command.accept(scene);
            }
            if (active != null && now < active.end) {
                scene.restoreBody(active.key, active.in, active.out, active.start);
            }
            if (queued != null && now < queued.end) stage(queued, scene);
        };
    }

    private static final class Track {
        final long end;
        final Consumer<ClassicRenderLoop.Scene> command;

        Track(long end, Consumer<ClassicRenderLoop.Scene> command) {
            this.end = end;
            this.command = command;
        }
    }

    private static final class Body {
        final String key;
        final int in, out;
        final long epoch, sequence, start, end;

        Body(long epoch, long sequence, String key, int in, int out, long start, int duration) {
            this.epoch = epoch;
            this.sequence = sequence;
            this.key = key;
            this.in = in;
            this.out = out;
            this.start = start;
            end = start + duration;
        }

        Track interrupted(long at) {
            // Only a displayed successor fixes the fade deadline. An unconsumed
            // or failed body can never shorten this earlier drawn body.
            return new Track(Math.min(end, at + out),
                    scene -> scene.fadingBody(key, in, out, start, at));
        }
    }
}
