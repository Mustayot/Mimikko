package org.mimikko.launcher.planner;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** One opt-in editor and one synchronous durable-write receipt. No global bridge. */
final class MemoVisit {
    private final NoteDocument opening;
    private final BooleanSupplier owns;
    private final Consumer<NoteDocument> persist;
    private boolean loaded, accepted, retired;

    MemoVisit(NoteDocument opening, BooleanSupplier owns, Consumer<NoteDocument> persist) {
        this.opening = opening;
        this.owns = owns;
        this.persist = persist;
    }

    String request(String name, String value) {
        if (retired || accepted || !owns.getAsBoolean()) return "";
        if ("memo:load".equals(name) && !loaded) {
            String typed = opening.encode();
            loaded = true;
            return typed;
        }
        if (!loaded || !"memo:finish".equals(name) || value == null) return "";
        try {
            NoteDocument draft = NoteDocument.decode(value);
            if (draft.title().isEmpty() && !draft.same(opening)) return "";
            persist.accept(draft); // must reject a stale owner/version, even when content is unchanged
            accepted = true;
            return "ok";
        } catch (RuntimeException invalidOrRejected) {
            return ""; // Leave the displayed draft editable. Do not log private content.
        }
    }

    boolean accepted() { return accepted && !retired; }
    void retire() { retired = true; }
}
