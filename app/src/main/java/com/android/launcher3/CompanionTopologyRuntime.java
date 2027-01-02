package com.android.launcher3;

import android.content.ContentProviderClient;
import android.content.Context;
import android.content.ContentValues;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.util.Log;

import java.util.List;
import java.util.Collection;
import java.util.ArrayList;

import org.mimikko.launcher.HomePageChoice;

/** Bridges the verified provider record to one loader/UI owner. Activation remains interlocked. */
public final class CompanionTopologyRuntime {
    private static final String TAG = "CompanionTopology";

    private CompanionTopologyRuntime() {}

    public static boolean allowsUntypedNewPinPage() {
        return !CompanionTopologyActivation.ENABLED;
    }

    public static final class Binding {
        final CompanionPageTopology.Snapshot snapshot;
        private final Binding source;
        private volatile boolean current;
        private volatile Binding latest;

        private Binding(CompanionPageTopology.Snapshot snapshot) {
            this(snapshot, null);
        }

        private Binding(CompanionPageTopology.Snapshot snapshot, Binding source) {
            this.snapshot = snapshot;
            this.source = source;
            current = snapshot != null;
        }

        /** One publication ticket per binding pass, even for the same cached model revision. */
        public synchronized Binding issue() {
            if (source != null || !current) return null;
            latest = new Binding(snapshot, this);
            return latest;
        }

        public boolean active() {
            return current && (source == null || (source.current && source.latest == this));
        }

        public void retire() {
            (source == null ? this : source).current = false;
        }

        public boolean matchesOrder(List<Long> durable) {
            return active() && snapshot.durableOrder.equals(durable);
        }

        public boolean canBindScreen(long screen) {
            return active() && (screen == CompanionPageTopology.SERVICES || snapshot.visibleDesktop().contains(screen));
        }

        public long defaultHome() {
            return snapshot.defaultHome;
        }

        public long protectedScreen() {
            return CompanionPageTopology.COMPANION;
        }

        public List<Long> durableOrder() {
            return snapshot.durableOrder;
        }

        public Slice capture(List<Long> durable, Iterable<ItemInfo> all, List<ItemInfo> shortcuts,
                List<LauncherAppWidgetInfo> widgets) {
            if (!active()) return null;
            CompanionWorkspaceProjection.Slice slice = CompanionWorkspaceProjection.capture(
                    snapshot, snapshot, this, this, durable, all, shortcuts, widgets);
            return slice == null || !active() ? null : new Slice(slice);
        }
    }

    public static final class Slice {
        private final CompanionWorkspaceProjection.Slice projection;

        private Slice(CompanionWorkspaceProjection.Slice projection) {
            this.projection = projection;
        }

        public List<Long> screens() { return projection.screens; }
        public List<ItemInfo> shortcuts() { return projection.items; }
        public List<LauncherAppWidgetInfo> widgets() { return projection.widgets; }
    }

    /** Runs after ordinary preparation commits, never while the allocator monitor or SQLite is held. */
    static void afterWorkspacePrepared(Context context, LauncherProvider.DatabaseHelper helper,
            boolean createdHere) {
        if (!CompanionTopologyActivation.ENABLED) return;
        SQLiteDatabase db = helper.getWritableDatabase();
        CompanionPageTopologyStore store = new CompanionPageTopologyStore(db);
        if (store.read(CompanionPageTopology.MISSING) != null) return;
        Object reservation = helper.beginCompanionScreenReservation();
        if (reservation == null) return; // Existing or previously issued screen 1000 stays ordinary.
        boolean committed = false;
        try {
            long home = new HomePageChoice(Utilities.getPrefs(context)).preferred();
            committed = store.claimFromLegacy(() -> OptionalCompanionStore.readOrThrow(db).present,
                    createdHere, home) != null;
        } finally {
            helper.finishCompanionScreenReservation(reservation, committed);
        }
    }

    /** null is the old, untyped model. A non-active Binding forbids publication on unavailable data. */
    public static Binding readBinding(Context context) {
        if (!CompanionTopologyActivation.ENABLED) return null;
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            CompanionPageTopology.Snapshot snapshot = store(client).read(CompanionPageTopology.MISSING);
            return snapshot == null ? null : new Binding(snapshot);
        } catch (RuntimeException unavailable) {
            Log.w(TAG, "Companion topology unavailable; not binding a partial workspace");
            return new Binding(null);
        }
    }

    static CompanionPageTopology.Snapshot change(Context context, Binding binding, boolean present, long reveal) {
        if (!CompanionTopologyActivation.ENABLED || binding == null || !binding.active()) return null;
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            CompanionPageTopology.Snapshot current = CompanionPageTopology.Snapshot.fromRecord(
                    binding.snapshot.revision, binding.snapshot.present, binding.snapshot.defaultHome,
                    reveal, binding.snapshot.durableOrder);
            return current == null ? null : store(client).change(current, present);
        } catch (RuntimeException unavailable) {
            Log.w(TAG, "Companion page transition rolled back or unavailable");
            return null;
        }
    }

    static CompanionPageTopology.Snapshot selectHome(Context context, Binding binding, long home) {
        if (!CompanionTopologyActivation.ENABLED || binding == null || !binding.active()) return null;
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            return store(client).selectHome(binding.snapshot, home);
        } catch (RuntimeException unavailable) {
            Log.w(TAG, "Companion default home did not change");
            return null;
        }
    }

    public static final class OrderWrite {
        public final boolean typed;
        public final Binding committed;

        private OrderWrite(boolean typed, Binding committed) {
            this.typed = typed;
            this.committed = committed;
        }
    }

    /** A manual drop carries the current UI ticket, not the model root. */
    public static boolean ownsManualPlacement(Binding model, Binding owner) {
        return model == null ? owner == null : owner != null && owner.source == model && owner.active();
    }

    /** The legacy caller publishes this same mutable rank list after allocating overflow screens.
     * A typed caller instead places into a separate list so the durable parked role stays intact. */
    public static ArrayList<Long> ordinaryPlacementOrder(Binding binding, ArrayList<Long> modelOrder) {
        if (binding == null) return modelOrder;
        if (!binding.matchesOrder(modelOrder)) return null;
        ArrayList<Long> ordinary = new ArrayList<>(modelOrder);
        ordinary.remove(Long.valueOf(CompanionPageTopology.COMPANION));
        return ordinary;
    }

    public static OrderWrite writeOrdinaryOrder(Context context, Binding expected, List<Long> order,
            Collection<Long> allocated) {
        if (!CompanionTopologyActivation.ENABLED) return new OrderWrite(false, null);
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            CompanionPageTopologyStore store = store(client);
            if (store.read(CompanionPageTopology.MISSING) == null) return new OrderWrite(false, null);
            CompanionPageTopology.Snapshot next = expected == null || !expected.active() ? null
                    : store.writeOrdinaryOrder(expected.snapshot, order, allocated);
            return new OrderWrite(true, next == null ? null : new Binding(next));
        } catch (RuntimeException unavailable) {
            return new OrderWrite(true, null);
        }
    }

    public static Binding placeOrdinary(Context context, Binding expected, List<Long> order,
            Collection<Long> allocated, ItemInfo item, ContentValues values) {
        if (!CompanionTopologyActivation.ENABLED || expected == null || !expected.active()) return null;
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            LauncherProvider provider = provider(client);
            SQLiteDatabase db = provider.mOpenHelper.getWritableDatabase();
            CompanionPageTopologyStore store = new CompanionPageTopologyStore(db);
            CompanionPageTopology.Snapshot next = store.placeOrdinary(expected.snapshot, item.screenId,
                    order, allocated, item.cellX, item.cellY, item.spanX, item.spanY, () -> {
                        LauncherProvider.addModifiedTime(values);
                        return provider.mOpenHelper.insertAndCheck(db, values) == item.id;
                    });
            return next == null ? null : new Binding(next);
        } catch (RuntimeException unavailable) {
            Log.w(TAG, "Ordinary page and favorite did not commit");
            return null;
        }
    }

    static WorkspacePageRemovalStore.Fence removalFence(SQLiteDatabase db, Binding expected) {
        if (!CompanionTopologyActivation.ENABLED) return WorkspacePageRemovalStore.Fence.LEGACY;
        CompanionPageTopologyStore store = new CompanionPageTopologyStore(db);
        return new WorkspacePageRemovalStore.Fence() {
            @Override public boolean permit(long screen) {
                return store.canRemoveInCallerTransaction(expected != null && expected.active()
                        ? expected.snapshot : null, screen);
            }

            @Override public long reveal(long candidate, List<Long> fallbackOrder) {
                if (candidate == CompanionPageTopology.COMPANION && expected != null
                        && !expected.snapshot.present) return expected.defaultHome();
                return candidate;
            }

            @Override public void beforeCommit(List<Long> removed) {
                store.recordOrdinaryRemovalInCallerTransaction(expected != null && expected.active()
                        ? expected.snapshot : null, removed);
            }
        };
    }

    private static CompanionPageTopologyStore store(ContentProviderClient client) {
        return new CompanionPageTopologyStore(provider(client).mOpenHelper.getWritableDatabase());
    }

    private static LauncherProvider provider(ContentProviderClient client) {
        if (client == null || !(client.getLocalContentProvider() instanceof LauncherProvider)) {
            throw new SQLiteException("Missing local topology provider");
        }
        LauncherProvider provider = (LauncherProvider) client.getLocalContentProvider();
        provider.createDbIfNotExists();
        return provider;
    }
}
