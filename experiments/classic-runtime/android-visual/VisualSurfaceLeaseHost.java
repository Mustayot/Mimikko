package org.mimikko.launcher.companion;

import java.io.IOException;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

/** Plain JVM controls for the disposable experiment, not Android presentation evidence. */
public final class VisualSurfaceLeaseHost {
    public static void main(String[] ignored) throws Exception {
        VisualSurfaceLease early = new VisualSurfaceLease();
        early.begin(10);
        early.updated();
        early.beforeSwap();
        check(!early.returnedOnUi() && !early.inspectable(true, 11), "ignore pre-swap callback");
        early.updated();
        check(!early.inspectable(true, 0) && !early.inspectable(true, 10),
                "queued Update is not itself a newly latched buffer");
        check(early.inspectable(true, 11), "later timestamp may latch without a second Update");
        check(!early.inspectable(false, 11), "a stale owner cannot capture after a queued Update");
        check(early.destroyed(), "Android can release after worker returns");

        VisualSurfaceLease reverse = new VisualSurfaceLease();
        reverse.begin(0);
        reverse.beforeSwap();
        reverse.updated();
        check(!reverse.inspectable(true, 126), "worker still owns EGL");
        check(!reverse.returnedOnUi() && reverse.inspectable(true, 126), "Update before return qualifies");

        VisualSurfaceLease lost = new VisualSurfaceLease();
        lost.begin(0);
        lost.beforeSwap();
        check(!lost.destroyed() && !lost.inspectable(true, 126), "retain destroyed surface during EGL run");
        lost.updated();
        check(lost.returnedOnUi() && !lost.returnedOnUi() && !lost.inspectable(true, 126),
                "release exactly once and never accept a detached update");

        int first = VisualSurfaceLease.COPY_START_A, second = VisualSurfaceLease.COPY_START_B;
        check(VisualSurfaceLease.copiedVisible(new int[] {0, 0}, new int[] {0, 0}) == 0,
                "both successful transparent copies are admitted");
        check(VisualSurfaceLease.copiedVisible(new int[] {0, first}, new int[] {0, first}) == 1,
                "a written pixel matching one sentinel is not rejected");
        rejectCopy(new int[] {first, first}, new int[] {second, second});
        rejectCopy(new int[] {first, first}, new int[] {0, 0});
        rejectCopy(new int[] {0, first}, new int[] {0, second});

        Object pinned = new Object(), replacement = new Object();
        VisualTrialPair<Object> pair = new VisualTrialPair<>(pinned);
        VisualTrialPair<Object> recreated = new VisualTrialPair<>(replacement);
        AtomicInteger order = new AtomicInteger();
        AtomicReference<Thread> worker = new AtomicReference<>();
        CountDownLatch inOriginal = new CountDownLatch(1), allowReturn = new CountDownLatch(1);
        CountDownLatch allReturned = new CountDownLatch(3);
        pair.submit(snapshot -> {
            worker.set(Thread.currentThread());
            if (snapshot == pinned) order.compareAndSet(0, 1);
            inOriginal.countDown();
            try {
                if (!allowReturn.await(5, TimeUnit.SECONDS)) order.set(-1);
            } catch (InterruptedException interrupted) {
                Thread.currentThread().interrupt();
                order.set(-1);
            }
            allReturned.countDown();
        });
        check(inOriginal.await(5, TimeUnit.SECONDS), "legacy worker started");
        recreated.submit(snapshot -> {
            if (snapshot == replacement && Thread.currentThread() == worker.get() && allowReturn.getCount() == 0) order.compareAndSet(1, 2);
            else order.set(-1);
            allReturned.countDown();
        });
        pair.submit(snapshot -> {
            if (snapshot == pinned && Thread.currentThread() == worker.get()) order.compareAndSet(2, 3);
            allReturned.countDown();
        });
        allowReturn.countDown();
        check(allReturned.await(5, TimeUnit.SECONDS) && order.get() == 3,
                "process-serial worker survives recreation; each pair retains its exact snapshot");
        System.out.println("5 visual host groups passed");
    }

    private static void rejectCopy(int[] first, int[] second) {
        try {
            VisualSurfaceLease.copiedVisible(first, second);
            throw new AssertionError("failed or partial copy accepted");
        } catch (IOException expected) {
            // Neither a failed copy nor unwritten pixels can look like a successful clear control.
        }
    }

    private static void check(boolean allowed, String explanation) {
        if (!allowed) throw new AssertionError(explanation);
    }
}
