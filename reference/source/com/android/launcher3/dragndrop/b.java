package com.android.launcher3.dragndrop;

import android.content.ComponentName;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.IBinder;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.dragndrop.c;
import com.android.launcher3.l;
import com.android.launcher3.m;
import com.android.launcher3.util.ae;
import com.android.launcher3.util.k;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: DragController.java */
/* loaded from: classes.dex */
public class b implements c.a, ae {
    private static final boolean UF = false;
    private InputMethodManager QC;
    private e UG;
    private d UK;
    private int UL;
    private int UM;
    private m.a UO;
    private IBinder UR;
    private View US;
    private m UT;
    private boolean UY;
    Launcher pD;
    private Rect UH = new Rect();
    private final int[] UI = new int[2];
    private c UJ = null;
    private ArrayList<m> UQ = new ArrayList<>();
    private ArrayList<a> mListeners = new ArrayList<>();
    int[] UU = new int[2];
    long UV = -1;
    int UW = 0;
    private int[] st = new int[2];
    private Rect UX = new Rect();

    /* compiled from: DragController.java */
    public interface a {
        void a(m.a aVar, d dVar);

        void hk();
    }

    public b(Launcher launcher) {
        this.pD = launcher;
        this.UG = new e(launcher);
    }

    public DragView a(Bitmap bitmap, int i, int i2, l lVar, aa aaVar, Point point, Rect rect, float f, d dVar) {
        if (bf.Jt) {
            ((InputMethodManager) this.pD.getSystemService(InputMethodManager.class)).hideSoftInputFromWindow(this.UR, 0);
        } else {
            this.QC = (InputMethodManager) this.pD.getSystemService("input_method");
            this.QC.hideSoftInputFromWindow(this.UR, 0);
        }
        this.UK = dVar;
        if (this.UK.VM != null) {
            this.UL = this.UK.VM.x;
            this.UM = this.UK.VM.y;
        }
        int i3 = this.UL - i;
        int i4 = this.UM - i2;
        int i5 = rect == null ? 0 : rect.left;
        int i6 = rect == null ? 0 : rect.top;
        this.UT = null;
        this.UO = new m.a();
        this.UY = (this.UK.VN == null || this.UK.VN.d(0.0d)) ? false : true;
        float dimensionPixelSize = this.UY ? this.pD.getResources().getDimensionPixelSize(ba.g.pre_drag_view_scale) : 0.0f;
        m.a aVar = this.UO;
        DragView dragView = new DragView(this.pD, bitmap, i3, i4, f, dimensionPixelSize);
        aVar.wk = dragView;
        dragView.setItemInfo(aaVar);
        this.UO.wj = false;
        if (this.UK.VL) {
            this.UO.wh = bitmap.getWidth() / 2;
            this.UO.wi = bitmap.getHeight() / 2;
            this.UO.wo = true;
        } else {
            this.UO.wh = this.UL - (i + i5);
            this.UO.wi = this.UM - (i2 + i6);
            this.UO.wr = com.android.launcher3.accessibility.c.G(dragView);
            this.UJ = c.a(this.pD, this, this.UO, this.UK);
        }
        this.UO.wn = lVar;
        this.UO.wl = aaVar;
        this.UO.wm = new aa();
        this.UO.wm.c(aaVar);
        if (point != null) {
            dragView.setDragVisualizeOffset(new Point(point));
        }
        if (rect != null) {
            dragView.setDragRegion(new Rect(rect));
        }
        this.pD.jq().performHapticFeedback(0);
        dragView.show(this.UL, this.UM);
        this.UW = 0;
        if (!this.UY) {
            pj();
        } else if (this.UK.VN != null) {
            this.UK.VN.i(this.UO);
        }
        this.UU[0] = this.UL;
        this.UU[1] = this.UM;
        D(this.UL, this.UM);
        this.pD.gV().ri();
        return dragView;
    }

    private void pj() {
        if (this.UK.VN != null) {
            this.UK.VN.a(this.UO, true);
        }
        this.UY = false;
        Iterator it = new ArrayList(this.mListeners).iterator();
        while (it.hasNext()) {
            ((a) it.next()).a(this.UO, this.UK);
        }
    }

    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return this.UJ != null;
    }

    public boolean isDragging() {
        return this.UJ != null || (this.UK != null && this.UK.VL);
    }

    public void pk() {
        if (isDragging()) {
            if (this.UT != null) {
                this.UT.c(this.UO);
            }
            this.UO.wq = false;
            this.UO.cancelled = true;
            this.UO.wj = true;
            if (!this.UY) {
                this.UO.wn.a((View) null, this.UO, false, false);
            }
        }
        endDrag();
    }

    public void c(k kVar) {
        ComponentName iQ;
        if (this.UO != null) {
            aa aaVar = this.UO.wl;
            if ((aaVar instanceof bb) && (iQ = aaVar.iQ()) != null && kVar.a(aaVar, iQ)) {
                pk();
            }
        }
    }

    private void endDrag() {
        if (isDragging()) {
            this.UJ = null;
            boolean z = false;
            if (this.UO.wk != null) {
                z = this.UO.wq;
                if (!z) {
                    this.UO.wk.remove();
                } else if (this.UY) {
                    a(null, null, -1);
                }
                this.UO.wk = null;
            }
            if (!z) {
                pl();
            }
        }
        this.UG.releaseVelocityTracker();
    }

    public void a(final Runnable runnable, final View view, int i) {
        this.UO.wk.a(this.UL, this.UM, new Runnable() { // from class: com.android.launcher3.dragndrop.b.1
            @Override // java.lang.Runnable
            public void run() {
                if (view != null) {
                    view.setVisibility(0);
                }
                if (runnable != null) {
                    runnable.run();
                }
            }
        }, i);
    }

    private void pl() {
        if (this.UY && this.UK.VN != null) {
            this.UK.VN.a(this.UO, false);
        }
        this.UY = false;
        this.UK = null;
        Iterator it = new ArrayList(this.mListeners).iterator();
        while (it.hasNext()) {
            ((a) it.next()).hk();
        }
    }

    void a(DragView dragView) {
        dragView.remove();
        if (this.UO.wq) {
            pl();
        }
    }

    private int[] l(float f, float f2) {
        this.pD.jq().getLocalVisibleRect(this.UX);
        this.st[0] = (int) Math.max(this.UX.left, Math.min(f, this.UX.right - 1));
        this.st[1] = (int) Math.max(this.UX.top, Math.min(f2, this.UX.bottom - 1));
        return this.st;
    }

    public long pm() {
        if (this.UJ != null) {
            return System.currentTimeMillis();
        }
        return this.UV;
    }

    public void pn() {
        this.UV = -1L;
    }

    @Override // com.android.launcher3.dragndrop.c.a
    public void m(float f, float f2) {
        int[] l = l(f, f2);
        D(l[0], l[1]);
    }

    @Override // com.android.launcher3.dragndrop.c.a
    public void po() {
        if (this.UT != null) {
            this.UT.c(this.UO);
            this.UT = null;
        }
    }

    @Override // com.android.launcher3.dragndrop.c.a
    public void n(float f, float f2) {
        m e;
        Runnable j = this.UG.j(this.UO);
        if (j != null) {
            e = this.UG.pB();
        } else {
            e = e((int) f, (int) f2, this.UI);
        }
        a(e, j);
        endDrag();
    }

    @Override // com.android.launcher3.dragndrop.c.a
    public void pp() {
        pk();
    }

    @Override // com.android.launcher3.util.ae
    public boolean e(MotionEvent motionEvent) {
        if (this.UK != null && this.UK.VL) {
            return false;
        }
        this.UG.s(motionEvent);
        int action = motionEvent.getAction();
        int[] l = l(motionEvent.getX(), motionEvent.getY());
        int i = l[0];
        int i2 = l[1];
        switch (action) {
            case 0:
                this.UL = i;
                this.UM = i2;
                break;
            case 1:
                this.UV = System.currentTimeMillis();
                break;
        }
        return this.UJ != null && this.UJ.onInterceptTouchEvent(motionEvent);
    }

    public boolean a(long j, DragEvent dragEvent) {
        this.UG.b(j, dragEvent);
        return this.UJ != null && this.UJ.onDragEvent(dragEvent);
    }

    public void pq() {
        if (this.UJ != null) {
            this.UJ.pq();
        }
    }

    public void I(View view) {
        this.US = view;
    }

    public boolean dispatchUnhandledMove(View view, int i) {
        return this.US != null && this.US.dispatchUnhandledMove(view, i);
    }

    private void D(int i, int i2) {
        this.UO.wk.F(i, i2);
        int[] iArr = this.UI;
        m e = e(i, i2, iArr);
        this.UO.x = iArr[0];
        this.UO.y = iArr[1];
        a(e);
        double d = this.UW;
        double hypot = Math.hypot(this.UU[0] - i, this.UU[1] - i2);
        Double.isNaN(d);
        this.UW = (int) (d + hypot);
        this.UU[0] = i;
        this.UU[1] = i2;
        if (this.UY && this.UK.VN != null && this.UK.VN.d(this.UW)) {
            pj();
        }
    }

    public float pr() {
        return this.UW;
    }

    public void ps() {
        int[] iArr = this.UI;
        m e = e(this.UU[0], this.UU[1], iArr);
        this.UO.x = iArr[0];
        this.UO.y = iArr[1];
        a(e);
    }

    private void a(m mVar) {
        if (mVar != null) {
            if (this.UT != mVar) {
                if (this.UT != null) {
                    this.UT.c(this.UO);
                }
                mVar.a(this.UO);
            }
            mVar.b(this.UO);
        } else if (this.UT != null) {
            this.UT.c(this.UO);
        }
        this.UT = mVar;
    }

    @Override // com.android.launcher3.util.ae
    public boolean d(MotionEvent motionEvent) {
        if (this.UJ == null || this.UK == null || this.UK.VL) {
            return false;
        }
        this.UG.s(motionEvent);
        int action = motionEvent.getAction();
        int[] l = l(motionEvent.getX(), motionEvent.getY());
        int i = l[0];
        int i2 = l[1];
        if (action == 0) {
            this.UL = i;
            this.UM = i2;
        }
        return this.UJ.onTouchEvent(motionEvent);
    }

    public void E(int i, int i2) {
        this.UL = i;
        this.UM = i2;
    }

    public void c(int[] iArr) {
        int[] iArr2 = this.UI;
        m e = e(iArr[0], iArr[1], iArr2);
        this.UO.x = iArr2[0];
        this.UO.y = iArr2[1];
        a(e);
        e.hl();
        a(e, (Runnable) null);
        endDrag();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0059  */
    /* JADX WARN: Removed duplicated region for block: B:27:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0054  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(m mVar, Runnable runnable) {
        boolean z;
        int[] iArr = this.UI;
        this.UO.x = iArr[0];
        this.UO.y = iArr[1];
        if (mVar != this.UT) {
            if (this.UT != null) {
                this.UT.c(this.UO);
            }
            this.UT = mVar;
            if (mVar != 0) {
                mVar.a(this.UO);
            }
        }
        this.UO.wj = true;
        if (mVar != 0) {
            mVar.c(this.UO);
            if (mVar.d(this.UO)) {
                if (runnable != null) {
                    runnable.run();
                } else if (!this.UY) {
                    mVar.e(this.UO);
                }
                z = true;
                View view = !(mVar instanceof View) ? (View) mVar : null;
                if (this.UY) {
                    this.pD.gV().a(this.UO, view);
                    this.UO.wn.a(view, this.UO, runnable != null, z);
                    return;
                }
                return;
            }
        }
        z = false;
        if (!(mVar instanceof View)) {
        }
        if (this.UY) {
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private m e(int i, int i2, int[] iArr) {
        Rect rect = this.UH;
        ArrayList<m> arrayList = this.UQ;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            m mVar = arrayList.get(size);
            if (mVar.hj()) {
                mVar.c(rect);
                this.UO.x = i;
                this.UO.y = i2;
                if (rect.contains(i, i2)) {
                    iArr[0] = i;
                    iArr[1] = i2;
                    this.pD.jq().c((View) mVar, iArr);
                    return mVar;
                }
            }
        }
        return null;
    }

    public void a(IBinder iBinder) {
        this.UR = iBinder;
    }

    public void a(a aVar) {
        this.mListeners.add(aVar);
    }

    public void b(a aVar) {
        this.mListeners.remove(aVar);
    }

    public void b(m mVar) {
        this.UQ.add(mVar);
    }

    public void c(m mVar) {
        this.UQ.remove(mVar);
    }
}
