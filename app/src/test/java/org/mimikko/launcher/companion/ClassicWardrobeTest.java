package org.mimikko.launcher.companion;

import android.content.Context;

import org.junit.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Invented identifiers and prepared markers only: no production catalog or rendering. */
public final class ClassicWardrobeTest {
    private static final ClassicAppearance A = new ClassicAppearance("servant", "coat", "amber");
    private static final ClassicAppearance B = new ClassicAppearance("servant", "coat", "rose");
    private static final ClassicAppearance C = new ClassicAppearance("servant", "robe", "rose");

    private static final class Store implements ClassicWardrobe.Store {
        String record;
        boolean reject;
        int writes;

        @Override public String read() { return record; }

        @Override public boolean replace(String expected, String wanted) throws IOException {
            if (reject) throw new IOException("storage unavailable");
            if (!java.util.Objects.equals(expected, record)) return false;
            record = wanted;
            writes++;
            return true;
        }
    }

    private static ClassicReadiness.Prepared prepared(ClassicAppearance look) {
        return prepared(look, new ClassicVoiceProfile("zh-CN", 1, ""));
    }

    private static ClassicReadiness.Prepared prepared(ClassicAppearance look, ClassicVoiceProfile voice) {
        return new ClassicReadiness.Prepared() {
            @Override public ClassicAppearance appearance() { return look; }
            @Override public ClassicVoiceProfile voiceProfile() { return voice; }

            @Override public ClassicHomePlayback.PreparedSurface create(Context context,
                    Consumer<BooleanSupplier> failed) {
                throw new AssertionError("Core test must not create the surface");
            }

            @Override public List<ClassicActionTiming.Band> schedule() {
                return Collections.emptyList();
            }
        };
    }

    private static final class Probe {
        final Store store = new Store();
        final ArrayDeque<Runnable> worker = new ArrayDeque<>();
        final ArrayDeque<Runnable> ui = new ArrayDeque<>();
        final ClassicReadiness.State state = new ClassicReadiness.State(worker::add, ui::add);
        final ClassicWardrobe.Choice a = new ClassicWardrobe.Choice(A, "Coat", "Amber", () -> prepared(A));
        final ClassicWardrobe.Choice b = new ClassicWardrobe.Choice(B, "Coat", "Rose", () -> prepared(B));
        final ClassicWardrobe.Choice c = new ClassicWardrobe.Choice(C, "Robe", "Rose", () -> prepared(C));
        final List<ClassicReadiness.Trial> results = new ArrayList<>();
        final ClassicWardrobe catalog = new ClassicWardrobe("r2", Arrays.asList(c, a, b), A);
        final ClassicReadiness.Snapshot initial;

        Probe() {
            state.prepare(() -> catalog.loadSelected(store), snap -> {});
            flush();
            initial = state.current();
            check(initial.ready && A.equals(initial.prepared.appearance()), "Default not loaded");
        }

        void flush() {
            while (!worker.isEmpty()) worker.remove().run();
            while (!ui.isEmpty()) ui.remove().run();
        }

        ClassicReadiness.Trial trial(ClassicWardrobe.Choice choice) {
            state.select(state.current(), choice, results::add);
            flush();
            return results.get(results.size() - 1);
        }
    }

    @Test public void loadAndFirstSwapKeepSelectionPrivateUntilCommitAndColdReopen() throws Exception {
        Probe p = new Probe();
        check(p.catalog.inOrder.equals(Arrays.asList(p.c, p.a, p.b)), "Original catalog order changed");
        check(p.catalog.outfits.equals(Arrays.asList(Collections.singletonList(p.c), Arrays.asList(p.a, p.b))),
                "Grouping changed original outfit or color order");
        check(p.catalog.colors(B).equals(Arrays.asList(p.a, p.b)), "Colors crossed outfit");
        ClassicReadiness.Trial unpresented = p.trial(p.b);
        check(p.state.current() == p.initial && p.store.writes == 0, "Loading changed readiness");
        check(p.state.commit(unpresented, () -> false) == null && p.store.writes == 0,
                "Staged but unpresented window must not save");
        ClassicReadiness.Snapshot pair = p.state.commit(unpresented, () -> true);
        check(pair != null && B.equals(pair.prepared.appearance()) && pair.generation > p.initial.generation,
                "Not committed to the exact tested color and next generation");
        check("r2:servant:coat:rose".equals(p.store.record) && p.store.writes == 1,
                "Incorrect durable key");
        check(B.equals(p.catalog.loadSelected(p.store).appearance()), "Cold selection differs");
        check(p.state.commit(unpresented, () -> true) == null, "Duplicate commit");
        p.state.failed(p.initial);
        check(p.state.current() == pair, "Stale failure replaced committed selection");
    }

    @Test public void cancelledOrSupersededLoadingCannotPublishOrPersist() {
        Probe p = new Probe();
        ClassicReadiness.Request older = p.state.select(p.initial, p.b, p.results::add);
        p.worker.remove().run();
        p.state.select(p.initial, p.c, p.results::add);
        older.cancel();
        p.flush();
        check(p.results.size() == 1 && C.equals(p.results.get(0).prepared().appearance()),
                "Invalidated result got through");
        p.results.get(0).cancel();
        check(p.state.commit(p.results.get(0), () -> true) == null
                && p.state.current() == p.initial && p.store.writes == 0, "Late adoption after cancel");
    }

    @Test public void mismatchedOrForeignEntryNeverChangesCurrent() {
        Probe p = new Probe();
        check(p.trial(new ClassicWardrobe.Choice(B, "Coat", "Unregistered", () -> prepared(B))) == null,
                "Borrowed label used an entry from another catalog");
        ClassicWardrobe broken = new ClassicWardrobe("r2", Arrays.asList(p.a,
                new ClassicWardrobe.Choice(B, "Coat", "Mismatched", () -> prepared(C))), A);
        ClassicReadiness.State separate = new ClassicReadiness.State(p.worker::add, p.ui::add);
        separate.prepare(() -> broken.loadSelected(p.store), snapshot -> {});
        p.flush();
        ClassicReadiness.Snapshot first = separate.current();
        separate.select(first, broken.inOrder.get(1), result -> check(result == null, "Wrong model admitted"));
        p.flush();
        check(separate.current() == first && p.store.writes == 0, "Mismatched binding changed selection");
    }

    @Test public void failedWriteAndCompareConflictKeepLastValidSelection() throws Exception {
        Probe p = new Probe();
        p.store.reject = true;
        check(p.state.commit(p.trial(p.c), () -> true) == null
                && p.state.current() == p.initial && p.store.record == null, "I/O failure changed selection");
        p.store.reject = false;
        p.store.record = "r2:servant:coat:rose";
        check(p.state.commit(p.trial(p.c), () -> true) == null
                && p.state.current() == p.initial && B.equals(p.catalog.loadSelected(p.store).appearance()),
                "Stale store snapshot overwrote changed selection");
        p.store.record = "another_release:servant:coat:rose";
        try {
            p.catalog.loadSelected(p.store);
            throw new AssertionError("Unmatched release unexpectedly defaulted");
        } catch (IOException expected) {
            check(p.store.writes == 0, "Cold failure wrote a new default");
        }
    }

    @Test public void interruptedCurrentWindowInvalidatesTrialAndDuplicateKeysAreRefused() {
        Probe p = new Probe();
        ClassicReadiness.Trial stale = p.trial(p.b);
        p.state.failed(p.initial);
        check(p.state.commit(stale, () -> true) == null && p.store.writes == 0,
                "Lost current generation allowed a replacement");
        try {
            new ClassicWardrobe("r2", Arrays.asList(p.a, p.a), A);
            throw new AssertionError("Duplicate identity admitted");
        } catch (IllegalArgumentException expected) {
            check(!p.state.current().ready, "Failure was not kept");
        }
    }

    @Test public void outfitCannotBorrowOtherServantOrSwitchVoiceProfile() {
        Probe p = new Probe();
        ClassicAppearance other = new ClassicAppearance("different", "coat", "rose");
        try {
            new ClassicWardrobe("r2", Arrays.asList(p.a,
                    new ClassicWardrobe.Choice(other, "Coat", "Rose", () -> prepared(other))), A);
            throw new AssertionError("Another servant entered the same wardrobe");
        } catch (IllegalArgumentException expected) {
            check(p.state.current() == p.initial, "Rejection changed current catalog");
        }
        ClassicWardrobe changed = new ClassicWardrobe("r2", Arrays.asList(p.a,
                new ClassicWardrobe.Choice(B, "Coat", "Rose",
                        () -> prepared(B, new ClassicVoiceProfile("en-US", 1, "")))), A);
        ClassicReadiness.State owner = new ClassicReadiness.State(p.worker::add, p.ui::add);
        owner.prepare(() -> changed.loadSelected(p.store), ignored -> {});
        p.flush();
        ClassicReadiness.Snapshot before = owner.current();
        owner.select(before, changed.inOrder.get(1),
                trial -> check(trial == null, "Compatible model used different voice language"));
        p.flush();
        check(owner.current() == before && p.store.writes == 0, "Changed voice profile altered selection");
    }

    @Test public void atomicStorePersistsOnlyTheExpectedRecordAndRejectsCorruption() throws Exception {
        Path root = Files.createTempDirectory("classic-selection-test");
        Path record = root.resolve("choice");
        try {
            String a = "r2:servant:coat:amber";
            String b = "r2:servant:coat:rose";
            ClassicSelectionStore store = new ClassicSelectionStore(record);
            check(store.read() == null && store.replace(null, a), "Failed initial selection");
            check(!store.replace(null, b) && a.equals(store.read()), "Stale record overwritten");
            check(store.replace(a, b) && b.equals(new ClassicSelectionStore(record).read()), "Cold write lost");
            Files.write(record, "../wrong:look".getBytes(StandardCharsets.US_ASCII));
            try {
                store.replace(null, a);
                throw new AssertionError("Corrupt record was overwritten");
            } catch (IOException expected) {
                check(Files.size(record) == 13, "Corrupt record was changed");
            }
        } finally {
            Files.deleteIfExists(record);
            Files.delete(root);
        }
    }

    private static void check(boolean condition, String problem) {
        if (!condition) throw new AssertionError(problem);
    }
}
