package com.android.launcher3.widget;

import android.content.Context;
import android.graphics.Point;
import android.support.v7.widget.LinearLayoutManager;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;
import com.android.launcher3.BaseContainerView;
import com.android.launcher3.DeleteDropTarget;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.l;
import com.android.launcher3.m;
import com.android.launcher3.model.p;
import com.android.launcher3.util.r;
import com.android.launcher3.util.u;
import def.hl;
import java.util.List;

/* loaded from: classes.dex */
public class WidgetsContainerView extends BaseContainerView implements View.OnClickListener, View.OnLongClickListener, l {
    private static final boolean LOGD = false;
    private static final String TAG = "WidgetsContainerView";
    private WidgetsRecyclerView apn;
    private h apo;
    private Toast apq;
    Launcher pD;

    @Override // com.android.launcher3.l
    public float getIntrinsicIconScaleFactor() {
        return 0.0f;
    }

    @Override // com.android.launcher3.l
    public boolean ip() {
        return true;
    }

    @Override // com.android.launcher3.l
    public boolean iq() {
        return false;
    }

    public WidgetsContainerView(Context context) {
        this(context, null);
    }

    public WidgetsContainerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public WidgetsContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.pD = Launcher.S(context);
        ad T = ad.T(context);
        this.apo = new h(context, LayoutInflater.from(context), T.kz(), new com.android.launcher3.compat.a(context), this, this, new g(T.kw()));
        this.apo.tC();
    }

    @Override // com.android.launcher3.BaseContainerView
    public View getTouchDelegateTargetView() {
        return this.apn;
    }

    @Override // com.android.launcher3.BaseContainerView, android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.apn = (WidgetsRecyclerView) getContentView().findViewById(ba.j.widgets_list_view);
        this.apn.setAdapter(this.apo);
        this.apn.setLayoutManager(new LinearLayoutManager(getContext()));
    }

    public void nR() {
        this.apn.scrollToPosition(0);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.pD.jN() && !this.pD.jt().mV() && (view instanceof WidgetCell)) {
            tB();
        }
    }

    public void tB() {
        if (this.apq != null) {
            this.apq.cancel();
        }
        if (bf.Jv) {
            this.apq = Toast.makeText(getContext(), bf.a(getContext().getText(ba.q.long_press_widget_to_add), getContext().getString(ba.q.long_accessible_way_to_add)), 0);
            this.apq.show();
        }
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        if (this.pD.jN()) {
            return U(view);
        }
        return false;
    }

    public boolean U(View view) {
        if (!this.pD.jt().mV() && this.pD.je()) {
            return V(view);
        }
        return false;
    }

    private boolean V(View view) {
        if (view instanceof WidgetCell) {
            if (!a((WidgetCell) view)) {
                return false;
            }
        } else {
            Log.e(TAG, "Unexpected dragging view: " + view);
        }
        if (!this.pD.jC().isDragging()) {
            return true;
        }
        this.pD.jP();
        return true;
    }

    private boolean a(WidgetCell widgetCell) {
        WidgetImageView widgetImageView = (WidgetImageView) widgetCell.findViewById(ba.j.widget_preview);
        if (widgetImageView.getBitmap() == null) {
            return false;
        }
        int[] iArr = new int[2];
        this.pD.jq().a(widgetImageView, iArr);
        new c(widgetCell).a(widgetImageView.getBitmapBounds(), widgetImageView.getBitmap().getWidth(), widgetImageView.getWidth(), new Point(iArr[0], iArr[1]), this, new com.android.launcher3.dragndrop.d());
        return true;
    }

    @Override // com.android.launcher3.l
    public void a(View view, m.a aVar, boolean z, boolean z2) {
        if (z || !z2 || (view != this.pD.jt() && !(view instanceof DeleteDropTarget) && !(view instanceof Folder))) {
            this.pD.a(true, 500, (Runnable) null);
        }
        this.pD.ae(false);
        if (z2) {
            return;
        }
        aVar.wq = false;
    }

    public void setWidgets(r<com.android.launcher3.model.l, p> rVar) {
        this.apo.setWidgets(rVar);
        View findViewById = getContentView().findViewById(ba.j.loader);
        if (findViewById != null) {
            ((ViewGroup) getContentView()).removeView(findViewById);
        }
    }

    public boolean isEmpty() {
        return this.apo.getItemCount() == 0;
    }

    public List<p> a(u uVar) {
        return this.apo.f(uVar);
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
        fVar2.containerType = 5;
    }
}
