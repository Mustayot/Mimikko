package com.android.launcher3.allapps;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Property;
import android.util.SparseIntArray;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;
import com.android.launcher3.BaseRecyclerView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.aa;
import com.android.launcher3.allapps.e;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.graphics.DrawableFactory;
import com.android.launcher3.k;
import com.android.launcher3.touch.SwipeDetector;
import def.gr;
import def.he;
import def.hl;
import java.util.List;

/* loaded from: classes.dex */
public class AllAppsRecyclerView extends BaseRecyclerView implements he.a {
    public static final Property<AllAppsRecyclerView, Float> Pk = new Property<AllAppsRecyclerView, Float>(Float.class, "appsRecyclerViewContentTransY") { // from class: com.android.launcher3.allapps.AllAppsRecyclerView.1
        @Override // android.util.Property
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Float get(AllAppsRecyclerView allAppsRecyclerView) {
            return Float.valueOf(allAppsRecyclerView.getContentTranslationY());
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(AllAppsRecyclerView allAppsRecyclerView, Float f) {
            allAppsRecyclerView.setContentTranslationY(f.floatValue());
        }
    };
    private e NW;
    private int Od;
    private gr Of;
    private c Pc;
    private SparseIntArray Pd;
    private SparseIntArray Pe;
    private com.android.launcher3.allapps.a Pf;
    private int Pg;
    private a Ph;
    private SwipeDetector Pi;
    private float Pj;

    @Override // android.view.View
    protected float getBottomFadingEdgeStrength() {
        return 0.0f;
    }

    @Override // android.view.View
    protected boolean isPaddingOffsetRequired() {
        return true;
    }

    public AllAppsRecyclerView(Context context) {
        this(context, null);
    }

    public AllAppsRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AllAppsRecyclerView(Context context, AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, 0);
    }

    public AllAppsRecyclerView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i);
        this.Pd = new SparseIntArray();
        this.Pe = new SparseIntArray();
        this.Pj = 0.0f;
        Resources resources = getResources();
        addOnItemTouchListener(this);
        this.Pg = resources.getDimensionPixelSize(ba.g.all_apps_empty_search_bg_top_offset);
        this.Ph = new a();
        this.Pi = new SwipeDetector(getContext(), this.Ph, SwipeDetector.ako);
        this.Pi.d(3, true);
    }

    public void setSpringAnimationHandler(gr grVar) {
        this.Of = grVar;
        addOnScrollListener(new b());
    }

    @Override // android.support.v7.widget.RecyclerView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        this.Pi.onTouchEvent(motionEvent);
        if (this.Of != null) {
            this.Of.addMovement(motionEvent);
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setApps(e eVar) {
        this.NW = eVar;
        this.Pc = new c(this, eVar);
    }

    public e getApps() {
        return this.NW;
    }

    public void setNumAppsPerRow(k kVar, int i) {
        this.Od = i;
        RecyclerView.RecycledViewPool recycledViewPool = getRecycledViewPool();
        int ceil = (int) Math.ceil(kVar.vc / kVar.wa);
        recycledViewPool.setMaxRecycledViews(8, 1);
        recycledViewPool.setMaxRecycledViews(32, 1);
        recycledViewPool.setMaxRecycledViews(16, 1);
        recycledViewPool.setMaxRecycledViews(2, ceil * this.Od);
        recycledViewPool.setMaxRecycledViews(4, this.Od);
        recycledViewPool.setMaxRecycledViews(64, 1);
    }

    public void f(AllAppsGridAdapter allAppsGridAdapter) {
        int i = allAppsGridAdapter.onCreateViewHolder(this, 2).itemView.getLayoutParams().height;
        this.Pd.put(2, i);
        this.Pd.put(4, i);
        int makeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getResources().getDisplayMetrics().widthPixels, Integer.MIN_VALUE);
        int makeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(getResources().getDisplayMetrics().heightPixels, Integer.MIN_VALUE);
        a(allAppsGridAdapter, makeMeasureSpec, makeMeasureSpec2, 64, 32);
        a(allAppsGridAdapter, makeMeasureSpec, makeMeasureSpec2, 16);
        a(allAppsGridAdapter, makeMeasureSpec, makeMeasureSpec2, 8);
    }

    private void a(AllAppsGridAdapter allAppsGridAdapter, int i, int i2, int... iArr) {
        View view = allAppsGridAdapter.onCreateViewHolder(this, iArr[0]).itemView;
        view.measure(i, i2);
        for (int i3 : iArr) {
            this.Pd.put(i3, view.getMeasuredHeight());
        }
    }

    public void nR() {
        if (this.rq != null) {
            this.rq.tu();
        }
        scrollToPosition(0);
    }

    @Override // android.support.v7.widget.RecyclerView, android.view.View
    public void onDraw(Canvas canvas) {
        if (this.Pf != null && this.Pf.getAlpha() > 0) {
            this.Pf.draw(canvas);
        }
        super.onDraw(canvas);
    }

    @Override // com.android.launcher3.BaseRecyclerView, android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        canvas.translate(0.0f, this.Pj);
        super.dispatchDraw(canvas);
        canvas.translate(0.0f, -this.Pj);
    }

    public float getContentTranslationY() {
        return this.Pj;
    }

    public void setContentTranslationY(float f) {
        this.Pj = f;
        invalidate();
    }

    @Override // android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return drawable == this.Pf || super.verifyDrawable(drawable);
    }

    @Override // android.support.v7.widget.RecyclerView, android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        nT();
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
        int childPosition;
        if (this.NW.oi()) {
            fVar2.containerType = 8;
            return;
        }
        if ((view instanceof BubbleTextView) && (childPosition = getChildPosition((BubbleTextView) view)) != -1) {
            e.a aVar = this.NW.of().get(childPosition);
            if (aVar.Qq == 4) {
                fVar2.containerType = 7;
                fVar.alL = aVar.Qt;
                return;
            }
        }
        fVar2.containerType = 4;
    }

    public void nS() {
        nR();
        if (this.NW.ok()) {
            if (this.Pf == null) {
                this.Pf = DrawableFactory.get(getContext()).getAllAppsBackground(getContext());
                this.Pf.setAlpha(0);
                this.Pf.setCallback(this);
                nT();
            }
            this.Pf.g(1.0f, 150);
            return;
        }
        if (this.Pf != null) {
            this.Pf.G(0.0f);
        }
    }

    @Override // android.support.v7.widget.RecyclerView, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        this.Pi.onTouchEvent(motionEvent);
        boolean z = super.onInterceptTouchEvent(motionEvent) || this.Ph.lQ();
        if (!z && motionEvent.getAction() == 0 && this.Pf != null && this.Pf.getAlpha() > 0 && bf.Jv) {
            this.Pf.setHotspot(motionEvent.getX(), motionEvent.getY());
        }
        return z;
    }

    @Override // com.android.launcher3.BaseRecyclerView
    public String m(float f) {
        if (this.NW.og() == 0) {
            return "";
        }
        LinearLayoutManager linearLayoutManager = (LinearLayoutManager) getLayoutManager();
        for (int findFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition(); findFirstVisibleItemPosition < linearLayoutManager.findLastVisibleItemPosition(); findFirstVisibleItemPosition++) {
            View findViewByPosition = linearLayoutManager.findViewByPosition(findFirstVisibleItemPosition);
            if (findViewByPosition instanceof TextView) {
                Log.d("AllAppsRecyclerView", "v.text = " + ((Object) ((TextView) findViewByPosition).getText()));
            }
        }
        stopScroll();
        List<e.b> oe = this.NW.oe();
        e.b bVar = oe.get(0);
        int i = 1;
        while (i < oe.size()) {
            e.b bVar2 = oe.get(i);
            if (bVar2.Qx > f) {
                break;
            }
            i++;
            bVar = bVar2;
        }
        this.Pc.a(getCurrentScrollY(), getAvailableScrollHeight(), bVar);
        return bVar.Qr;
    }

    @Override // com.android.launcher3.BaseRecyclerView
    public void hb() {
        super.hb();
        this.Pc.hb();
    }

    @Override // android.support.v7.widget.RecyclerView
    public void setAdapter(RecyclerView.Adapter adapter) {
        super.setAdapter(adapter);
        adapter.registerAdapterDataObserver(new RecyclerView.AdapterDataObserver() { // from class: com.android.launcher3.allapps.AllAppsRecyclerView.2
            @Override // android.support.v7.widget.RecyclerView.AdapterDataObserver
            public void onChanged() {
                AllAppsRecyclerView.this.Pe.clear();
            }
        });
        this.Pc.a((AllAppsGridAdapter) adapter);
    }

    @Override // android.view.View
    protected int getTopPaddingOffset() {
        return -getPaddingTop();
    }

    @Override // com.android.launcher3.BaseRecyclerView
    public void M(int i) {
        int min;
        if (this.NW.of().isEmpty() || this.Od == 0) {
            this.rq.setThumbOffsetY(-1);
            return;
        }
        int currentScrollY = getCurrentScrollY();
        if (currentScrollY < 0) {
            this.rq.setThumbOffsetY(-1);
            return;
        }
        int availableScrollBarHeight = getAvailableScrollBarHeight();
        int availableScrollHeight = getAvailableScrollHeight();
        if (availableScrollHeight <= 0) {
            this.rq.setThumbOffsetY(-1);
            return;
        }
        if (this.rq.tw()) {
            if (this.rq.tv()) {
                return;
            }
            int i2 = (int) ((currentScrollY / availableScrollHeight) * availableScrollBarHeight);
            int thumbOffsetY = this.rq.getThumbOffsetY();
            int i3 = i2 - thumbOffsetY;
            if (i3 * i > 0.0f) {
                if (i < 0) {
                    min = thumbOffsetY + Math.max((int) ((i * thumbOffsetY) / i2), i3);
                } else {
                    min = thumbOffsetY + Math.min((int) ((i * (availableScrollBarHeight - thumbOffsetY)) / (availableScrollBarHeight - i2)), i3);
                }
                int max = Math.max(0, Math.min(availableScrollBarHeight, min));
                this.rq.setThumbOffsetY(max);
                if (i2 == max) {
                    this.rq.tu();
                    return;
                }
                return;
            }
            this.rq.setThumbOffsetY(thumbOffsetY);
            return;
        }
        h(currentScrollY, availableScrollHeight);
    }

    @Override // com.android.launcher3.BaseRecyclerView
    public boolean ha() {
        return !this.NW.oi();
    }

    @Override // com.android.launcher3.BaseRecyclerView
    public int getCurrentScrollY() {
        View childAt;
        int childPosition;
        if (this.NW.of().isEmpty() || this.Od == 0 || getChildCount() == 0 || (childPosition = getChildPosition((childAt = getChildAt(0)))) == -1) {
            return -1;
        }
        return getPaddingTop() + z(childPosition, getLayoutManager().getDecoratedTop(childAt));
    }

    public int z(int i, int i2) {
        List<e.a> of = this.NW.of();
        e.a aVar = i < of.size() ? of.get(i) : null;
        int i3 = this.Pe.get(i, -1);
        if (i3 < 0) {
            int i4 = 0;
            for (int i5 = 0; i5 < i; i5++) {
                e.a aVar2 = of.get(i5);
                if (AllAppsGridAdapter.aJ(aVar2.Qq)) {
                    if (aVar != null && aVar.Qq == aVar2.Qq && aVar.Qs == aVar2.Qs) {
                        break;
                    }
                    if (aVar2.Qt == 0) {
                        i4 += this.Pd.get(aVar2.Qq, 0);
                    }
                } else {
                    i4 += this.Pd.get(aVar2.Qq, 0);
                }
            }
            this.Pe.put(i, i4);
            i3 = i4;
        }
        return i3 - i2;
    }

    @Override // com.android.launcher3.BaseRecyclerView
    protected int getAvailableScrollHeight() {
        return ((getPaddingTop() + z(this.NW.of().size(), 0)) - getHeight()) + getPaddingBottom();
    }

    private void nT() {
        if (this.Pf == null) {
            return;
        }
        int measuredWidth = (getMeasuredWidth() - this.Pf.getIntrinsicWidth()) / 2;
        int i = this.Pg;
        this.Pf.setBounds(measuredWidth, i, this.Pf.getIntrinsicWidth() + measuredWidth, this.Pf.getIntrinsicHeight() + i);
    }

    private class b extends RecyclerView.OnScrollListener {
        private b() {
        }

        @Override // android.support.v7.widget.RecyclerView.OnScrollListener
        public void onScrolled(RecyclerView recyclerView, int i, int i2) {
            if (AllAppsRecyclerView.this.Ph.lQ()) {
                return;
            }
            if (i2 < 0 && !AllAppsRecyclerView.this.canScrollVertically(-1)) {
                AllAppsRecyclerView.this.Of.h(0.0f, 1);
            } else {
                if (i2 <= 0 || AllAppsRecyclerView.this.canScrollVertically(1)) {
                    return;
                }
                AllAppsRecyclerView.this.Of.h(0.0f, -1);
            }
        }
    }

    private class a implements SwipeDetector.b {
        private static final float Pm = 5000.0f;
        private static final float Pn = 0.07f;
        private boolean Po;
        private float Pp;
        private boolean Pq;
        private int Pr;

        @Override // com.android.launcher3.touch.SwipeDetector.b
        public void aD(boolean z) {
        }

        private a() {
            this.Pp = 0.0f;
        }

        @Override // com.android.launcher3.touch.SwipeDetector.b
        public boolean j(float f, float f2) {
            boolean z = true;
            boolean z2 = f > 0.0f;
            if (z2) {
                if (!this.Pq) {
                    this.Pr = AllAppsRecyclerView.this.getCurrentScrollY();
                    this.Pq = true;
                }
            } else {
                this.Pq = false;
            }
            boolean z3 = this.Po;
            if (AllAppsRecyclerView.this.rq.tv() || ((AllAppsRecyclerView.this.canScrollVertically(1) || f >= 0.0f) && (AllAppsRecyclerView.this.canScrollVertically(-1) || !z2 || this.Pr == 0))) {
                z = false;
            }
            this.Po = z;
            if (z3 && !this.Po) {
                aE(false);
            } else if (this.Po) {
                if (Float.compare(this.Pp, 0.0f) == 0) {
                    this.Pp = f;
                }
                AllAppsRecyclerView.this.setContentTranslationY(I(f - this.Pp));
            }
            return this.Po;
        }

        @Override // com.android.launcher3.touch.SwipeDetector.b
        public void b(float f, boolean z) {
            aE(this.Po);
        }

        private void aE(boolean z) {
            float contentTranslationY = AllAppsRecyclerView.this.getContentTranslationY();
            if (Float.compare(contentTranslationY, 0.0f) != 0) {
                if (z) {
                    AllAppsRecyclerView.this.Of.a(0.0f, -1, -((contentTranslationY / I(AllAppsRecyclerView.this.getHeight())) * Pm));
                }
                ObjectAnimator.ofFloat(AllAppsRecyclerView.this, AllAppsRecyclerView.Pk, 0.0f).setDuration(100L).start();
            }
            this.Po = false;
            this.Pp = 0.0f;
            this.Pr = 0;
            this.Pq = false;
        }

        public boolean lQ() {
            return this.Po;
        }

        private float I(float f) {
            return com.android.launcher3.touch.a.i(f, AllAppsRecyclerView.this.getHeight());
        }
    }
}
