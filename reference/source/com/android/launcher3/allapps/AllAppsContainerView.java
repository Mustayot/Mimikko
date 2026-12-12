package com.android.launcher3.allapps;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.support.v7.widget.LinearLayoutManager;
import android.text.Selection;
import android.text.SpannableStringBuilder;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.BaseContainerView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.DeleteDropTarget;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.az;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.k;
import com.android.launcher3.l;
import com.android.launcher3.m;
import com.android.launcher3.util.u;
import com.android.launcher3.w;
import def.gr;
import def.gz;
import def.hl;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
public class AllAppsContainerView extends BaseContainerView implements View.OnLongClickListener, l, w {
    private final e NW;
    private final AllAppsGridAdapter NX;
    private final LinearLayoutManager NY;
    private AllAppsRecyclerView NZ;
    private g Oa;
    private View Ob;
    private SpannableStringBuilder Oc;
    private int Od;
    private int Oe;
    private gr Of;
    private final Launcher pD;

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
    }

    @Override // com.android.launcher3.l
    public boolean ip() {
        return true;
    }

    @Override // com.android.launcher3.l
    public boolean iq() {
        return false;
    }

    public AllAppsContainerView(Context context) {
        this(context, null);
    }

    public AllAppsContainerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AllAppsContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.Oc = null;
        this.pD = Launcher.S(context);
        this.NW = new e(context);
        this.NX = new AllAppsGridAdapter(this.pD, this.NW, this.pD, this);
        this.Of = this.NX.getSpringAnimationHandler();
        this.NW.g(this.NX);
        this.NY = this.NX.nQ();
        this.Oc = new SpannableStringBuilder();
        Selection.setSelection(this.Oc, 0);
    }

    @Override // com.android.launcher3.BaseContainerView
    protected void a(int i, int i2, int i3, int i4) {
        if (this.pD.gT().ih()) {
            getRevealView().setBackground(new InsetDrawable(this.rm, i, i2, i3, i4));
            getContentView().setBackground(new InsetDrawable((Drawable) new ColorDrawable(0), i, i2, i3, i4));
        } else {
            getRevealView().setBackground(this.rm);
        }
    }

    public void setPredictedApps(List<com.android.launcher3.util.c<com.android.launcher3.e>> list) {
        this.NW.setPredictedApps(list);
    }

    public void setApps(List<com.android.launcher3.e> list) {
        this.NW.setApps(list);
    }

    public void k(List<com.android.launcher3.e> list) {
        this.NW.k(list);
        this.Oa.ot();
    }

    public void b(az azVar) {
        int childCount = this.NZ.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.NZ.getChildAt(i);
            if ((childAt instanceof BubbleTextView) && childAt.getTag() == azVar) {
                ((BubbleTextView) childAt).N(azVar.level);
            }
        }
    }

    public void l(List<com.android.launcher3.e> list) {
        this.NW.l(list);
        this.Oa.ot();
    }

    public boolean o(MotionEvent motionEvent) {
        if (this.pD.jq().a(this.Ob, motionEvent)) {
            return true;
        }
        int[] iArr = {(int) motionEvent.getX(), (int) motionEvent.getY()};
        bf.a(this.NZ.getScrollBar(), this.pD.jq(), iArr);
        return !this.NZ.getScrollBar().C(iArr[0], iArr[1]) && this.NZ.getCurrentScrollY() == 0;
    }

    public void reset() {
        this.NZ.nR();
        this.Oa.reset();
    }

    @Override // com.android.launcher3.BaseContainerView, android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        getContentView().setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.android.launcher3.allapps.AllAppsContainerView.1
            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view, boolean z) {
                if (z) {
                    AllAppsContainerView.this.NZ.requestFocus();
                }
            }
        });
        this.NZ = (AllAppsRecyclerView) findViewById(ba.j.apps_list_view);
        this.NZ.setApps(this.NW);
        this.NZ.setLayoutManager(this.NY);
        this.NZ.setAdapter(this.NX);
        this.NZ.setHasFixedSize(true);
        this.NZ.setItemAnimator(null);
        this.NZ.setSpringAnimationHandler(this.Of);
        this.Ob = findViewById(ba.j.search_container_all_apps);
        this.Oa = (g) this.Ob;
        this.Oa.a(this.NW, this.NZ);
        gz gzVar = new gz(this.NZ);
        this.NZ.addItemDecoration(gzVar);
        this.NZ.f(this.NX);
        this.NX.a(gzVar.qY());
        getRevealView().setVisibility(0);
        getContentView().setVisibility(0);
        getContentView().setBackground(null);
    }

    public g getSearchUiManager() {
        return this.Oa;
    }

    @Override // com.android.launcher3.BaseContainerView
    public View getTouchDelegateTargetView() {
        return this.NZ;
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        k gT = this.pD.gT();
        gT.ia();
        if (this.Od != gT.uT.numColumns || this.Oe != gT.uT.numColumns) {
            this.Od = gT.uT.numColumns;
            this.Oe = gT.uT.numColumns;
            this.NZ.setNumAppsPerRow(gT, this.Od);
            this.NX.aK(this.Od);
            this.NW.A(this.Od, this.Oe);
        }
        super.onMeasure(i, i2);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        this.Oa.a(keyEvent);
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(final View view) {
        if (!this.pD.jM() || this.pD.jt().mV() || !this.pD.je() || this.pD.jC().isDragging()) {
            return false;
        }
        final com.android.launcher3.dragndrop.b jC = this.pD.jC();
        jC.a(new b.a() { // from class: com.android.launcher3.allapps.AllAppsContainerView.2
            @Override // com.android.launcher3.dragndrop.b.a
            public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
                view.setVisibility(4);
            }

            @Override // com.android.launcher3.dragndrop.b.a
            public void hk() {
                view.setVisibility(0);
                jC.b(this);
            }
        });
        this.pD.jt().a(view, this, new com.android.launcher3.dragndrop.d());
        return false;
    }

    @Override // com.android.launcher3.l
    public float getIntrinsicIconScaleFactor() {
        k gT = this.pD.gT();
        return gT.wa / gT.vy;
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

    @Override // com.android.launcher3.w
    public void setInsets(Rect rect) {
        k gT = this.pD.gT();
        this.NZ.setPadding(this.NZ.getPaddingLeft(), this.NZ.getPaddingTop(), this.NZ.getPaddingRight(), rect.bottom);
        if (gT.ih()) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) getLayoutParams();
            marginLayoutParams.leftMargin = rect.left;
            marginLayoutParams.topMargin = rect.top;
            marginLayoutParams.rightMargin = rect.right;
            setLayoutParams(marginLayoutParams);
            return;
        }
        View findViewById = findViewById(ba.j.nav_bar_bg);
        ViewGroup.LayoutParams layoutParams = findViewById.getLayoutParams();
        layoutParams.height = rect.bottom;
        findViewById.setLayoutParams(layoutParams);
    }

    public void c(Set<u> set) {
        u uVar = new u(null, null);
        int childCount = this.NZ.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.NZ.getChildAt(i);
            if ((childAt instanceof BubbleTextView) && (childAt.getTag() instanceof aa)) {
                aa aaVar = (aa) childAt.getTag();
                if (uVar.v(aaVar) && set.contains(uVar)) {
                    ((BubbleTextView) childAt).a(aaVar, true);
                }
            }
        }
    }

    public gr getSpringAnimationHandler() {
        return this.Of;
    }
}
