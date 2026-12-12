package com.mimikko.mimikkoui.launcher3.customization.workspace;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Point;
import android.support.annotation.NonNull;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.PagedView;
import com.android.launcher3.Workspace;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.d;
import com.android.launcher3.m;
import com.android.launcher3.util.n;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoCellLayout;
import def.ayt;
import def.azc;
import def.azo;
import def.bae;
import def.bgl;
import def.bjm;
import java.util.ArrayList;

/* loaded from: classes2.dex */
public class MimikkoWorkspace extends Workspace implements a {
    private static final String TAG = "MimikkoWorkspace";
    public static final long ctS = 1000;
    public static final long ctT = -1001;
    private c ctU;
    private boolean ctV;
    private float ctW;
    private float ctX;
    private boolean ctY;
    private bae ctZ;

    public MimikkoWorkspace(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.ctV = false;
        this.ctW = 0.0f;
        this.ctY = false;
        c(context, attributeSet);
        this.ctU = new c(context, this);
    }

    public MimikkoWorkspace(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ctV = false;
        this.ctW = 0.0f;
        this.ctY = false;
        c(context, attributeSet);
        this.ctU = new c(context, this);
    }

    protected void c(Context context, AttributeSet attributeSet) {
        this.ctZ = new bae(context);
        ams();
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public CellLayout a(long j, boolean z, int i) {
        return this.ctU.a(this.Kv, this.Kw, this, z, j, i);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public void a(azc azcVar) {
        CellLayout ami = azcVar.ami();
        if (ami == null) {
            Log.e(TAG, "in removeCellLayout cellLayout is null");
            return;
        }
        long c = c(ami);
        if (c == -1) {
            Log.e(TAG, "in removeCellLayout can not get screenId");
            return;
        }
        getWorkspaceScreens().remove(c);
        getScreenOrder().remove(Long.valueOf(c));
        removeView(ami);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public void b(int i, View view, boolean z) {
        PagedView.LayoutParams lG = generateDefaultLayoutParams();
        lG.GV = true;
        lG.GW = z;
        super.addView(view, i, lG);
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.PagedView, android.view.View
    public void scrollTo(int i, int i2) {
        super.scrollTo(i, i2);
        ayt.alD().bw(getScrollX(), getScrollY());
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.PagedView
    public void kq() {
        super.kq();
        ayt.alD().alE();
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.PagedView
    public void kr() {
        super.kr();
        ayt.alD().alF();
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        ayt.alD().b(motionEvent, getScrollX());
        return super.dispatchTouchEvent(motionEvent);
    }

    public void setStateWithoutAnimation(Workspace.State state) {
        Workspace.State state2 = this.KX;
        this.KX = state;
        boolean z = !state2.shouldUpdateWidget && state.shouldUpdateWidget;
        nt();
        if (z) {
            this.pD.kf();
        }
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.PagedView
    protected void ak(int i) {
        super.ak(i);
        if (getCurrentPage() != i) {
            this.pD.ko();
        }
        if (this.Kw.contains(-200L)) {
            CellLayout u = u(ax(getCurrentPage()));
            if (u instanceof MimikkoCellLayout) {
                Point point = new Point();
                MimikkoCellLayout mimikkoCellLayout = (MimikkoCellLayout) u;
                float b = mimikkoCellLayout.b(point);
                azo.a(this.pD, point, mimikkoCellLayout.amn(), b);
            }
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void at(int i) {
        super.at(i);
        bjm.d("Workspace", "preFlingSnapPage notifyPageSwitched preNextPage=" + i + ", getNextPage=" + getNextPage());
        if (i != getNextPage()) {
            this.pD.kn();
        }
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public Launcher getLauncher() {
        return this.pD;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public c getWorkspacePresenter() {
        return this.ctU;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public boolean isRtl() {
        return this.mIsRtl;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public CellLayout lQ(int i) {
        return (CellLayout) getChildAt(i);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public n<CellLayout> getWorkspaceScreens() {
        return this.Kv;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public void setNeedFreeTouch(boolean z) {
        this.ctV = z;
    }

    public float getCurrentX() {
        return this.Le.tn();
    }

    public long getCurrentPageScreenId() {
        return c(lQ(getCurrentPage()));
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.PagedView, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.ctV) {
            return false;
        }
        long ax = ax(getNextPage());
        if (this.Gj == 0 && ax >= 0 && ax != 1000) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 5) {
                if (motionEvent.getPointerCount() == 2) {
                    this.ctW = C(motionEvent);
                    this.Gc = true;
                }
            } else {
                switch (actionMasked) {
                    case 1:
                    case 3:
                        this.ctW = 0.0f;
                        break;
                    case 2:
                        if (this.ctW > 0.0f && motionEvent.getPointerCount() == 2 && Math.abs(C(motionEvent) - this.ctW) > this.mTouchSlop) {
                            return true;
                        }
                        break;
                }
            }
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // com.android.launcher3.PagedView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 5) {
            if (motionEvent.getPointerCount() == 2) {
                this.ctW = C(motionEvent);
                this.Gc = true;
            }
        } else {
            switch (actionMasked) {
                case 1:
                case 3:
                    this.ctW = 0.0f;
                    break;
                case 2:
                    if (this.ctW > 0.0f && motionEvent.getPointerCount() == 2) {
                        float C = C(motionEvent) / this.ctW;
                        if (ns() && C > 2.5f) {
                            this.pD.ac(true);
                            break;
                        } else if (amq() && C < 0.7f && !nH()) {
                            this.pD.ad(true);
                            break;
                        }
                    }
                    break;
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    private float C(@NonNull MotionEvent motionEvent) {
        float x = motionEvent.getX(1) - motionEvent.getX(0);
        float y = motionEvent.getY(1) - motionEvent.getY(0);
        return (float) Math.sqrt((x * x) + (y * y));
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.a
    public View.OnLongClickListener getOnLongClickListener() {
        return this.mLongClickListener;
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, d dVar) {
        super.a(aVar, dVar);
    }

    @Override // com.android.launcher3.Workspace, com.android.launcher3.dragndrop.b.a
    public void hk() {
        super.hk();
    }

    protected boolean amq() {
        return this.KX == Workspace.State.NORMAL;
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View view, long j) {
        bs(view);
        return super.drawChild(canvas, view, j);
    }

    private boolean amr() {
        for (int i = this.GJ[0]; i <= this.GJ[1]; i++) {
            View ah = ah(i);
            if (ah instanceof CellLayout) {
                long c = c((CellLayout) ah);
                if (c == -1001) {
                    return false;
                }
                if (c == 1000) {
                    return this.ctZ.amI();
                }
            }
        }
        return true;
    }

    private void bs(View view) {
        if (aq(false)) {
            return;
        }
        if (!mV() && amq() && amr()) {
            bt(view);
        } else if (this.ctZ != null) {
            this.ctZ.a(view, this);
        }
    }

    protected void bt(View view) {
        float scrollX = getScrollX();
        float measuredWidth = view.getMeasuredWidth();
        this.ctZ.a(((scrollX + (getMeasuredWidth() / 2)) - (view.getLeft() + (measuredWidth / 2.0f))) / measuredWidth, view);
    }

    protected void ams() {
        setOvershootTension(this.ctZ.amG());
        setScreenSnapDuration(this.ctZ.amH());
    }

    @Override // com.android.launcher3.PagedView
    protected boolean lZ() {
        return this.ctZ.amG() != 0.0f;
    }

    @Override // com.android.launcher3.PagedView
    protected void ma() {
        if (!amr() || !amq()) {
            setOvershootTension(0.0f);
        } else {
            setOvershootTension(this.ctZ.amG());
        }
    }

    @Override // com.android.launcher3.Workspace
    protected void onResume() {
        super.onResume();
        if (this.ctZ.amJ()) {
            ams();
        }
    }

    @Override // com.android.launcher3.Workspace, android.view.View
    protected void onScrollChanged(int i, int i2, int i3, int i4) {
        super.onScrollChanged(i, i2, i3, i4);
        amt();
    }

    private void amt() {
        float f;
        float f2;
        CellLayout servicePage = getServicePage();
        if (servicePage != null) {
            int indexOf = this.Kw.indexOf(-1001L);
            int scrollX = (getScrollX() - am(indexOf)) - an(indexOf);
            float am = am(indexOf + 1) - am(indexOf);
            float f3 = am - scrollX;
            float f4 = f3 / am;
            if (this.mIsRtl) {
                f2 = Math.min(0.0f, f3);
            } else {
                f2 = Math.max(0.0f, f3);
            }
            f = Math.max(0.0f, f4);
        } else {
            f = 0.0f;
            f2 = 0.0f;
        }
        if (Float.compare(f, this.ctX) == 0) {
            return;
        }
        if (f > 0.0f && servicePage.getVisibility() != 0 && !nm()) {
            servicePage.setVisibility(0);
        }
        this.ctX = f;
        if (this.Gr != null) {
            this.Gr.setTranslationX(f2);
        }
    }

    public CellLayout ci(long j) {
        if (this.Kv.containsKey(j) && u(j) != null) {
            throw new RuntimeException("Screen id " + j + " already exists!");
        }
        CellLayout cellLayout = (CellLayout) LayoutInflater.from(this.pD).inflate(ba.m.workspace_screen, (ViewGroup) this, false);
        cellLayout.hp();
        cellLayout.hs();
        cellLayout.ht();
        this.Kv.put(j, cellLayout);
        this.Kw.add(0, Long.valueOf(j));
        b(0, (View) cellLayout, false);
        return cellLayout;
    }

    public CellLayout a(boolean z, long j) {
        int indexOf = this.Kw.indexOf(-201L);
        if (indexOf < 0) {
            indexOf = this.Kw.size();
        }
        return a(z, j, indexOf);
    }

    public CellLayout a(boolean z, long j, int i) {
        if (this.Kv.containsKey(j) && u(j) != null) {
            throw new RuntimeException("Screen id " + j + " already exists!");
        }
        CellLayout cellLayout = (CellLayout) LayoutInflater.from(this.pD).inflate(ba.m.fullscreen_widget, (ViewGroup) this, false);
        cellLayout.setOnLongClickListener(this.pD);
        cellLayout.setOnClickListener(this.pD);
        cellLayout.setSoundEffectsEnabled(false);
        this.Kv.put(j, cellLayout);
        this.Kw.add(i, Long.valueOf(j));
        b(i, cellLayout, z);
        return cellLayout;
    }

    @Override // com.android.launcher3.Workspace
    public void mN() {
        if (this.Kv.containsKey(-200L)) {
            return;
        }
        f(-200L, getChildCount());
    }

    @Override // com.android.launcher3.Workspace
    public CellLayout f(long j, int i) {
        bgl.d(TAG, " insertNewWorkspaceScreenOnEdit screenId = " + j + " , index = " + i);
        if (this.Kv.containsKey(j)) {
            throw new RuntimeException("Screen id " + j + " already exists!");
        }
        MimikkoCellLayout mimikkoCellLayout = (MimikkoCellLayout) LayoutInflater.from(getContext()).inflate(ba.m.workspace_screen_edit, (ViewGroup) this, false);
        mimikkoCellLayout.setState(mJ() ? MimikkoCellLayout.State.EDIT_ADD_EMPTY : MimikkoCellLayout.State.EDIT_ADD_SERVANT);
        mimikkoCellLayout.setWorkSpaceEditClickListener(new MimikkoCellLayout.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace.1
            @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoCellLayout.a
            public void amo() {
                MimikkoWorkspace.this.mT();
                azo.J(MimikkoWorkspace.this.pD);
            }

            @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoCellLayout.a
            public void amp() {
                if (MimikkoWorkspace.this.amu()) {
                    bjm.e(MimikkoWorkspace.TAG, "onClickNewServantScreen");
                    return;
                }
                ((MimikkoLauncher) MimikkoWorkspace.this.pD).b(MimikkoWorkspace.this.a(true, 1000L, MimikkoWorkspace.this.getChildCount() - 1), 1000L);
                MimikkoWorkspace.this.pD.ac(true);
                LauncherModel.a(MimikkoWorkspace.this.pD, (ArrayList<Long>) MimikkoWorkspace.this.Kw);
            }
        });
        mimikkoCellLayout.setSoundEffectsEnabled(false);
        mimikkoCellLayout.hp();
        mimikkoCellLayout.hs();
        int i2 = this.pD.gT().vm;
        mimikkoCellLayout.setPadding(i2, 0, i2, this.pD.gT().vn);
        this.Kv.put(j, mimikkoCellLayout);
        this.Kw.add(i, Long.valueOf(j));
        addView(mimikkoCellLayout, i);
        return mimikkoCellLayout;
    }

    @Override // com.android.launcher3.Workspace
    public void mQ() {
        if (!this.pD.jG() && this.Kv.containsKey(-200L)) {
            if (getNextPage() == this.Kw.indexOf(-200L)) {
                u(getNextPage() - 1, 400);
                a(400, 150, (Runnable) null, true);
            } else {
                u(getNextPage(), 0);
                a(0, 150, (Runnable) null, true);
            }
        }
    }

    @Override // com.android.launcher3.Workspace
    protected void a(int i, int i2, final Runnable runnable, final boolean z) {
        PropertyValuesHolder ofFloat = PropertyValuesHolder.ofFloat("alpha", 0.0f);
        PropertyValuesHolder ofFloat2 = PropertyValuesHolder.ofFloat("backgroundAlpha", 0.0f);
        final CellLayout cellLayout = this.Kv.get(-200L);
        this.Kx = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.workspace.-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU
            @Override // java.lang.Runnable
            public final void run() {
                MimikkoWorkspace.this.d(cellLayout, z);
            }
        };
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(cellLayout, ofFloat, ofFloat2);
        ofPropertyValuesHolder.setDuration(i2);
        ofPropertyValuesHolder.setStartDelay(i);
        ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (MimikkoWorkspace.this.Kx != null) {
                    MimikkoWorkspace.this.Kx.run();
                }
                if (runnable != null) {
                    runnable.run();
                }
            }
        });
        ofPropertyValuesHolder.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(CellLayout cellLayout, boolean z) {
        if (this.Kv.containsKey(-200L)) {
            this.Kv.remove(-200L);
            this.Kw.remove((Object) (-200L));
            removeView(cellLayout);
        }
    }

    @Override // com.android.launcher3.Workspace
    public long mT() {
        if (this.pD.jG()) {
            return -1L;
        }
        long j = al.e.a(getContext().getContentResolver(), al.e.ES).getLong("value");
        e(j, getChildCount() - 1);
        LauncherModel.a(this.pD, this.Kw);
        return j;
    }

    protected boolean amu() {
        return this.Kv.containsKey(1000L);
    }

    @Override // com.android.launcher3.Workspace
    protected CellLayout getServantPage() {
        return this.Kv.get(1000L);
    }

    @Override // com.android.launcher3.Workspace
    protected CellLayout getServicePage() {
        return this.Kv.get(-1001L);
    }

    @Override // com.android.launcher3.PagedView
    protected boolean w(@NonNull View view) {
        return view != u(-200L);
    }

    @Override // com.android.launcher3.PagedView
    protected boolean ao(int i) {
        return (nm() && ah(i) == getServicePage()) ? false : true;
    }

    public void setOverviewModeAllDrag(boolean z) {
        this.ctY = z;
    }

    public boolean amv() {
        return ns() && this.ctY;
    }

    @Override // com.android.launcher3.Workspace
    public boolean nn() {
        return super.nn() || amv();
    }
}
