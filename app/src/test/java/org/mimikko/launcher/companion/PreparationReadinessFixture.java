package org.mimikko.launcher.companion;

import android.content.Context;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.Collections;
import java.util.List;
import java.util.Queue;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Real process state and tickets with a JVM-only typed catalog double. No media or receipt. */
public final class PreparationReadinessFixture {
    public enum Input { ABSENT, BAD, UNQUALIFIED, CATALOG }
    private final Queue<Runnable> worker = new ArrayDeque<>();
    private final Queue<Runnable> ui = new ArrayDeque<>();
    private final ClassicReadiness.State state = new ClassicReadiness.State(worker::add, ui::add);
    private final Input input;
    private int loads;

    public PreparationReadinessFixture(Input input) { this.input = input; }
    public ClassicReadiness.Snapshot current() { return state.current(); }
    public ClassicReadiness.Request prepare(ClassicReadiness.Callback callback) {
        return state.prepare(this::load, callback);
    }
    public int loads() { return loads; }
    public void drain() {
        for (Runnable next; (next = worker.poll()) != null;) next.run();
        for (Runnable next; (next = ui.poll()) != null;) next.run();
    }
    public void failCurrent() { state.failed(state.current()); }

    private ClassicReadiness.Prepared load() throws IOException {
        loads++;
        if (input == Input.ABSENT) return null;
        if (input == Input.BAD) throw new IOException("Synthetic failed input");
        ClassicAppearance look = new ClassicAppearance("fixture", "outfit", "color");
        ClassicReadiness.Prepared fake = new ClassicReadiness.Prepared() {
            @Override public ClassicAppearance appearance() { return look; }
            @Override public ClassicVoiceProfile voiceProfile() { return new ClassicVoiceProfile("zh", 1, ""); }
            @Override public List<ClassicActionTiming.Band> schedule() { return Collections.emptyList(); }
            @Override public ClassicHomePlayback.PreparedSurface create(Context ctx,
                    Consumer<BooleanSupplier> failed) { throw new AssertionError("No JVM surface"); }
        };
        if (input == Input.UNQUALIFIED) return fake;
        ClassicWardrobe.Choice variant = new ClassicWardrobe.Choice(look, "Fixture", "Fixture", () -> fake);
        return new ClassicWardrobe("fixture", Collections.singletonList(variant), look)
                .loadSelected(new ClassicWardrobe.Store() {
                    @Override public String read() { return null; }
                    @Override public boolean replace(String expected, String value) {
                        throw new AssertionError("First Run must never choose a wardrobe selection");
                    }
                });
    }
}
