package org.mimikko.launcher.companion;

import android.content.Context;

import org.junit.Test;
import org.mimikko.launcher.companion.ClassicWardrobeEntry.Row;

import java.io.IOException;
import java.nio.ByteBuffer;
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
        Runnable duringWrite = () -> {};

        @Override public String read() { return record; }

        @Override public boolean replace(String expected, String wanted) throws IOException {
            duringWrite.run();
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

    private static final class Clock implements ClassicSession.Timer {
        long time;
        Runnable pending;
        boolean canSchedule = true;
        int clockReads;

        @Override public long now() { clockReads++; return time; }

        @Override public boolean schedule(Runnable callback, long delay) {
            check(delay == ClassicReadiness.WARDROBE_TIMEOUT_MS, "Deadline started too late");
            check(pending == null, "Older deadlines were not removed");
            if (canSchedule) pending = callback;
            return canSchedule;
        }

        @Override public void cancel(Runnable callback) {
            if (pending == callback) pending = null;
        }

        void expire() {
            time += ClassicReadiness.WARDROBE_TIMEOUT_MS;
            if (pending != null) pending.run();
        }
    }

    private static final class Probe {
        final Store store = new Store();
        final ArrayDeque<Runnable> worker = new ArrayDeque<>();
        final ArrayDeque<Runnable> ui = new ArrayDeque<>();
        final Clock deadline = new Clock();
        int aborts;
        final ClassicReadiness.State state = new ClassicReadiness.State(worker::add, ui::add);
        final ClassicWardrobe.Choice a = new ClassicWardrobe.Choice(A, "Coat", "Amber", 0x7f123456, () -> prepared(A));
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

        ClassicReadiness.Request select(ClassicWardrobe.Choice choice) {
            return state.select(state.current(), choice, results::add, deadline, () -> aborts++);
        }

        ClassicReadiness.Trial trial(ClassicWardrobe.Choice choice) {
            select(choice);
            flush();
            return results.get(results.size() - 1);
        }
    }

    @Test public void outfitChecksStayLocalUntilSaveAndDoNotResetAnotherColorOfTheSameSkin() throws Exception {
        Probe p = new Probe();
        ClassicReadiness.Snapshot rose = p.state.commit(p.trial(p.b), () -> true);
        ClassicWardrobe.OutfitPick pick = new ClassicWardrobe.OutfitPick(rose.wardrobe());
        check(pick.checked() == 1 && pick.card(1) == p.a, "Checked color instead of outfit");
        pick.checkRow(0);
        check(pick.checked() == 0 && p.worker.isEmpty() && p.store.writes == 1, "Tap started a trial");
        pick.checkRow(1);
        check(pick.save(rose.wardrobe()) == null && p.store.writes == 1
                        && p.state.current() == rose && B.equals(rose.prepared.appearance()),
                "Saving the original outfit reset its non-first color");
        pick.checkRow(0);
        check(pick.save(rose.wardrobe()) == null, "Dismissed picker reopened");
    }

    @Test public void changedOutfitSavesFirstSourceColorOnlyThroughTheExistingHomeTrial() throws Exception {
        Probe p = new Probe();
        ClassicReadiness.Snapshot robe = p.state.commit(p.trial(p.c), () -> true);
        ClassicWardrobe.OutfitPick pick = new ClassicWardrobe.OutfitPick(robe.wardrobe());
        pick.checkRow(1);
        pick.checkRow(-1);
        pick.checkRow(pick.size());
        check(pick.checked() == 1 && p.worker.isEmpty(), "Invalid index displaced selection");
        ClassicWardrobe.Choice change = pick.save(robe.wardrobe());
        check(change == p.a && pick.save(robe.wardrobe()) == null, "Expected original first row once");
        ClassicReadiness.Trial trial = p.trial(change);
        check(robe == p.state.current() && p.store.writes == 1, "Staging persisted prematurely");
        check(p.state.commit(trial, () -> false) == null && p.store.writes == 1
                        && C.equals(p.catalog.loadSelected(p.store).appearance()),
                "Failed first frame did not preserve the previous outfit");
        ClassicWardrobe.OutfitPick retry = new ClassicWardrobe.OutfitPick(robe.wardrobe());
        retry.checkRow(1);
        ClassicReadiness.Trial again = p.trial(retry.save(robe.wardrobe()));
        check(p.state.commit(again, () -> true) != null && p.store.writes == 2
                        && A.equals(p.catalog.loadSelected(p.store).appearance()),
                "New outfit did not survive cold load");
    }

    @Test public void cancelledOrReplacedPickerCannotReuseEqualIdsOrLabelsFromAnotherOwner() throws Exception {
        Probe p = new Probe();
        ClassicWardrobe.Binding current = p.initial.wardrobe();
        ClassicWardrobe.OutfitPick pick = new ClassicWardrobe.OutfitPick(current);
        pick.checkRow(0);
        ClassicWardrobe.Binding reloaded = (ClassicWardrobe.Binding) p.catalog.loadSelected(p.store);
        check(pick.save(reloaded) == null && pick.save(current) == null, "Reused an old owner");
        ClassicWardrobe.OutfitPick cancel = new ClassicWardrobe.OutfitPick(current);
        cancel.checkRow(0);
        cancel.cancel();
        check(cancel.save(current) == null && p.store.writes == 0 && p.worker.isEmpty(),
                "Cancelled outfit touched the selection");
    }

    @Test public void interleavedRowsWithDuplicateLabelsPreserveExactCardIdentity() throws Exception {
        ClassicWardrobe.Choice a = new ClassicWardrobe.Choice(A, "Same", "First", null, 10, () -> prepared(A));
        ClassicWardrobe.Choice b = new ClassicWardrobe.Choice(B, "Same", "Second", null, 10, () -> prepared(B));
        ClassicWardrobe.Choice c = new ClassicWardrobe.Choice(C, "Same", "Second", null, 20, () -> prepared(C));
        ClassicWardrobe catalog = new ClassicWardrobe("r2", Arrays.asList(a, c, b), B);
        ClassicWardrobe.Binding owner = (ClassicWardrobe.Binding) catalog.loadSelected(new Store());
        ClassicWardrobe.OutfitPick pick = new ClassicWardrobe.OutfitPick(owner);
        check(pick.size() == 2 && pick.card(0).coverRes == 10 && pick.card(1).coverRes == 20,
                "Labels or colors replaced exact outfit covers");
        pick.checkRow(1);
        check(pick.save(owner) == c, "Duplicate name obscured the other outfit");
        ClassicWardrobe.Choice conflict =
                new ClassicWardrobe.Choice(B, "Same", "Second", null, 20, () -> prepared(B));
        try {
            new ClassicWardrobe("r2", Arrays.asList(a, conflict), A);
            throw new AssertionError("A color replaced its outfit's cover");
        } catch (IllegalArgumentException expected) {
            // Inconsistent per-outfit presentation is not an ordered source catalog.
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

    @Test public void explicitCurrentColorReselectionStillRequiresItsOwnFirstFrame() {
        Probe p = new Probe();
        check(p.initial.wardrobe().catalog.option(A) == p.a
                && p.a.swatchArgb == 0x7f123456 && p.b.swatchArgb == null,
                "Reviewed presentation metadata was not retained on its exact row");
        check(p.trial(p.a) == null && p.deadline.pending == null,
                "Ordinary selection no longer ignores the current color");
        p.state.selectFromColorSheet(p.initial, p.a, p.results::add, p.deadline, () -> p.aborts++);
        p.flush();
        ClassicReadiness.Trial sameColor = p.results.get(p.results.size() - 1);
        check(sameColor != null && p.store.writes == 0 && p.state.current() == p.initial,
                "Checked row selection changed the committed state before its frame");
        check(p.state.commit(sameColor, () -> false) == null && p.store.writes == 0,
                "Reselecting the current color bypassed the first-frame owner");
        ClassicReadiness.Snapshot next = p.state.commit(sameColor, () -> true);
        check(next != null && next != p.initial && next.wardrobe().appearance().equals(A)
                && p.store.writes == 1 && "r2:servant:coat:amber".equals(p.store.record),
                "A qualified current color reselection did not use the exact existing transaction");
    }

    @Test public void explicitCurrentReselectionCannotBorrowAnotherRowOrOldGeneration() {
        Probe p = new Probe();
        ClassicWardrobe.Choice foreign = new ClassicWardrobe.Choice(A, "Counterfeit", "Amber",
                () -> { throw new AssertionError("Foreign row loader ran"); });
        p.state.selectFromColorSheet(p.initial, foreign, p.results::add, p.deadline, () -> p.aborts++);
        p.flush();
        check(p.results.size() == 1 && p.results.get(0) == null && p.store.writes == 0,
                "Current look accepted a different row");
        ClassicReadiness.Snapshot next = p.state.commit(p.trial(p.b), () -> true);
        check(next != null, "Could not establish newer current generation");
        p.state.selectFromColorSheet(p.initial, p.a, p.results::add, p.deadline, () -> p.aborts++);
        p.flush();
        check(p.results.size() == 3 && p.results.get(2) == null && p.state.current() == next
                && p.store.writes == 1 && p.deadline.pending == null,
                "Old dialog's current-row click disturbed newer generation");
    }

    @Test public void forgedCheckedRowCannotRetireAnActiveLegitimateTrial() {
        Probe p = new Probe();
        p.state.selectFromColorSheet(p.initial, p.a, p.results::add, p.deadline, () -> p.aborts++);
        p.worker.remove().run(); // Genuine trial staged; result is queued to the owner thread.
        Runnable originalDeadline = p.deadline.pending;
        int clockReads = p.deadline.clockReads;
        ClassicWardrobe.Choice forged = new ClassicWardrobe.Choice(A, "Coat", "Amber",
                p.a.swatchArgb, () -> { throw new AssertionError("Counterfeit loader ran"); });
        p.state.selectFromColorSheet(p.initial, forged, p.results::add, p.deadline, () -> p.aborts++);
        check(p.deadline.pending == originalDeadline && p.deadline.clockReads == clockReads
                        && p.worker.isEmpty(),
                "A forged same-look object replaced the genuine trial or armed a new deadline");
        p.flush();
        check(p.results.size() == 2 && p.results.get(0) != null && p.results.get(1) == null
                && p.aborts == 0 && p.store.writes == 0 && p.state.current() == p.initial,
                "Counterfeit choice aborted, loaded or changed the genuine staged result");
        check(p.state.commit(p.results.get(0), () -> true) != null && p.store.writes == 1
                && "r2:servant:coat:amber".equals(p.store.record),
                "The legitimate active owner could not finish after a rejected request");
    }

    @Test public void genuineSecondColorSheetChoiceStillSupersedesItsOwnActiveTrial() {
        Probe p = new Probe();
        p.state.selectFromColorSheet(p.initial, p.a, p.results::add, p.deadline, () -> p.aborts++);
        p.worker.remove().run();
        Runnable firstDeadline = p.deadline.pending;
        p.state.selectFromColorSheet(p.initial, p.b, p.results::add, p.deadline, () -> p.aborts++);
        check(p.deadline.pending != null && p.deadline.pending != firstDeadline,
                "An eligible second choice did not replace the original deadline");
        p.flush();
        check(p.results.size() == 1 && p.results.get(0) != null
                && B.equals(p.results.get(0).prepared().appearance()) && p.aborts == 1
                && p.store.writes == 0 && p.state.current() == p.initial,
                "Legitimate replacement did not supersede exactly the first trial");
        check(p.state.commit(p.results.get(0), () -> true) != null && p.store.writes == 1
                && "r2:servant:coat:rose".equals(p.store.record),
                "Replacement could not finish through its own first frame");
    }

    @Test public void supersededTrialAfterElapsedDeadlineIsNotADeadlineAbort() {
        Probe p = new Probe();
        ClassicReadiness.Trial superseded = p.trial(p.b);
        p.deadline.time += ClassicReadiness.WARDROBE_TIMEOUT_MS;
        check(superseded.expired(), "Fixture did not outlive its original deadline");
        ClassicReadiness.Trial replacement = p.trial(p.c);
        check(!superseded.abortedForDeadline() && p.aborts == 1 && p.store.writes == 0,
                "Supersession was mislabeled as timeout simply because time elapsed");
        p.deadline.expire();
        p.flush();
        check(replacement.abortedForDeadline() && p.aborts == 2 && p.store.writes == 0,
                "The replacement's real deadline was not recorded or wrote a selection");
    }

    @Test public void malformedAndStaleColorRequestsCannotExtendAnActiveTrialDeadline() {
        Probe p = new Probe();
        ClassicReadiness.Snapshot next = p.state.commit(p.trial(p.b), () -> true);
        check(next != null, "Could not establish the new owner generation");
        p.state.selectFromColorSheet(next, p.c, p.results::add, p.deadline, () -> p.aborts++);
        Runnable originalDeadline = p.deadline.pending;
        int clockReads = p.deadline.clockReads;
        p.state.selectFromColorSheet(p.initial, p.a, p.results::add, p.deadline, () -> p.aborts++);
        p.state.selectFromColorSheet(next, null, p.results::add, p.deadline, () -> p.aborts++);
        ClassicReadiness.Request unowned = p.state.selectFromColorSheet(null, p.a,
                p.results::add, p.deadline, () -> p.aborts++);
        unowned.cancel();
        check(p.deadline.pending == originalDeadline && p.deadline.clockReads == clockReads
                        && p.worker.size() == 1,
                "Malformed or stale requests touched the active clock or worker");
        p.deadline.expire();
        p.flush();
        check(p.results.size() == 3 && p.results.get(1) == null && p.results.get(2) == null
                && p.aborts == 1 && p.deadline.pending == null
                && p.state.current() == next && p.store.writes == 1,
                "A rejected request published data, sent a canceled callback, or delayed the real timeout");
    }

    @Test public void cancelledOrSupersededLoadingCannotPublishOrPersist() {
        Probe p = new Probe();
        ClassicReadiness.Request older = p.select(p.b);
        p.worker.remove().run();
        p.select(p.c);
        older.cancel();
        p.flush();
        check(p.aborts == 1 && p.results.size() == 1 && C.equals(p.results.get(0).prepared().appearance()),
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
        separate.select(first, broken.inOrder.get(1), result -> check(result == null, "Wrong model admitted"),
                p.deadline, () -> {});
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
                trial -> check(trial == null, "Compatible model used different voice language"), p.deadline, () -> {});
        p.flush();
        check(owner.current() == before && p.store.writes == 0, "Changed voice profile altered selection");
    }

    @Test public void deadlineBeforeEndOfLoadDropsQueuedResultAndAllowsAnotherSelection() {
        Probe p = new Probe();
        p.select(p.b);
        p.worker.remove().run(); // Its successful result is queued to UI before the deadline.
        p.deadline.expire(); // The Home still has not settled and no candidate exists.
        p.flush();
        check(p.results.isEmpty() && p.aborts == 1 && p.store.writes == 0 && p.state.current() == p.initial,
                "Timed-out loading changed or locked the current selection");
        check(p.state.commit(p.trial(p.c), () -> true) != null && p.store.record.endsWith(":robe:rose"),
                "Another selection after timeout did not succeed");
    }

    @Test public void deadlineAfterLoadRejectsLateFrameEvenIfUiDeadlineDeliveryWasDelayed() {
        Probe p = new Probe();
        ClassicReadiness.Trial waiting = p.trial(p.b);
        Runnable staleExpiry = p.deadline.pending;
        p.deadline.time += ClassicReadiness.WARDROBE_TIMEOUT_MS;
        check(p.state.commit(waiting, () -> true) == null && p.state.current() == p.initial
                && p.store.writes == 0, "First-swap notification ignored elapsed timeout");
        p.flush();
        check(waiting.abortedForDeadline() && p.aborts == 1, "Elapsed first swap did not record one deadline abort");
        ClassicReadiness.Trial replacement = p.trial(p.c);
        staleExpiry.run();
        p.flush();
        check(p.state.commit(replacement, () -> true) != null && p.aborts == 1,
                "Late timeout tore down a newer trial");
    }

    @Test public void timeoutKeepsPriorDurableOutfitAndTheCurrentPreparedAttachment() throws Exception {
        Probe p = new Probe();
        ClassicReadiness.Snapshot previous = p.state.commit(p.trial(p.b), () -> true);
        check(previous != null && p.store.writes == 1, "Could not establish a last valid saved color");
        ClassicReadiness.Trial candidate = p.trial(p.c);
        p.deadline.expire();
        p.flush();
        check(p.state.commit(candidate, () -> true) == null
                && p.state.current() == previous && p.store.writes == 1
                && p.catalog.loadSelected(p.store).appearance().equals(B),
                "Timed-out first window lost the previous in-process or cold selection");
    }

    @Test public void noScheduledDeadlineCannotCreateAnUnboundedTrial() {
        Probe p = new Probe();
        p.deadline.canSchedule = false;
        p.select(p.b);
        p.flush();
        check(p.aborts == 1 && p.results.isEmpty() && p.store.writes == 0 && p.state.current() == p.initial,
                "Trial ran without a deadline");
    }

    @Test public void sealedWindowHasNoConcurrentLateDrawOrCommandFailureDuringAtomicCommit() {
        Probe p = new Probe();
        ClassicReadiness.Trial selection = p.trial(p.b);
        ArrayDeque<Runnable> draws = new ArrayDeque<>();
        ArrayDeque<Runnable> next = new ArrayDeque<>();
        ClassicRenderLoop gl = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
            @Override public void post(Runnable work) { draws.add(work); }
            @Override public long nowMillis() { return 0; }
            @Override public void nextFrame(Runnable work, long delayMillis) { next.add(work); }
        }, p.ui::add);
        ClassicPerformer.Presentation target = new ClassicPerformer.Presentation((owner, visible) -> {});
        int[] calls = {0};
        gl.start(target, new ClassicRenderLoop.Scene() {
            @Override public void open() {}
            @Override public void idle() { throw new IllegalStateException("Would invalidate the trial"); }
            @Override public void body(String key, int in, int out, long start) {}
            @Override public void lip(String key, long start) {}
            @Override public ClassicFrame draw() {
                if (++calls[0] > 1) throw new IllegalStateException("Later draw failed");
                return null;
            }
            @Override public void close() {}
        }, scene -> {}, current -> p.state.failed(p.initial), true);
        draws.remove().run();
        p.flush();
        BooleanSupplier exactWindow = target.lease();
        p.store.duringWrite = () -> {
            // Emulate an arriving late GL command and the scheduler trying to deliver another draw
            // while the durable write is in progress. Neither may enter the sealed renderer.
            gl.command(target, ClassicRenderLoop.Scene::idle);
            while (!draws.isEmpty()) draws.remove().run();
            while (!next.isEmpty()) next.remove().run();
            check(exactWindow.getAsBoolean() && calls[0] == 1, "Commit window was not sealed");
        };
        check(p.state.commit(selection, exactWindow) != null && p.store.record.endsWith(":coat:rose"),
                "Sealed valid selection did not persist");
        check(gl.accept(target, exactWindow), "Accepted run could not resume");
        draws.remove().run(); // The second draw may fail only after acceptance.
        p.flush();
        check(!exactWindow.getAsBoolean() && p.state.current().ready, "Stale failure replaced accepted snapshot");
    }

    @Test public void blankOrUnreadableHeldFrameKeepsThePreviousCommittedAppearance() {
        heldFrameCase(0, false);
        heldFrameCase(1, true);
    }

    @Test public void alphaOneHeldFrameCanSettleOnceAndRegularDrawsDoNotReadBack() {
        heldFrameCase(1, false);
    }

    private static void heldFrameCase(int alpha, boolean readFails) {
        Probe p = new Probe();
        ClassicReadiness.Snapshot saved = p.state.commit(p.trial(p.b), () -> true);
        check(saved != null && p.store.writes == 1, "previous committed color unavailable");
        ClassicReadiness.Trial candidate = p.trial(p.c);
        ArrayDeque<Runnable> drawWork = new ArrayDeque<>();
        ArrayDeque<Runnable> frames = new ArrayDeque<>();
        ClassicRenderLoop loop = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
            @Override public void post(Runnable work) { drawWork.add(work); }
            @Override public long nowMillis() { return 0; }
            @Override public void nextFrame(Runnable work, long delayMillis) { frames.add(work); }
        }, p.ui::add);
        ClassicPerformer.Presentation target = new ClassicPerformer.Presentation((owner, visible) -> {});
        int[] pack = {8}, reads = {0}, clears = {0}, swaps = {0}, failures = {0};
        boolean[] held = {true};
        List<String> operations = new ArrayList<>();
        ClassicHeldFrame.Buffer buffer = new ClassicHeldFrame.Buffer() {
            private boolean error;

            @Override public boolean hasError() {
                operations.add("error");
                boolean observed = error;
                error = false;
                return observed;
            }

            @Override public int alphaBits() { operations.add("alpha"); return 8; }
            @Override public int packAlignment() { operations.add("get pack"); return pack[0]; }
            @Override public void packAlignment(int alignment) {
                operations.add("pack " + alignment);
                pack[0] = alignment;
            }

            @Override public void readRgba(int x, int y, int columns, int rows, ByteBuffer bytes) {
                check(x == 0 && y == 0 && columns == 1 && rows == 1 && bytes.limit() == 4
                                && pack[0] == 1,
                        "The held trial did not read the exact RGBA pixel with tight packing");
                operations.add("read");
                reads[0]++;
                bytes.put(0, (byte) 255); // Hidden RGB is not proof of coverage.
                bytes.put(3, (byte) alpha);
                error = readFails;
            }

            @Override public void clearTransparent() {
                check(pack[0] == 8, "Mask ran before restoring pack alignment");
                operations.add("clear");
                clears[0]++;
            }
        };
        loop.start(target, new ClassicRenderLoop.Scene() {
            @Override public void open() {}
            @Override public void idle() {}
            @Override public void body(String key, int fadeIn, int fadeOut, long start) {}
            @Override public void lip(String key, long start) {}
            @Override public ClassicFrame draw() {
                if (held[0]) ClassicHeldFrame.mask(buffer, 1, 1, 1, 1);
                swaps[0]++;
                return null;
            }
            @Override public void close() {}
        }, scene -> {}, current -> {
            check(current.getAsBoolean(), "failure was not attributed to the exact pending window");
            failures[0]++;
            candidate.cancel();
        }, true);
        drawWork.remove().run();
        p.flush();
        List<String> expectedOperations = new ArrayList<>(Arrays.asList(
                "error", "alpha", "error", "get pack", "error", "pack 1", "error",
                "read", "error", "pack 8"));
        if (!readFails) expectedOperations.add("error");
        if (!readFails && alpha != 0) Collections.addAll(expectedOperations, "clear", "error");
        check(operations.equals(expectedOperations), "Held framebuffer sequence changed: " + operations);
        check(reads[0] == 1 && pack[0] == 8 && frames.isEmpty(),
                "held frame read more than once, lost pack state or scheduled another draw");
        check(p.store.writes == 1 && p.state.current() == saved
                        && "r2:servant:coat:rose".equals(p.store.record),
                "a candidate wrote or retired the previous committed selection before admission");
        BooleanSupplier presented = target.lease();
        if (alpha == 0 || readFails) {
            check(failures[0] == 1 && clears[0] == 0 && swaps[0] == 0 && !presented.getAsBoolean()
                            && p.state.commit(candidate, presented) == null,
                    "blank or failed read published an eligible receipt or attempted a swap");
        } else {
            check(failures[0] == 0 && clears[0] == 1 && swaps[0] == 1 && presented.getAsBoolean(),
                    "one alpha unit did not reach the existing held receipt");
            check(p.state.commit(candidate, presented) != null && p.store.writes == 2
                            && "r2:servant:robe:rose".equals(p.store.record),
                    "valid held receipt did not settle the existing transaction");
            held[0] = false;
            check(loop.accept(target, presented), "accepted candidate could not enter regular drawing");
            drawWork.remove().run();
            p.flush();
            check(swaps[0] == 2 && reads[0] == 1 && clears[0] == 1 && frames.size() == 1
                            && operations.equals(expectedOperations),
                    "regular frame repeated the held coverage diagnostic");
        }
    }

    private static final class RosterProbe {
        final Probe p = new Probe();
        final ClassicVoiceProfile foreign = new ClassicVoiceProfile("ja", 5, "name");
        final ClassicAppearance d = new ClassicAppearance("guest", "coat", "rose");
        final ClassicAppearance e = new ClassicAppearance("guest", "robe", "rose");
        boolean unavailable;
        int loads;
        final ClassicWardrobe.Choice first = new ClassicWardrobe.Choice(d, "Coat", "Rose", () -> {
            loads++;
            if (unavailable) throw new IOException("unavailable");
            return prepared(d, foreign);
        });
        final ClassicWardrobe.Choice second = new ClassicWardrobe.Choice(e, "Robe", "Rose",
                () -> prepared(e, foreign));
        final ClassicWardrobe other = new ClassicWardrobe("r3", Arrays.asList(first, second), d);
        final ClassicWardrobe.Role home = new ClassicWardrobe.Role("One", p.catalog);
        final ClassicWardrobe.Role guest = new ClassicWardrobe.Role("Two", other);
        final ClassicWardrobe.Roster roster = new ClassicWardrobe.Roster(Arrays.asList(home, guest));
        ClassicReadiness.State state = new ClassicReadiness.State(p.worker::add, p.ui::add);
        final List<ClassicReadiness.Trial> trials = new ArrayList<>();

        void open(ClassicWardrobe.Store store) {
            state = new ClassicReadiness.State(p.worker::add, p.ui::add);
            state.prepare(() -> roster.loadSelected(store), ignored -> {});
            p.flush();
        }

        ClassicReadiness.Request change(ClassicWardrobe.Role target) {
            return state.switchRole(state.current(), target, trials::add, p.deadline, () -> p.aborts++);
        }

        ClassicReadiness.Trial switchTo(ClassicWardrobe.Role target) {
            change(target);
            p.flush();
            return trials.get(trials.size() - 1);
        }

        void wear(ClassicWardrobe.Choice option) {
            state.selectFromColorSheet(state.current(), option, trials::add, p.deadline, () -> p.aborts++);
            p.flush();
            check(state.commit(trials.get(trials.size() - 1), () -> true) != null, "Color not committed");
        }
    }

    @Test public void assistantSwitchRestoresBothPrivateLooksAndProfilesAcrossRealColdReads() throws Exception {
        RosterProbe r = new RosterProbe();
        Path root = Files.createTempDirectory("role-test");
        Path path = root.resolve("selection");
        try {
            ClassicSelectionStore store = new ClassicSelectionStore(path);
            store.replace(null, "r2:servant:coat:rose");
            r.open(store);
            check(r.state.current().prepared.appearance().equals(B) && r.loads == 0, "Legacy or eager load");
            check(r.switchTo(r.home) == null && r.switchTo(
                    new ClassicWardrobe.Role("Two", r.other)) == null, "Active or foreign role");
            ClassicReadiness.Trial change = r.switchTo(r.guest);
            check(r.loads == 1 && change.prepared().voiceProfile().equals(r.foreign)
                    && change.prepared().appearance().equals(r.d), "Not the target's own default and profile");
            check(r.state.commit(change, () -> false) == null && store.read().equals("r2:servant:coat:rose"),
                    "Staging leaked before presentation");
            check(r.state.commit(change, () -> true) != null, "No first frame");
            r.wear(r.second);
            r.open(new ClassicSelectionStore(path));
            check(r.state.current().prepared.appearance().equals(r.e), "Selected role did not reopen");
            check(r.state.commit(r.switchTo(r.home), () -> true).prepared.appearance().equals(B)
                    && !r.state.current().prepared.voiceProfile().equals(r.foreign), "Wrong return color/profile");
            r.wear(r.p.c);
            r.open(new ClassicSelectionStore(path));
            check(r.state.current().prepared.appearance().equals(C), "Wrong source restored");
            check(r.state.commit(r.switchTo(r.guest), () -> true).prepared.appearance().equals(r.e),
                    "Forgot inactive outfit");
            check(r.loads == 1, "Reloaded target default instead of last committed look");
        } finally {
            Files.deleteIfExists(path);
            Files.delete(root);
        }
    }

    @Test public void assistantSwitchCannotCrossBindingsOrDisplaceLiveTrialsWithStaleEvents() {
        RosterProbe r = new RosterProbe();
        r.open(r.p.store);
        ClassicReadiness.Snapshot before = r.state.current();
        r.change(r.guest).cancel();
        r.p.flush();
        check(r.loads == 0 && r.trials.isEmpty(), "Cancelled role opened");
        r.change(r.guest);
        r.p.deadline.expire();
        r.p.flush();
        check(r.p.aborts == 1 && r.trials.isEmpty(), "Expired role opened");
        r.unavailable = true;
        check(r.switchTo(r.guest) == null && before == r.state.current(), "Missing target displaced active");
        r.unavailable = false;
        ClassicReadiness.Trial live = r.switchTo(r.guest);
        r.state.selectFromColorSheet(before, r.first, r.trials::add, r.p.deadline, () -> r.p.aborts++);
        r.p.flush();
        check(r.trials.get(r.trials.size() - 1) == null, "Role passed the color-sheet boundary");
        check(r.switchTo(r.home) == null && r.p.aborts == 1, "Active row retired the live trial");
        r.p.store.reject = true;
        check(r.state.commit(live, () -> true) == null && r.state.current() == before
                && r.p.store.writes == 0, "Write failure displaced active");
        r.p.store.reject = false;
        ClassicReadiness.Trial next = r.switchTo(r.guest);
        r.p.store.record = "r2:servant:coat:rose";
        check(r.state.commit(next, () -> true) == null && r.state.current() == before
                && r.p.store.writes == 0, "Stale file overwritten");
        r.open(r.p.store);
        ClassicReadiness.Trial admitted = r.switchTo(r.guest);
        check(r.state.commit(admitted, () -> true) != null, "Retry did not switch");
        r.state.switchRole(before, r.guest, r.trials::add, r.p.deadline, () -> r.p.aborts++);
        r.p.flush();
        check(r.trials.get(r.trials.size() - 1) == null && r.p.store.writes == 1, "Old owner reused");
    }

    @Test public void roleRosterRejectsDuplicatesMalformedRowsAndUnavailableActiveChoices() {
        RosterProbe r = new RosterProbe();
        try {
            new ClassicWardrobe.Roster(Arrays.asList(r.home, new ClassicWardrobe.Role("Twin", r.p.catalog)));
            throw new AssertionError("Duplicate identity accepted");
        } catch (IllegalArgumentException expected) {
            check(r.loads == 0, "Loaded media on invalid roster");
        }
        for (String bad : Arrays.asList("r3:guest:missing:rose\nr2:servant:coat:rose",
                "r4:guest:robe:rose\nr2:servant:coat:rose", "r3:stranger:robe:rose\nr2:servant:coat:rose",
                "r2:servant:coat:rose\nr2:servant:robe:rose", "r2:servant:coat:rose\n",
                "r2:servant:coat:rose\nr3:guest:../coat:rose",
                "r2:servant:coat:rose\nr3:stranger:coat:rose\nr4:stranger:robe:rose")) {
            r.p.store.record = bad;
            r.open(r.p.store);
            check(!r.state.current().ready && bad.equals(r.p.store.record) && r.p.store.writes == 0,
                    "Malformed history or unavailable active row did not fail closed: " + bad);
        }
    }

    @Test public void unavailableInactiveChoicesDoNotBlockTheCurrentBindingOrDisappearOnCommit() {
        for (String dormant : Arrays.asList("r3:guest:missing:rose", "r4:guest:robe:rose",
                "r3:stranger:robe:rose")) {
            RosterProbe r = new RosterProbe();
            String original = "r2:servant:coat:rose\n" + dormant;
            r.p.store.record = original;
            r.open(r.p.store);
            ClassicReadiness.Snapshot approved = r.state.current();
            check(approved.ready && B.equals(approved.prepared.appearance())
                            && r.loads == 0 && r.p.store.writes == 0 && original.equals(r.p.store.record),
                    "Dormant row blocked or changed the exact approved current binding: " + dormant);
            r.state.select(approved, r.p.c, r.trials::add, r.p.deadline, () -> r.p.aborts++);
            r.p.flush();
            ClassicReadiness.Trial trial = r.trials.get(0);
            check(trial != null && r.state.commit(trial, () -> false) == null
                            && r.p.store.writes == 0 && original.equals(r.p.store.record),
                    "Unpresented change wrote the record");
            check(r.state.commit(trial, () -> true) != null && r.p.store.writes == 1
                            && ("r2:servant:robe:rose\n" + dormant).equals(r.p.store.record),
                    "An unrelated committed change lost the dormant preference");
            r.open(r.p.store);
            check(r.state.current().ready && C.equals(r.state.current().prepared.appearance())
                            && r.loads == 0 && r.p.store.writes == 1,
                    "Cold reopen changed the committed binding or eagerly loaded a dormant role");
        }
    }

    private static final class Voices {
        final ClassicVoiceProfile base = new ClassicVoiceProfile("zh", 1, "默认称呼");
        final ClassicVoiceProfile other = new ClassicVoiceProfile("ja", 1, "默认称呼");
        final ClassicVoiceProfile named = new ClassicVoiceProfile("ja", 1, "Test");
        final ClassicVoiceProfile upper = new ClassicVoiceProfile("ja", 2, "默认称呼");
        final ClassicWardrobe.Voice zh = voice("one", "Chinese", "First", base);
        final ClassicWardrobe.Voice ja = voice("two", "Japanese", "First", other);
        final ClassicWardrobe.Voice level = voice("three", "Japanese", "Second", upper);
        final ClassicWardrobe.Voice name = voice("four", "Japanese", "First", named);
        final ClassicWardrobe.Role role = new ClassicWardrobe.Role("One", Arrays.asList(zh, level, ja, name));
        final RosterProbe r = new RosterProbe();
        final ClassicWardrobe.Roster roster = new ClassicWardrobe.Roster(Arrays.asList(role, r.guest));
        boolean wrong;
        int loads;

        ClassicWardrobe.Voice voice(String id, String language, String label, ClassicVoiceProfile profile) {
            List<ClassicWardrobe.Choice> choices = new ArrayList<>();
            for (ClassicAppearance look : Arrays.asList(A, B)) {
                choices.add(new ClassicWardrobe.Choice(look, "Coat", look.color, () -> {
                    loads++;
                    return prepared(look, wrong ? base : profile);
                }));
            }
            return new ClassicWardrobe.Voice(id, language, label, profile, new ClassicWardrobe("r2", choices, A));
        }

        void open(ClassicWardrobe.Store store) {
            r.state = new ClassicReadiness.State(r.p.worker::add, r.p.ui::add);
            r.state.prepare(() -> roster.loadSelected(store), ignored -> {});
            r.p.flush();
        }

        ClassicReadiness.Trial trial(ClassicWardrobe.Voice next) {
            r.state.switchVoice(r.state.current(), next, r.trials::add, r.p.deadline, () -> r.p.aborts++);
            r.p.flush();
            return r.trials.get(r.trials.size() - 1);
        }

        ClassicWardrobe.Binding current() { return r.state.current().wardrobe(); }

        void change(ClassicWardrobe.Voice next) {
            check(r.state.commit(trial(next), () -> true) != null, "Rejected valid package");
        }
    }

    @Test public void languageLevelAndNameAreIndependentAndColdRestoreEachAssistant() throws Exception {
        Voices v = new Voices();
        Path root = Files.createTempDirectory("voice-test");
        Path file = root.resolve("record");
        try {
            ClassicSelectionStore store = new ClassicSelectionStore(file);
            store.replace(null, "r2:servant:coat:rose");
            v.open(store);
            check(v.loads == 1 && v.current().appearance().equals(B), "Legacy row or eager package load");
            check(v.current().voices(ClassicWardrobeEntry.Row.LANGUAGE).equals(Arrays.asList(v.zh, v.ja)),
                    "Language escaped the current level");
            check(v.trial(v.level) == null && v.trial(v.name) == null && v.trial(v.zh) == null
                    && v.loads == 1, "Skipped an axis or reloaded current");
            ClassicReadiness.Trial trial = v.trial(v.ja);
            check(trial != null && v.r.state.commit(trial, () -> false) == null
                    && store.read().equals("r2:servant:coat:rose"), "Before first frame");
            check(v.r.state.commit(trial, () -> true) != null && v.current().appearance().equals(B)
                    && v.current().voiceProfile().equals(v.other), "Lost the color or wrong voice");
            check(v.current().voices(ClassicWardrobeEntry.Row.LEVEL).equals(Arrays.asList(v.ja, v.level)),
                    "Level order is not numeric");
            v.change(v.level);
            check(v.trial(v.name) == null, "Nickname changed the level");
            v.change(v.ja);
            v.change(v.name);
            check(v.current().voices(ClassicWardrobeEntry.Row.LEVEL).isEmpty()
                    && v.current().voices(ClassicWardrobeEntry.Row.LANGUAGE).isEmpty()
                    && v.current().voices(ClassicWardrobeEntry.Row.SALUTATION).equals(Arrays.asList(v.ja, v.name))
                    && v.trial(v.zh) == null && v.trial(v.level) == null, "Named voice bypassed lock");
            v.r.wear(v.name.catalog.option(A));
            check(v.r.state.commit(v.r.switchTo(v.r.guest), () -> true) != null, "Guest not selected");
            v.open(new ClassicSelectionStore(file));
            check(v.current().active == v.r.guest, "Forgot guest");
            check(v.r.state.commit(v.r.switchTo(v.role), () -> true) != null, "Cannot restore owner");
            v.open(new ClassicSelectionStore(file));
            check(v.current().voiceProfile().equals(v.named) && v.current().appearance().equals(A),
                    "Lost per-role nickname or look");
            v.change(v.ja);
            v.change(v.zh);
            check(v.current().voiceProfile().equals(v.base), "Default not restored");
        } finally {
            Files.deleteIfExists(file);
            Files.deleteIfExists(root);
        }
    }

    @Test public void currentLabelsFollowOnlyTheCommittedRoleAndNotItsAlternativeRows() throws Exception {
        Voices v = new Voices();
        Store store = v.r.p.store;
        v.open(store);
        ClassicReadiness.Trial trial = v.trial(v.ja);
        check(v.r.state.commit(trial, () -> false) == null, "Trial committed early");
        check("One".equals(v.current().currentLabel(Row.ASSISTANT))
                && "Coat".equals(v.current().currentLabel(Row.OUTFIT))
                && "amber".equals(v.current().currentLabel(Row.COLOR))
                && "Chinese".equals(v.current().currentLabel(Row.LANGUAGE))
                && "First".equals(v.current().currentLabel(Row.LEVEL))
                && "默认称呼".equals(v.current().currentLabel(Row.SALUTATION))
                && store.writes == 0, "Trial leaked or read changed selection");
        check(v.r.state.commit(trial, () -> true) != null, "Failed first frame");
        v.change(v.name);
        v.r.wear(v.name.catalog.option(B));
        v.open(store);
        int loads = v.loads;
        check(v.current().voices(Row.LANGUAGE).isEmpty() && v.current().voices(Row.LEVEL).isEmpty()
                && "Japanese".equals(v.current().currentLabel(Row.LANGUAGE))
                && "First".equals(v.current().currentLabel(Row.LEVEL))
                && "Test".equals(v.current().currentLabel(Row.SALUTATION))
                && "rose".equals(v.current().currentLabel(Row.COLOR))
                && v.loads == loads, "Filtered list hid current package or reloaded media");
        check(v.r.state.commit(v.r.switchTo(v.r.guest), () -> true) != null, "Guest unavailable");
        check("Two".equals(v.current().currentLabel(Row.ASSISTANT))
                && "Rose".equals(v.current().currentLabel(Row.COLOR))
                && v.current().currentLabel(Row.LANGUAGE) == null
                && v.current().currentLabel(Row.LEVEL) == null
                && v.current().currentLabel(Row.SALUTATION) == null, "Guessed labels on unnamed profile");
    }

    @Test public void failedOrForeignVoiceCannotReplaceTheExactLiveTrial() throws Exception {
        Voices v = new Voices();
        Store store = v.r.p.store;
        v.open(store);
        v.wrong = true;
        check(v.trial(v.ja) == null && store.record == null, "Accepted substituted loader");
        v.wrong = false;
        ClassicReadiness.Trial live = v.trial(v.ja);
        check(v.trial(new Voices().ja) == null && v.r.p.aborts == 0, "Foreign voice retired the live trial");
        store.reject = true;
        check(v.r.state.commit(live, () -> true) == null && store.record == null
                && v.current().voiceProfile().equals(v.base), "Rejected write replaced the live package");
        store.reject = false;
        v.change(v.ja);
        v.wrong = true;
        try {
            v.roster.loadSelected(store);
            throw new AssertionError("Cold loader substituted another package");
        } catch (IOException expected) {
            check(v.current().voiceProfile().equals(v.other), "Live package changed");
        }
        store.record = "r2:servant:coat:amber:unknown";
        try {
            v.roster.loadSelected(store);
            throw new AssertionError("Unknown voice fell back to default");
        } catch (IOException expected) {
            check(store.writes == 1, "Repaired a missing package without consent");
        }
    }

    @Test public void packageRosterRejectsAmbiguityAndDoesNotSwitchTheLookToFillAGap() throws Exception {
        Voices v = new Voices();
        ClassicWardrobe limited = new ClassicWardrobe("r2", Collections.singletonList(
                new ClassicWardrobe.Choice(A, "Coat", "Amber", () -> prepared(A, v.other))), A);
        ClassicWardrobe.Voice partial = new ClassicWardrobe.Voice("two", "Japanese", "First", v.other, limited);
        ClassicWardrobe.Role role = new ClassicWardrobe.Role("One", Arrays.asList(v.zh, partial));
        Store store = new Store();
        store.record = "r2:servant:coat:rose";
        ClassicWardrobe.Binding binding = new ClassicWardrobe.Roster(Collections.singletonList(role))
                .loadSelected(store);
        check(binding.voices(ClassicWardrobeEntry.Row.LANGUAGE).equals(Collections.singletonList(v.zh))
                && !binding.canUseVoice(partial), "Incomplete package reset the active color");
        for (ClassicWardrobe.Voice invalid : Arrays.asList(
                v.voice("one", "Japanese", "First", v.other),
                v.voice("another", "Chinese", "First", v.base),
                new ClassicWardrobe.Voice("bad", "Japanese", "First", v.other, v.r.other),
                new ClassicWardrobe.Voice("bad", "Japanese", "First", v.other, v.zh.catalog))) {
            try {
                new ClassicWardrobe.Role("One", Arrays.asList(v.zh, invalid));
                throw new AssertionError("Accepted ambiguous or foreign voice");
            } catch (IllegalArgumentException expected) {
                check(store.writes == 0, "Invalid package caused a write");
            }
        }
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
            for (String malformed : Arrays.asList(a + "\n" + b, a + "\n", a + "\n../wrong:look",
                    a + ":", a + ":x:y", a + ":../bad", a + ":one\n" + b + ":two",
                    a + "\n" + "other:guest:robe:" + new String(new char[97]).replace((char) 0, 'x'))) {
                try {
                    store.replace(b, malformed);
                    throw new AssertionError("Malformed secondary record persisted");
                } catch (IOException expected) {
                    check(b.equals(store.read()), "Malformed replacement damaged prior selection");
                }
            }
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
