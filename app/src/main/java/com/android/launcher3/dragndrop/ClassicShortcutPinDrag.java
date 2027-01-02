package com.android.launcher3.dragndrop;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.LauncherApps.PinItemRequest;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.view.DragEvent;
import android.view.View;

import com.android.launcher3.CompanionTopologyRuntime;
import com.android.launcher3.ConfirmedShortcutPin;
import com.android.launcher3.DropTarget;
import com.android.launcher3.ItemInfo;
import com.android.launcher3.Launcher;
import com.android.launcher3.ShortcutDockDestination;
import com.android.launcher3.model.AddWorkspaceItemsTask;
import com.android.launcher3.model.ManualShortcutDockTask;
import com.android.launcher3.model.ManualNewPageShortcutTask;
import com.android.launcher3.WidgetPinDestination;
import com.android.launcher3.ManualPinPageLanding;
import com.android.launcher3.userevent.nano.LauncherLogProto;
import com.android.launcher3.widget.PendingAddShortcutInfo;
import com.android.launcher3.widget.PendingItemDragHelper;
import com.android.launcher3.widget.WidgetImageView;

/** One native drag from the private M115 preview to an existing desktop cell. */
public final class ClassicShortcutPinDrag extends BaseItemDragListener {
    private static ClassicShortcutPinDrag active;

    private final PinItemRequest request;
    private final ShortcutInfo displayed;
    private boolean started;
    private boolean dispatchingDrop;
    private boolean consumed;
    private boolean placementQueued;
    private PendingAddShortcutInfo item;

    private ClassicShortcutPinDrag(PinItemRequest request, ShortcutInfo displayed, Rect bounds,
            int bitmapWidth, int viewWidth) {
        super(bounds, bitmapWidth, viewWidth);
        this.request = request;
        this.displayed = displayed;
    }

    static boolean hasActive() { return active != null; }

    static boolean begin(ClassicShortcutPinActivity source, LivePreviewWidgetCell preview,
            PinItemRequest request, ShortcutInfo shown, float x, float y) {
        // The private confirmation has already qualified the live, current-profile request.
        if (active != null || ClassicWidgetPinDrag.hasActive()) return false;
        WidgetImageView widget = preview.getWidgetView();
        Bitmap bitmap = widget.getBitmap();
        if (bitmap == null || widget.getWidth() <= 0) return false;
        Rect previewBounds = new Rect(widget.getBitmapBounds());
        if (previewBounds.isEmpty()) return false;
        previewBounds.offset(widget.getLeft() - (int) x, widget.getTop() - (int) y);
        ClassicShortcutPinDrag transfer = new ClassicShortcutPinDrag(request, shown, previewBounds,
                bitmap.getWidth(), widget.getWidth());
        active = transfer;
        preview.setOnDragListener((view, event) -> {
            if (event.getAction() == DragEvent.ACTION_DRAG_STARTED) {
                return active == transfer && transfer.matches(event);
            }
            if (event.getAction() == DragEvent.ACTION_DRAG_ENDED && !transfer.started) {
                transfer.removeListener();
            }
            return false;
        });
        boolean dragging = false;
        try {
            ClipData clip = new ClipData(new ClipDescription("", new String[]{transfer.getMimeType()}),
                    new ClipData.Item(""));
            dragging = preview.startDragAndDrop(clip, new View.DragShadowBuilder(preview) {
                @Override public void onDrawShadow(Canvas canvas) { }
                @Override public void onProvideShadowMetrics(Point size, Point touch) {
                    size.set(10, 10);
                    touch.set(5, 5);
                }
            }, null, View.DRAG_FLAG_GLOBAL);
            if (!dragging) {
                transfer.removeListener();
                return false;
            }
            // Only a Home navigation goes through the public Activity boundary, never the request.
            source.startActivity(new Intent(source, Launcher.class).setAction(Intent.ACTION_MAIN)
                    .addCategory(Intent.CATEGORY_HOME).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            new Handler(Looper.getMainLooper()).postDelayed(() -> {
                if (!transfer.started) transfer.removeListener();
            }, 5000L);
            return true;
        } catch (RuntimeException unavailable) {
            try {
                if (dragging) preview.cancelDragAndDrop();
            } finally {
                transfer.removeListener();
            }
            return false;
        }
    }

    /** Called by the native Home drag entry, with no authority taken from the incoming intent. */
    static boolean attach(Launcher launcher) {
        ClassicShortcutPinDrag transfer = active;
        if (transfer == null) return false;
        if (transfer.mLauncher != null) return transfer.mLauncher == launcher;
        if (!ClassicShortcutPinActivity.ownsHome(launcher)
                || launcher.getDragController().isDragging()) {
            transfer.removeListener();
            return false;
        }
        transfer.setLauncher(launcher);
        launcher.getDragLayer().setOnDragListener(transfer);
        return true;
    }

    private boolean matches(DragEvent event) {
        ClipDescription clip = event.getClipDescription();
        return clip != null && clip.hasMimeType(getMimeType());
    }

    private ShortcutInfo current() {
        if (mLauncher == null) return null;
        try {
            LauncherApps apps = mLauncher.getSystemService(LauncherApps.class);
            return ClassicShortcutPinActivity.currentShortcut(mLauncher, apps, request);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    @Override protected boolean onDragStart(DragEvent event) {
        if (active != this || started || !matches(event)
                || !ClassicShortcutPinActivity.sameShortcut(displayed, current())) return false;
        started = super.onDragStart(event);
        return started;
    }

    @Override public boolean onDrag(View view, DragEvent event) {
        if (active != this || mLauncher == null || view != mLauncher.getDragLayer()) return false;
        if (event.getAction() == DragEvent.ACTION_DROP) {
            if (!started || !matches(event) || consumed) return false;
            dispatchingDrop = true;
            try {
                return super.onDrag(view, event);
            } finally {
                dispatchingDrop = false;
            }
        }
        if (event.getAction() == DragEvent.ACTION_DRAG_ENDED) {
            try {
                return super.onDrag(view, event);
            } finally {
                removeListener();
            }
        }
        return super.onDrag(view, event);
    }

    @Override protected PendingItemDragHelper createDragHelper() {
        View source = new View(mLauncher);
        item = new PendingAddShortcutInfo(new PinShortcutRequestActivityInfo(request, mLauncher));
        source.setTag(item);
        return new PendingItemDragHelper(source);
    }

    /** The native Workspace checks its owned cell before invoking the one OS acceptance. */
    public boolean ownsHover(Launcher launcher, ItemInfo pending) {
        return active == this && mLauncher == launcher && started && !consumed
                && pending == item && ClassicShortcutPinActivity.sameShortcut(displayed, current());
    }

    public boolean ownsDrop(Launcher launcher, ItemInfo pending) {
        return dispatchingDrop && ownsHover(launcher, pending);
    }

    public boolean place(Launcher launcher, ItemInfo pending, CompanionTopologyRuntime.Binding owner,
            long screen, int x, int y) {
        if (!ownsDrop(launcher, pending)) return false;
        consumed = true;
        try {
            if (!request.accept() || !ClassicShortcutPinActivity.ownsHome(launcher)) return false;
            ConfirmedShortcutPin exact = ConfirmedShortcutPin.resolveAcceptedDrop(launcher, displayed);
            if (exact == null) return false;
            launcher.getModel().enqueueModelUpdateTask(new AddWorkspaceItemsTask(exact, owner, screen, x, y));
            placementQueued = true;
            return true;
        } catch (RuntimeException unavailable) {
            // No current admitted platform record means no placement or fallback.
            return false;
        }
    }

    public boolean placeNewPage(Launcher launcher, ItemInfo pending, WidgetPinDestination destination) {
        if (destination == null || !destination.isNewPage() || !ownsDrop(launcher, pending)) return false;
        consumed = true;
        try {
            if (!request.accept() || !ClassicShortcutPinActivity.ownsHome(launcher)) return false;
            ConfirmedShortcutPin exact = ConfirmedShortcutPin.resolveAcceptedDrop(launcher, displayed);
            if (exact == null) return false;
            ManualPinPageLanding.shortcutAccepted(destination, exact);
            launcher.getModel().enqueueModelUpdateTask(new ManualNewPageShortcutTask(exact, destination));
            placementQueued = true;
            return true;
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    public boolean placeDock(Launcher launcher, ItemInfo pending, ShortcutDockDestination destination) {
        if (destination == null || !ownsDrop(launcher, pending)) return false;
        consumed = true;
        try {
            if (!request.accept() || !ClassicShortcutPinActivity.ownsHome(launcher)) return false;
            ConfirmedShortcutPin exact = ConfirmedShortcutPin.resolveAcceptedDrop(launcher, displayed);
            if (exact == null) return false;
            launcher.getModel().enqueueModelUpdateTask(new ManualShortcutDockTask(exact, destination));
            placementQueued = true;
            return true;
        } catch (RuntimeException unavailable) {
            return false; // No automatic or alternate-rank fallback.
        }
    }

    @Override public void onDropCompleted(View target, DropTarget.DragObject drag,
            boolean flingToDelete, boolean success) {
        super.onDropCompleted(target, drag, flingToDelete, success && placementQueued);
    }

    @Override public void removeListener() {
        if (active != this) return;
        active = null;
        super.removeListener();
    }

    @Override public void fillInLogContainerData(View source, ItemInfo info,
            LauncherLogProto.Target location, LauncherLogProto.Target parent) {
        parent.containerType = LauncherLogProto.ContainerType.PINITEM;
    }
}
