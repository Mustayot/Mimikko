package org.mimikko.launcher.companion;

import java.util.function.Consumer;
import java.util.function.LongSupplier;

/** Save the last commands per track for recreation within one Home presentation. UI owned. */
final class ClassicMotionState {
    private Track lip;
    private Track body;

    Consumer<ClassicRenderLoop.Scene> lip(String key, long start, int duration) {
        lip = new Track(start + duration, scene -> scene.lip(key, start));
        return lip.command;
    }

    Consumer<ClassicRenderLoop.Scene> body(String key, int in, int out, long start, int duration) {
        body = new Track(start + duration, scene -> scene.body(key, in, out, start));
        return body.command;
    }

    void clear() {
        body = null;
        lip = null;
    }

    Consumer<ClassicRenderLoop.Scene> restore(LongSupplier clock) {
        Track mouth = lip;
        Track pose = body;
        return scene -> {
            long now = clock.getAsLong();
            if (mouth != null && now < mouth.end) mouth.command.accept(scene);
            if (pose != null && now < pose.end) pose.command.accept(scene);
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
}
