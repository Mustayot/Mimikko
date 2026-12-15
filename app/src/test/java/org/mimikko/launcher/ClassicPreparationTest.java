package org.mimikko.launcher;

import org.junit.Test;
import org.mimikko.launcher.companion.ClassicReadiness;
import org.mimikko.launcher.companion.PreparationReadinessFixture;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

import static org.junit.Assert.*;
import static org.mimikko.launcher.companion.PreparationReadinessFixture.Input.*;

public final class ClassicPreparationTest {
    private static ClassicPreparation source(PreparationReadinessFixture fixture) {
        return new ClassicPreparation(new ClassicPreparation.Backend() {
            @Override public ClassicReadiness.Snapshot current() { return fixture.current(); }
            @Override public ClassicReadiness.Request prepare(ClassicReadiness.Callback callback) {
                return fixture.prepare(callback);
            }
        });
    }

    private static Preparation page(Preparation.Source source, Runnable save, List<String> trace) {
        AtomicReference<Preparation> ref = new AtomicReference<>();
        Preparation page = new Preparation(source, save, () -> trace.add(ref.get().state().name()));
        ref.set(page);
        return page;
    }

    @Test public void dormantBuildKeepsMissingSynchronousAndDoesNotNeedContext() {
        assertFalse(ClassicReadiness.hasOriginalSource());
        assertSame(Preparation.MISSING, ClassicPreparation.forOwner(null));
        List<String> trace = new ArrayList<>();
        Preparation page = page(Preparation.MISSING, () -> fail("No readiness record"), trace);
        Preparation.MISSING.prepare(page);
        assertEquals(Arrays.asList("UNAVAILABLE"), trace);
    }

    @Test public void approvedBindingAdmitsExactlyOneVersionWriteThenIndependentEnterCheck() {
        PreparationReadinessFixture fixture = new PreparationReadinessFixture(CATALOG);
        ClassicPreparation source = source(fixture);
        AtomicInteger writes = new AtomicInteger();
        List<String> trace = new ArrayList<>();
        Preparation page = page(source, writes::incrementAndGet, trace);
        source.prepare(page);
        assertFalse(source.verified());
        assertEquals(0, writes.get());
        fixture.drain();
        assertEquals(Arrays.asList("PREPARING", "READY"), trace);
        assertTrue(source.verified());
        assertEquals(1, writes.get());
        assertEquals(1, fixture.loads());
        page.loaded();
        assertEquals(1, writes.get());

        fixture.failCurrent();
        assertFalse("Enter cannot trust a previous read or a saved version", source.verified());
        assertEquals(GuidePresenter.Entry.PREPARE,
                GuidePresenter.entry(true, Preparation.VERSION, source::verified));
        page.detach();
        Preparation retry = page(source, writes::incrementAndGet, trace);
        source.prepare(retry);
        fixture.drain();
        assertTrue(source.verified());
        assertEquals(2, writes.get());
        assertEquals(2, fixture.loads());
    }

    @Test public void missingInvalidAndNoncatalogSnapshotsCannotRecordReadiness() {
        for (PreparationReadinessFixture.Input input : Arrays.asList(ABSENT, BAD, UNQUALIFIED)) {
            PreparationReadinessFixture fixture = new PreparationReadinessFixture(input);
            ClassicPreparation source = source(fixture);
            Preparation page = page(source, () -> fail("Unqualified input"), new ArrayList<>());
            source.prepare(page);
            fixture.drain();
            assertEquals(input == BAD ? Preparation.State.ERROR : Preparation.State.UNAVAILABLE, page.state());
            assertFalse(source.verified());
            assertEquals(input == UNQUALIFIED, fixture.current().ready);
        }
    }

    @Test public void pauseCancelsOnlyOwnTicketAndRetryCanUseStillCurrentSharedBinding() {
        PreparationReadinessFixture fixture = new PreparationReadinessFixture(CATALOG);
        ClassicPreparation source = source(fixture);
        List<String> focus = new ArrayList<>();
        Preparation paused = page(source, () -> fail("Paused owner cannot record"), focus);
        AtomicInteger home = new AtomicInteger();
        source.prepare(paused);
        fixture.prepare(snapshot -> { if (snapshot.isPreparedOriginal()) home.incrementAndGet(); });
        paused.cancel(); // First Run's activity onPause delegates here.
        fixture.drain();
        assertEquals(Arrays.asList("PREPARING", "CANCELLED"), focus);
        assertEquals(1, fixture.loads());
        assertEquals(1, home.get());

        AtomicInteger writes = new AtomicInteger();
        Preparation retry = page(source, writes::incrementAndGet, focus);
        source.prepare(retry);
        fixture.drain();
        assertEquals(1, writes.get());
        assertEquals(1, fixture.loads());
        assertEquals(Preparation.State.READY, retry.state());
    }

    @Test public void recreatedOverlayAndOlderCallbackCannotWriteOrAuthorizeNewPage() {
        PreparationReadinessFixture fixture = new PreparationReadinessFixture(CATALOG);
        fixture.prepare(ignored -> {});
        fixture.drain();
        ClassicReadiness.Snapshot prior = fixture.current();
        fixture.failCurrent();
        List<ClassicReadiness.Callback> completions = new ArrayList<>();
        AtomicInteger cancelled = new AtomicInteger();
        ClassicPreparation source = new ClassicPreparation(new ClassicPreparation.Backend() {
            @Override public ClassicReadiness.Snapshot current() { return fixture.current(); }
            @Override public ClassicReadiness.Request prepare(ClassicReadiness.Callback callback) {
                completions.add(callback);
                return cancelled::incrementAndGet;
            }
        });
        Preparation priorPage = page(source, () -> fail("Disposed page"), new ArrayList<>());
        source.prepare(priorPage);
        priorPage.detach();
        Preparation next = page(source, () -> fail("Obsolete generation"), new ArrayList<>());
        source.prepare(next);
        completions.get(0).onResult(prior);
        assertEquals(Preparation.State.PREPARING, next.state());
        completions.get(1).onResult(prior);
        assertEquals(Preparation.State.CANCELLED, next.state());
        assertEquals(1, cancelled.get());
        assertFalse(source.verified());
    }

    @Test public void exitingFromFirstPaintCannotAcquireLateTicket() {
        ClassicPreparation source = new ClassicPreparation(new ClassicPreparation.Backend() {
            @Override public ClassicReadiness.Snapshot current() { throw new AssertionError("Detached"); }
            @Override public ClassicReadiness.Request prepare(ClassicReadiness.Callback callback) {
                throw new AssertionError("Detached before ticket creation");
            }
        });
        AtomicReference<Preparation> ref = new AtomicReference<>();
        Preparation page = new Preparation(source, () -> fail("Detached page"), () -> ref.get().detach());
        ref.set(page);
        source.prepare(page);
        assertEquals(Preparation.State.CANCELLED, page.state());
    }
}
