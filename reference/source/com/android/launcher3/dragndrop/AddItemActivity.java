package com.android.launcher3.dragndrop;

import android.R;
import android.annotation.TargetApi;
import android.app.ActivityOptions;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import com.android.launcher3.BaseActivity;
import com.android.launcher3.InstallShortcutReceiver;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.ad;
import com.android.launcher3.ae;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.compat.l;
import com.android.launcher3.model.p;
import com.android.launcher3.widget.WidgetImageView;
import com.android.launcher3.y;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.hd;

@TargetApi(26)
/* loaded from: classes.dex */
public class AddItemActivity extends BaseActivity implements View.OnLongClickListener, View.OnTouchListener {
    private static final int Uo = 10;
    private static final String Up = "state.widget.id";
    private static final int zs = 1;
    private ad CG;
    private LauncherApps.PinItemRequest Ur;
    private LivePreviewWidgetCell Us;
    private com.android.launcher3.widget.b Ut;
    private int Uu;
    private Bundle Uv;
    private y qX;
    private com.android.launcher3.compat.b zU;
    private ae zV;
    private final PointF Uq = new PointF();
    private boolean Uw = false;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.Ur = l.getPinItemRequest(getIntent());
        if (this.Ur == null) {
            finish();
            return;
        }
        this.CG = ad.T(this);
        this.qX = this.CG.kA();
        this.ri = this.qX.R(getApplicationContext());
        setContentView(ba.m.add_item_confirmation_activity);
        this.Us = (LivePreviewWidgetCell) findViewById(ba.j.widget_cell);
        if (this.Ur.getRequestType() == 1) {
            pf();
        } else if (!pg()) {
            finish();
        }
        this.Us.setOnTouchListener(this);
        this.Us.setOnLongClickListener(this);
        if (bundle == null) {
            aZ(2);
        }
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        this.Uq.set(motionEvent.getX(), motionEvent.getY());
        return false;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        WidgetImageView widgetView = this.Us.getWidgetView();
        if (widgetView.getBitmap() == null) {
            return false;
        }
        Rect bitmapBounds = widgetView.getBitmapBounds();
        bitmapBounds.offset(widgetView.getLeft() - ((int) this.Uq.x), widgetView.getTop() - ((int) this.Uq.y));
        PinItemDragListener pinItemDragListener = new PinItemDragListener(this.Ur, bitmapBounds, widgetView.getBitmap().getWidth(), widgetView.getWidth());
        Intent putExtra = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").setPackage(getPackageName()).setFlags(CommonNetImpl.FLAG_AUTH).putExtra("pin_item_drag_listener", pinItemDragListener);
        if (!getResources().getBoolean(ba.e.allow_rotation) && !bf.ad(this) && getResources().getConfiguration().orientation == 2 && !isInMultiWindowMode()) {
            putExtra.addFlags(32768);
        }
        startActivity(putExtra, ActivityOptions.makeCustomAnimation(this, 0, R.anim.fade_out).toBundle());
        this.Uw = true;
        view.startDragAndDrop(new ClipData(new ClipDescription("", new String[]{pinItemDragListener.getMimeType()}), new ClipData.Item("")), new View.DragShadowBuilder(view) { // from class: com.android.launcher3.dragndrop.AddItemActivity.1
            @Override // android.view.View.DragShadowBuilder
            public void onDrawShadow(Canvas canvas) {
            }

            @Override // android.view.View.DragShadowBuilder
            public void onProvideShadowMetrics(Point point, Point point2) {
                point.set(10, 10);
                point2.set(5, 5);
            }
        }, null, 256);
        return false;
    }

    @Override // com.android.launcher3.BaseActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        if (this.Uw) {
            finish();
        }
    }

    private void pf() {
        h hVar = new h(this.Ur, this);
        p pVar = new p(hVar);
        this.Us.getWidgetView().setTag(new com.android.launcher3.widget.a(hVar));
        this.Us.a(pVar, this.CG.kz());
        this.Us.pF();
    }

    private boolean pg() {
        LauncherAppWidgetProviderInfo a = LauncherAppWidgetProviderInfo.a(this, this.Ur.getAppWidgetProviderInfo(this));
        if (a.zf > this.qX.numColumns || a.zg > this.qX.numRows) {
            return false;
        }
        this.Us.setPreview(PinItemDragListener.a(this.Ur));
        this.zU = com.android.launcher3.compat.b.am(this);
        this.zV = new ae(this);
        this.Ut = new com.android.launcher3.widget.b(a);
        this.Ut.spanX = Math.min(this.qX.numColumns, a.spanX);
        this.Ut.spanY = Math.min(this.qX.numRows, a.spanY);
        this.Uv = com.android.launcher3.widget.d.a(this, this.Ut);
        p pVar = new p(a, getPackageManager(), this.qX);
        this.Us.getWidgetView().setTag(this.Ut);
        this.Us.a(pVar, this.CG.kz());
        this.Us.pF();
        return true;
    }

    public void onCancelClick(View view) {
        aZ(3);
        finish();
    }

    public void onPlaceAutomaticallyClick(View view) {
        if (this.Ur.getRequestType() == 1) {
            InstallShortcutReceiver.a(new com.android.launcher3.shortcuts.e(this.Ur.getShortcutInfo()), this);
            aZ(4);
            this.Ur.accept();
            finish();
            return;
        }
        this.Uu = this.zV.allocateAppWidgetId();
        if (this.zU.a(this.Uu, this.Ur.getAppWidgetProviderInfo(this), this.Uv)) {
            aY(this.Uu);
        } else {
            this.zV.a(this, this.Uu, this.Ur.getAppWidgetProviderInfo(this), 1);
        }
    }

    private void aY(int i) {
        InstallShortcutReceiver.a(this.Ur.getAppWidgetProviderInfo(this), i, this);
        this.Uv.putInt(al.d.EH, i);
        this.Ur.accept(this.Uv);
        aZ(4);
        finish();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        aZ(1);
        super.onBackPressed();
    }

    @Override // com.android.launcher3.BaseActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i == 1) {
            int intExtra = intent != null ? intent.getIntExtra(al.d.EH, this.Uu) : this.Uu;
            if (i2 == -1) {
                aY(intExtra);
                return;
            } else {
                this.zV.deleteAppWidgetId(intExtra);
                this.Uu = -1;
                return;
            }
        }
        super.onActivityResult(i, i2, intent);
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt(Up, this.Uu);
    }

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
        this.Uu = bundle.getInt(Up, this.Uu);
    }

    private void aZ(int i) {
        gV().a(hd.a(hd.br(i), hd.O(this.Us.getWidgetView()), hd.bp(10)), (Intent) null);
    }
}
