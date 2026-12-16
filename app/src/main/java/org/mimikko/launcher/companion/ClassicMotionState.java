package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.function.Consumer;
import java.util.function.LongSupplier;

/** Same-presentation restoration across texture recreation. UI owns the list; GL gets a snapshot. */
final class ClassicMotionState {
    private Track lip;
    private Body body;
    private final ArrayList<Track> fading = new ArrayList<>();

    Consumer<ClassicRenderLoop.Scene> lip(String key, long start, int duration) {
        // L3 clears the mouth queue immediately, unlike a body transition.
        lip = new Track(start + duration, scene -> scene.lip(key, start));
        return lip.command;
    }

    Consumer<ClassicRenderLoop.Scene> body(String key, int in, int out, long start, int duration) {
        fading.removeIf(track -> track.end <= start);
        if (body != null && body.end > start && body.out > 0) {
            fading.add(body.interrupted(start));
        }
        body = new Body(key, in, out, start, duration);
        return body.command;
    }

    void clear() {
        fading.clear();
        body = null;
        lip = null;
    }

    Consumer<ClassicRenderLoop.Scene> restore(LongSupplier clock) {
        Track mouth = lip;
        Track[] tails = fading.toArray(new Track[0]);
        Track pose = body;
        return scene -> {
            long now = clock.getAsLong();
            if (mouth != null && now < mouth.end) mouth.command.accept(scene);
            for (Track tail : tails) {
                if (now < tail.end) tail.command.accept(scene);
            }
            if (pose != null && now < pose.end) pose.command.accept(scene);
        };
    }

    private static class Track {
        final long end;
        final Consumer<ClassicRenderLoop.Scene> command;

        Track(long end, Consumer<ClassicRenderLoop.Scene> command) {
            this.end = end;
            this.command = command;
        }
    }

    private static final class Body extends Track {
        final String key;
        final int in, out;
        final long start;

        Body(String key, int in, int out, long start, int duration) {
            super(start + duration, scene -> scene.body(key, in, out, start));
            this.key = key;
            this.in = in;
            this.out = out;
            this.start = start;
        }

        Track interrupted(long at) {
            // The first interruption fixes the fade deadline. A shorter, later layer may
            // already have expired by the time GL opens, so retain the actual boundary.
            return new Track(Math.min(end, at + out),
                    scene -> scene.fadingBody(key, in, out, start, at));
        }
    }
}
