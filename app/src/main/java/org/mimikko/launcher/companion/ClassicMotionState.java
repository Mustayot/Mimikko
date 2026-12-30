package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.LongSupplier;

/** UI submissions and exact swapped body history for one presentation. No graphics calls under the lock. */
final class ClassicMotionState {
    private Track lip, drawnMouth;
    private Body pending, confirmed;
    private DrawOrder nextOrder;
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

    synchronized void omitBody() {
        // Publish the bodyless winner to the draw immediately. A GL handler
        // callback posted here could run after an already-due, delayed frame.
        pending = null;
    }

    private synchronized boolean current(Body next) { return pending == next && next.epoch == epoch; }

    private void stage(Body next, ClassicRenderLoop.Scene scene) {
        if (!current(next)) return;
        // Stage on the owning GL queue, but admit only at native consumption.
        // A qualified draw can then finish swapping after a new order wins UI.
        scene.stageBody(next.key, next.in, next.out, next.start,
                () -> current(next), live -> sampled(next, live));
    }

    private synchronized void sampled(Body next, BooleanSupplier live) {
        if (next.epoch != epoch || (confirmed != null && next.sequence <= confirmed.sequence)
                || !live.getAsBoolean()) return;
        commitBody(next);
    }

    private void commitBody(Body next) {
        fading.removeIf(track -> track.end <= next.fadePreviousAt);
        if (confirmed != null && confirmed.end > next.fadePreviousAt && confirmed.out > 0) {
            fading.add(confirmed.interrupted(next.fadePreviousAt));
        }
        confirmed = next;
        if (pending == next) pending = null;
    }

    synchronized void queueOrder(ClassicSession.Order order, long start, boolean consumeAtDraw,
            ClassicPerformer.OrderFrame effect) {
        Body body = order.body == null ? null
                : new Body(epoch, ++sequence, order.body, order.fadeIn, order.fadeOut, start, order.duration);
        pending = null;
        nextOrder = new DrawOrder(epoch, order, body, start, consumeAtDraw, effect);
    }

    synchronized DrawOrder forFrame(BooleanSupplier window) {
        return nextOrder != null && window.getAsBoolean() ? nextOrder : null;
    }

    synchronized boolean swapped(DrawOrder drawn, BooleanSupplier window,
            int bodyLength, int lipLength, long fadePreviousAt, long trackStart) {
        if (drawn.epoch != epoch || !window.getAsBoolean()) return false;
        if (drawn.body != null) commitBody(drawn.body.visible(trackStart, bodyLength, fadePreviousAt));
        if (drawn.order.voice != null) {
            drawnMouth = new Track(visualEnd(trackStart, trackStart + drawn.order.duration, lipLength),
                    scene -> scene.lip(drawn.mouth(), trackStart));
        }
        if (nextOrder == drawn) nextOrder = null;
        return true;
    }

    // The controller's timer can expire before either native curve. Do not
    // prune live animation at that timer. The native queue can still sample
    // at its exact natural endpoint. Keep existing shorter/unknown-clip
    // restoration semantics and do not change order admission or speech.
    private static long visualEnd(long start, long end, int length) {
        return length > 0 ? Math.max(end, start + length + 1L) : end;
    }

    static final class DrawOrder {
        final long epoch, start;
        final ClassicSession.Order order;
        private final Body body;
        final boolean consumeAtDraw;
        final ClassicPerformer.OrderFrame effect;

        DrawOrder(long epoch, ClassicSession.Order order, Body body, long start, boolean consumeAtDraw,
                ClassicPerformer.OrderFrame effect) {
            this.epoch = epoch;
            this.order = order;
            this.body = body;
            this.start = start;
            this.consumeAtDraw = consumeAtDraw;
            this.effect = effect;
        }

        String mouth() { return ClassicSession.usesLip(order.voice) ? order.lip : null; }
    }

    /** A not-yet-consumed body or whole order cannot certify an ordinary warm paint. */
    synchronized boolean hasUndrawnOrder() { return pending != null || nextOrder != null; }

    synchronized void clear() {
        epoch++;
        fading.clear();
        confirmed = pending = null;
        nextOrder = null;
        lip = drawnMouth = null;
    }

    synchronized Consumer<ClassicRenderLoop.Scene> restore(LongSupplier clock) {
        long owner = epoch;
        Track queuedMouth = lip;
        Body queued = pending;
        return scene -> {
            // The GL worker can finish a successful current swap after the UI
            // queues this scene. Read committed history here, but do not steal an
            // order submitted after this scene was queued from its own GL command.
            Track[] tails;
            Body active;
            Track mouth;
            synchronized (this) {
                if (owner != epoch) return;
                tails = fading.toArray(new Track[0]);
                active = confirmed;
                mouth = drawnMouth != null ? drawnMouth : queuedMouth;
            }
            long now = clock.getAsLong();
            if (mouth != null && now < mouth.end) mouth.command.accept(scene);
            for (Track tail : tails) {
                if (now < tail.end) tail.command.accept(scene);
            }
            if (active != null && now < active.end) {
                scene.restoreBody(active.key, active.in, active.out, active.start, active.fadePreviousAt);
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
        final long epoch, sequence, start, fadePreviousAt, end;

        Body(long epoch, long sequence, String key, int in, int out, long start, int duration) {
            this(epoch, sequence, key, in, out, start, start, start + duration);
        }

        private Body(long epoch, long sequence, String key, int in, int out,
                long start, long fadePreviousAt, long end) {
            this.epoch = epoch;
            this.sequence = sequence;
            this.key = key;
            this.in = in;
            this.out = out;
            this.start = start;
            this.fadePreviousAt = fadePreviousAt;
            this.end = end;
        }

        Body visible(long sample, int length, long enteredAt) {
            return new Body(epoch, sequence, key, in, out, sample, enteredAt,
                    visualEnd(sample, sample + (end - start), length));
        }

        Track interrupted(long at) {
            // Only a displayed successor fixes the fade deadline. An unconsumed
            // or failed body can never shorten this earlier drawn body.
            return new Track(Math.min(end, at + out),
                    scene -> scene.fadingBody(key, in, out, start, fadePreviousAt, at));
        }
    }
}
