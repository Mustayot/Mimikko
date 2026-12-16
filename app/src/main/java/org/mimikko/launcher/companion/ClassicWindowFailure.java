package org.mimikko.launcher.companion;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** A queued failure owns both the prepared attachment and the exact failing window. */
final class ClassicWindowFailure {
    private ClassicWindowFailure() {}

    static Consumer<BooleanSupplier> defer(Consumer<Runnable> post, BooleanSupplier sameAttachment,
            Runnable fail) {
        return sameWindow -> post.accept(() -> {
            if (sameAttachment.getAsBoolean() && sameWindow.getAsBoolean()) fail.run();
        });
    }
}
