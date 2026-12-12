package com.android.launcher3;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Handler;
import android.os.SystemClock;
import android.util.SparseBooleanArray;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.AdapterView;
import android.widget.Advanceable;
import android.widget.RemoteViews;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.DragLayer;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class LauncherAppWidgetHostView extends AppWidgetHostView implements View.OnLongClickListener, DragLayer.a {
    private static final long BQ = 20000;
    private static final long BR = 250;
    private static final SparseBooleanArray BS = new SparseBooleanArray();

    @ViewDebug.ExportedProperty(category = "launcher")
    private int BT;

    @ViewDebug.ExportedProperty(category = "launcher")
    private boolean BU;
    private boolean BV;
    private boolean BW;
    private Runnable BX;
    private float BZ;
    private final PointF Ca;
    private final Context mContext;
    protected final LayoutInflater mInflater;
    private boolean mIsAttachedToWindow;
    private final h rw;
    private final bd ry;
    private float rz;

    public LauncherAppWidgetHostView(Context context) {
        super(context);
        this.BZ = 1.0f;
        this.Ca = new PointF(0.0f, 0.0f);
        this.mContext = context;
        this.rw = new h(this, this);
        this.ry = new bd(new bc(this), this);
        this.mInflater = LayoutInflater.from(context);
        setAccessibilityDelegate(Launcher.S(context).gU());
        setBackgroundResource(ba.h.widget_internal_focus_bg);
        if (bf.Jq) {
            setExecutor(bf.THREAD_POOL_EXECUTOR);
        }
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        if (this.BV) {
            Launcher.S(getContext()).jq().requestDisallowInterceptTouchEvent(false);
        }
        view.performLongClick();
        return true;
    }

    @Override // android.appwidget.AppWidgetHostView
    protected View getErrorView() {
        return this.mInflater.inflate(ba.m.appwidget_error, (ViewGroup) this, false);
    }

    public void kF() {
        this.BT = this.mContext.getResources().getConfiguration().orientation;
    }

    @Override // android.appwidget.AppWidgetHostView
    public void updateAppWidget(RemoteViews remoteViews) {
        kF();
        super.updateAppWidget(remoteViews);
        kI();
    }

    private boolean b(ViewGroup viewGroup) {
        if (viewGroup instanceof AdapterView) {
            return true;
        }
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if ((childAt instanceof ViewGroup) && b((ViewGroup) childAt)) {
                return true;
            }
        }
        return false;
    }

    public boolean ab(int i) {
        return this.BT != i;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.rw.cancelLongPress();
        }
        if (this.rw.hP()) {
            this.rw.cancelLongPress();
            return true;
        }
        if (this.ry.l(motionEvent)) {
            this.rw.cancelLongPress();
            return true;
        }
        switch (motionEvent.getAction()) {
            case 0:
                DragLayer jq = Launcher.S(getContext()).jq();
                if (this.BV) {
                    jq.requestDisallowInterceptTouchEvent(true);
                }
                if (!this.ry.mv()) {
                    this.rw.hO();
                }
                jq.setTouchCompleteListener(this);
                break;
            case 1:
            case 3:
                this.rw.cancelLongPress();
                break;
            case 2:
                if (!bf.pointInView(this, motionEvent.getX(), motionEvent.getY(), this.rz)) {
                    this.rw.cancelLongPress();
                    break;
                }
                break;
        }
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 1:
            case 3:
                this.rw.cancelLongPress();
                break;
            case 2:
                if (!bf.pointInView(this, motionEvent.getX(), motionEvent.getY(), this.rz)) {
                    this.rw.cancelLongPress();
                    break;
                }
                break;
        }
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.rz = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        this.mIsAttachedToWindow = true;
        kI();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.mIsAttachedToWindow = false;
        kI();
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        this.rw.cancelLongPress();
    }

    @Override // android.appwidget.AppWidgetHostView
    public AppWidgetProviderInfo getAppWidgetInfo() {
        AppWidgetProviderInfo appWidgetInfo = super.getAppWidgetInfo();
        if (appWidgetInfo == null || (appWidgetInfo instanceof LauncherAppWidgetProviderInfo)) {
            return appWidgetInfo;
        }
        throw new IllegalStateException("Launcher widget must have LauncherAppWidgetProviderInfo");
    }

    @Override // com.android.launcher3.dragndrop.DragLayer.a
    public void kG() {
        if (this.rw.hP()) {
            return;
        }
        this.rw.cancelLongPress();
    }

    @Override // android.view.ViewGroup
    public int getDescendantFocusability() {
        return this.BU ? 131072 : 393216;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (this.BU && keyEvent.getKeyCode() == 111 && keyEvent.getAction() == 1) {
            this.BU = false;
            requestFocus();
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (!this.BU && i == 66) {
            keyEvent.startTracking();
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (keyEvent.isTracking() && !this.BU && i == 66) {
            this.BU = true;
            ArrayList focusables = getFocusables(2);
            focusables.remove(this);
            switch (focusables.size()) {
                case 0:
                    this.BU = false;
                    break;
                case 1:
                    if (getTag() instanceof aa) {
                        aa aaVar = (aa) getTag();
                        if (aaVar.spanX == 1 && aaVar.spanY == 1) {
                            ((View) focusables.get(0)).performClick();
                            this.BU = false;
                            break;
                        }
                    }
                    break;
                default:
                    ((View) focusables.get(0)).requestFocus();
                    break;
            }
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // android.view.View
    protected void onFocusChanged(boolean z, int i, Rect rect) {
        if (z) {
            this.BU = false;
            ai(false);
        }
        super.onFocusChanged(z, i, rect);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        ai(this.BU && view2 != null);
        if (view2 != null) {
            view2.setFocusableInTouchMode(false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void clearChildFocus(View view) {
        super.clearChildFocus(view);
        ai(false);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchUnhandledMove(View view, int i) {
        return this.BU;
    }

    private void ai(boolean z) {
        setSelected(z);
    }

    public void kH() {
        updateAppWidget(new RemoteViews(getAppWidgetInfo().provider.getPackageName(), 0));
    }

    @Override // android.appwidget.AppWidgetHostView, android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        try {
            super.onLayout(z, i, i2, i3, i4);
        } catch (RuntimeException unused) {
            post(new Runnable() { // from class: com.android.launcher3.LauncherAppWidgetHostView.1
                @Override // java.lang.Runnable
                public void run() {
                    LauncherAppWidgetHostView.this.kH();
                }
            });
        }
        this.BV = b(this);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(getClass().getName());
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        kJ();
    }

    private void kI() {
        boolean z;
        Advanceable advanceable = getAdvanceable();
        if (advanceable != null) {
            advanceable.fyiWillBeAdvancedByHostKThx();
            z = true;
        } else {
            z = false;
        }
        if (z != (BS.indexOfKey(getAppWidgetId()) >= 0)) {
            if (z) {
                BS.put(getAppWidgetId(), true);
            } else {
                BS.delete(getAppWidgetId());
            }
            kJ();
        }
    }

    private Advanceable getAdvanceable() {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        if (appWidgetInfo == null || appWidgetInfo.autoAdvanceViewId == -1 || !this.mIsAttachedToWindow) {
            return null;
        }
        KeyEvent.Callback findViewById = findViewById(appWidgetInfo.autoAdvanceViewId);
        if (findViewById instanceof Advanceable) {
            return (Advanceable) findViewById;
        }
        return null;
    }

    private void kJ() {
        Handler handler = getHandler();
        boolean z = getWindowVisibility() == 0 && handler != null && BS.indexOfKey(getAppWidgetId()) >= 0;
        if (z != this.BW) {
            this.BW = z;
            if (this.BX == null) {
                this.BX = new Runnable() { // from class: com.android.launcher3.LauncherAppWidgetHostView.2
                    @Override // java.lang.Runnable
                    public void run() {
                        LauncherAppWidgetHostView.this.kL();
                    }
                };
            }
            handler.removeCallbacks(this.BX);
            kK();
        }
    }

    private void kK() {
        if (this.BW) {
            long uptimeMillis = SystemClock.uptimeMillis();
            long indexOfKey = uptimeMillis + (20000 - (uptimeMillis % 20000)) + (BS.indexOfKey(getAppWidgetId()) * BR);
            Handler handler = getHandler();
            if (handler != null) {
                handler.postAtTime(this.BX, indexOfKey);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void kL() {
        Advanceable advanceable = getAdvanceable();
        if (advanceable != null) {
            advanceable.advance();
        }
        kK();
    }

    public void setScaleToFit(float f) {
        this.BZ = f;
        setScaleX(f);
        setScaleY(f);
    }

    public float getScaleToFit() {
        return this.BZ;
    }

    public void setTranslationForCentering(float f, float f2) {
        this.Ca.set(f, f2);
        setTranslationX(f);
        setTranslationY(f2);
    }

    public PointF getTranslationForCentering() {
        return this.Ca;
    }
}
