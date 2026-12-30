package com.android.launcher3.dragndrop;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.view.DragEvent;
import android.view.View;

import com.android.launcher3.DropTarget;
import com.android.launcher3.ItemInfo;
import com.android.launcher3.Launcher;
import com.android.launcher3.WidgetPinRequestController;
import com.android.launcher3.userevent.nano.LauncherLogProto;
import com.android.launcher3.widget.PendingAddWidgetInfo;
import com.android.launcher3.widget.PendingItemDragHelper;
import com.android.launcher3.widget.WidgetImageView;

/** Private transfer from one genuine widget confirmation to native Home drag-and-drop. */
public final class ClassicWidgetPinDrag extends BaseItemDragListener {
    private static ClassicWidgetPinDrag active;

    private final WidgetPinRequestController controller;
    private PendingAddWidgetInfo item;
    private boolean transferred, started, dispatchingDrop, consumed, handed;

    private ClassicWidgetPinDrag(WidgetPinRequestController controller, Rect bounds,
            int bitmapWidth, int viewWidth) {
        super(bounds, bitmapWidth, viewWidth);
        this.controller = controller;
    }

    static boolean hasActive() { return active != null; }

    static ClassicWidgetPinDrag begin(ClassicWidgetPinActivity source, LivePreviewWidgetCell preview,
            WidgetPinRequestController controller, float x, float y) {
        if (hasActive() || ClassicShortcutPinDrag.hasActive() || !controller.valid()
                || controller.awaitingConsent()) return null;
        ClassicWidgetPinDrag transfer = null;
        boolean dragging = false;
        try {
            WidgetImageView widget = preview.getWidgetView();
            Bitmap bitmap = widget.getBitmap();
            if (bitmap == null || widget.getWidth() <= 0) return null;
            Rect bounds = new Rect(widget.getBitmapBounds());
            if (bounds.isEmpty()) return null;
            bounds.offset(widget.getLeft() - (int) x, widget.getTop() - (int) y);
            final ClassicWidgetPinDrag owner = new ClassicWidgetPinDrag(controller, bounds,
                    bitmap.getWidth(), widget.getWidth());
            transfer = owner;
            active = owner;
            preview.setOnDragListener((view, event) -> {
                if (event.getAction() == DragEvent.ACTION_DRAG_STARTED) {
                    return active == owner && owner.matches(event);
                }
                if (event.getAction() == DragEvent.ACTION_DRAG_ENDED && !owner.started) {
                    owner.removeListener();
                }
                return false;
            });
            ClipData clip = new ClipData(new ClipDescription("", new String[]{owner.getMimeType()}),
                    new ClipData.Item(""));
            dragging = preview.startDragAndDrop(clip, new View.DragShadowBuilder(preview) {
                @Override public void onDrawShadow(Canvas canvas) { }
                @Override public void onProvideShadowMetrics(Point size, Point touch) {
                    size.set(10, 10);
                    touch.set(5, 5);
                }
            }, null, View.DRAG_FLAG_GLOBAL);
            if (!dragging) {
                owner.removeListener();
                preview.setOnDragListener(null);
                return null;
            }
            // The exported Home boundary receives navigation only, never a pin
            // token, provider payload, host ID or widget configuration.
            source.startActivity(new Intent(source, Launcher.class).setAction(Intent.ACTION_MAIN)
                    .addCategory(Intent.CATEGORY_HOME).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            if (active != owner) {
                preview.cancelDragAndDrop();
                preview.setOnDragListener(null);
                return null;
            }
            owner.transferred = true;
            new Handler(Looper.getMainLooper()).postDelayed(() -> {
                if (!owner.started) owner.removeListener();
            }, 5000L);
            return owner;
        } catch (RuntimeException unavailable) {
            try {
                if (dragging) preview.cancelDragAndDrop();
            } catch (RuntimeException ignored) {
                // No local request can survive a failed visual transfer.
            } finally {
                if (transfer != null) transfer.removeListener();
                preview.setOnDragListener(null);
            }
            return null;
        }
    }

    static boolean attach(Launcher launcher) {
        ClassicWidgetPinDrag transfer = active;
        if (transfer == null) return false;
        if (transfer.mLauncher != null) {
            if (transfer.mLauncher == launcher) return true;
            transfer.removeListener();
            return false;
        }
        if (!ClassicShortcutPinActivity.ownsHome(launcher) || !transfer.controller.valid()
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

    @Override protected boolean onDragStart(DragEvent event) {
        if (active != this || started || !transferred || !matches(event)
                || !controller.valid()) return false;
        try {
            started = super.onDragStart(event);
            return started;
        } catch (RuntimeException unavailable) {
            removeListener();
            return false;
        }
    }

    @Override public boolean onDrag(View view, DragEvent event) {
        if (active != this || mLauncher == null || view != mLauncher.getDragLayer()) return false;
        if (event.getAction() == DragEvent.ACTION_DROP) {
            if (!started || !matches(event) || consumed) return false;
            dispatchingDrop = true;
            try {
                return super.onDrag(view, event);
            } catch (RuntimeException unavailable) {
                removeListener();
                return handed;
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
        item = new PendingAddWidgetInfo(controller.preview());
        // The current preview footprint, not a resize hint or provider default,
        // is the only footprint admitted by the manual rectangle.
        item.spanX = item.minSpanX = controller.spanX();
        item.spanY = item.minSpanY = controller.spanY();
        source.setTag(item);
        return new PendingItemDragHelper(source);
    }

    public boolean ownsHover(Launcher launcher, ItemInfo pending) {
        return active == this && mLauncher == launcher && started && !consumed
                && pending != null && pending == item && controller.valid()
                && Process.myUserHandle().equals(item.user)
                && controller.preview().provider.equals(item.info.provider)
                && pending.spanX == controller.spanX() && pending.spanY == controller.spanY();
    }

    public boolean ownsDrop(Launcher launcher, ItemInfo pending) {
        return dispatchingDrop && ownsHover(launcher, pending);
    }

    /** Only the actual matching native ACTION_DROP may relinquish this controller. */
    public WidgetPinRequestController takeForDrop(Launcher launcher, ItemInfo pending) {
        if (!ownsDrop(launcher, pending)) return null;
        consumed = true;
        return controller;
    }

    public void completeDrop(boolean accepted) {
        if (!dispatchingDrop || !consumed || handed) return;
        handed = accepted;
        if (!accepted) controller.cancel();
    }

    @Override public void onDropCompleted(View target, DropTarget.DragObject drag,
            boolean flingToDelete, boolean success) {
        super.onDropCompleted(target, drag, flingToDelete, success && handed);
    }

    @Override public void removeListener() {
        if (active != this) return;
        active = null;
        try {
            if (transferred && !handed) controller.cancel();
        } finally {
            try {
                // A replaced preview or Home can retire while the native driver
                // still owns this drag. Never cancel a different source's drag.
                if (mLauncher != null) mLauncher.getDragController().cancelDragFrom(this);
            } finally {
                super.removeListener();
            }
        }
    }

    @Override public void fillInLogContainerData(View source, ItemInfo info,
            LauncherLogProto.Target location, LauncherLogProto.Target parent) {
        parent.containerType = LauncherLogProto.ContainerType.PINITEM;
    }
}
