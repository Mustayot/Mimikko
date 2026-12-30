package com.android.launcher3;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.BooleanSupplier;
import java.util.function.IntConsumer;

/**
 * Ownership of a new widget-pin allocation before and after the system accepts it.
 * The Android confirmation and model adapters must still supply the exact live binding,
 * the genuine system acceptance, durable receipt storage and serialized safe cleanup.
 */
final class WidgetPinOwnership {
    enum Phase { QUEUED, CLAIMED }

    static final class Receipt {
        final int id;
        final String provider;
        final long profile;
        final int spanX, spanY;
        final Phase phase;
        final WidgetPinDestination destination;

        Receipt(int id, String provider, long profile, int spanX, int spanY, Phase phase) {
            this(id, provider, profile, spanX, spanY, phase, null);
        }

        Receipt(int id, String provider, long profile, int spanX, int spanY, Phase phase,
                WidgetPinDestination destination) {
            if (id <= 0 || provider == null || provider.isEmpty() || profile < 0
                    || spanX <= 0 || spanY <= 0 || phase == null
                    || (destination != null && (destination.spanX != spanX
                            || destination.spanY != spanY))) throw new IllegalArgumentException();
            this.id = id;
            this.provider = provider;
            this.profile = profile;
            this.spanX = spanX;
            this.spanY = spanY;
            this.phase = phase;
            this.destination = destination;
        }

        Receipt claimed() {
            return new Receipt(id, provider, profile, spanX, spanY, Phase.CLAIMED, destination);
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Receipt)) return false;
            Receipt r = (Receipt) other;
            return id == r.id && profile == r.profile && spanX == r.spanX && spanY == r.spanY
                    && provider.equals(r.provider) && phase == r.phase
                    && Objects.equals(destination, r.destination);
        }

        @Override public int hashCode() {
            return Objects.hash(id, provider, profile, spanX, spanY, phase, destination);
        }
    }

    /**
     * Atomic exact-value change by ID. Null expected means absent; null successor removes
     * the expected receipt. False never authorizes a placement. A read error must throw,
     * so the host's orphan sweep cannot mistake an unreadable ledger for an empty one.
     */
    interface Store {
        Map<Integer, Receipt> read();
        boolean replace(int id, Receipt expected, Receipt successor);
    }

    static final class Attempt {
        final Receipt target;
        private Attempt(Receipt target) { this.target = target; }
    }

    static final class Claim {
        final Receipt target;
        private Claim(Receipt target) { this.target = target; }
    }

    private final Store store;
    private final Map<Integer, Attempt> attempts = new HashMap<>();
    private final Map<Integer, Claim> claims = new HashMap<>();
    private final Set<Integer> accepting = new HashSet<>();

    WidgetPinOwnership(Store store) { this.store = store; }

    /** Called only after the actual host allocation, never with an Activity result ID. */
    synchronized Attempt begin(int id, String provider, long profile, int spanX, int spanY) {
        return begin(id, provider, profile, spanX, spanY, null);
    }

    synchronized Attempt begin(int id, String provider, long profile, int spanX, int spanY,
            WidgetPinDestination destination) {
        Receipt target = new Receipt(id, provider, profile, spanX, spanY, Phase.QUEUED, destination);
        if (attempts.containsKey(id) || claims.containsKey(id) || accepting.contains(id)
                || store.read().containsKey(id)) return null;
        Attempt attempt = new Attempt(target);
        attempts.put(id, attempt);
        return attempt;
    }

    synchronized boolean owns(Attempt attempt) {
        return attempt != null && attempts.get(attempt.target.id) == attempt;
    }

    /** Protect both the in-flight consent allocation and every durable/claimed receipt. */
    synchronized Set<Integer> protectedIds() {
        Set<Integer> protectedIds = new HashSet<>(store.read().keySet());
        protectedIds.addAll(attempts.keySet());
        protectedIds.addAll(claims.keySet());
        protectedIds.addAll(accepting);
        return protectedIds;
    }

    /**
     * The caller supplies the actual result ID (or the allocated ID when the system omits
     * it), exact host/provider/profile/role binding, and PinItemRequest.accept itself.
     * Never persist a receipt before the real acceptance returns true.
     */
    synchronized boolean accept(Attempt attempt, int returnedId, BooleanSupplier exactBinding,
            BooleanSupplier systemAccept, IntConsumer safeDiscard) {
        if (!owns(attempt)) return false;
        int id = attempt.target.id;
        attempts.remove(id);
        accepting.add(id);
        boolean queued = false;
        try {
            if (returnedId != id || !exactBinding.getAsBoolean() || !systemAccept.getAsBoolean()) return false;
            queued = store.replace(id, null, attempt.target);
            return queued;
        } catch (RuntimeException unavailable) {
            return false;
        } finally {
            accepting.remove(id);
            if (!queued) safeDiscard.accept(id);
        }
    }

    synchronized void cancel(Attempt attempt, IntConsumer safeDiscard) {
        if (!owns(attempt)) return;
        int id = attempt.target.id;
        attempts.remove(id);
        safeDiscard.accept(id);
    }

    /** A still-unloaded model must not take or clear this durable queue. */
    synchronized List<Receipt> queued() {
        List<Receipt> result = new ArrayList<>();
        for (Receipt receipt : store.read().values()) {
            if (receipt.phase == Phase.QUEUED && !attempts.containsKey(receipt.id)
                    && !claims.containsKey(receipt.id) && !accepting.contains(receipt.id)) result.add(receipt);
        }
        return result;
    }

    synchronized List<Receipt> interrupted() {
        List<Receipt> result = new ArrayList<>();
        for (Receipt receipt : store.read().values()) {
            if (receipt.phase == Phase.CLAIMED && !claims.containsKey(receipt.id)
                    && !attempts.containsKey(receipt.id) && !accepting.contains(receipt.id)) result.add(receipt);
        }
        return result;
    }

    synchronized boolean owns(Claim claim) {
        return claim != null && claims.get(claim.target.id) == claim
                && claim.target.equals(store.read().get(claim.target.id));
    }

    /** Mark the worker's one disposition before allocating or publishing a favorite. */
    synchronized Claim claim(Receipt expected) {
        if (expected == null || expected.phase != Phase.QUEUED
                || claims.containsKey(expected.id) || attempts.containsKey(expected.id)
                || accepting.contains(expected.id)) return null;
        Receipt claimed = expected.claimed();
        if (!store.replace(expected.id, expected, claimed)) return null;
        Claim claim = new Claim(claimed);
        claims.put(expected.id, claim);
        return claim;
    }

    /**
     * The model adapter must prove its write, not merely schedule it. Safe discard must
     * query saved favorites under the serialized model owner and delete only our unused ID.
     */
    synchronized boolean finish(Claim claim, boolean committed, IntConsumer safeDiscard) {
        if (claim == null || claims.get(claim.target.id) != claim) return false;
        int id = claim.target.id;
        // Keep the claimed receipt (not QUEUED) if storage fails; never retry insertion.
        boolean retired = false;
        try {
            retired = store.replace(id, claim.target, null);
            return retired;
        } finally {
            claims.remove(id);
            if (!committed) safeDiscard.accept(id);
        }
    }

    /**
     * After process death a claimed receipt has no live worker. Retire it without
     * issuing another placement. The cleanup callback must preserve a saved favorite.
     */
    synchronized boolean retireInterrupted(Receipt expected, IntConsumer safeDiscard) {
        if (expected == null || expected.phase != Phase.CLAIMED || claims.containsKey(expected.id)
                || attempts.containsKey(expected.id) || accepting.contains(expected.id)) return false;
        if (!store.replace(expected.id, expected, null)) return false;
        safeDiscard.accept(expected.id);
        return true;
    }
}
