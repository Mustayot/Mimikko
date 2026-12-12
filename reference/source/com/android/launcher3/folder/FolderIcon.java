package com.android.launcher3.folder;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.support.annotation.NonNull;
import android.util.AttributeSet;
import android.util.Property;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.aa;
import com.android.launcher3.ac;
import com.android.launcher3.aq;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.bc;
import com.android.launcher3.bd;
import com.android.launcher3.bf;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.dragndrop.DragView;
import com.android.launcher3.graphics.IconPalette;
import com.android.launcher3.k;
import com.android.launcher3.m;
import com.android.launcher3.q;
import def.gt;
import def.gu;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class FolderIcon extends FrameLayout implements q.a {
    static boolean Zt = true;
    public static final int Zu = 9;
    static final int Zv = 400;
    public static final boolean Zw = true;
    private static final int Zx = 800;
    private static final Property<FolderIcon, Float> rL = new Property<FolderIcon, Float>(Float.TYPE, "badgeScale") { // from class: com.android.launcher3.folder.FolderIcon.1
        @Override // android.util.Property
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public Float get(FolderIcon folderIcon) {
            return Float.valueOf(folderIcon.rH);
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(FolderIcon folderIcon, Float f) {
            folderIcon.rH = f.floatValue();
            folderIcon.invalidate();
        }
    };
    private q Yy;
    private boolean ZA;
    c ZB;
    a ZC;
    private h ZD;
    private Rect ZE;
    private com.android.launcher3.a ZF;
    private gu ZG;
    aq ZH;
    private g Zn;
    BubbleTextView Zy;
    f Zz;
    boolean mAnimating;
    Launcher pD;
    private gt rF;
    private float rH;
    private Point rJ;
    private com.android.launcher3.h rw;
    private bd ry;
    private float rz;
    Folder wQ;

    interface a {
        float J(int i, int i2);

        g a(int i, int i2, g gVar);

        void a(int i, float f, int i2, int i3, boolean z);

        float pR();

        int pS();

        boolean pT();

        boolean pU();

        int pV();

        int pW();
    }

    @Override // com.android.launcher3.q.a
    public void iw() {
    }

    public FolderIcon(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.Zz = new f();
        this.ZA = true;
        this.Zn = new g(0.0f, 0.0f, 0.0f, 0.0f);
        this.mAnimating = false;
        this.ZE = new Rect();
        this.ZF = new com.android.launcher3.a();
        this.ZG = new gu();
        this.rJ = new Point();
        this.ZH = new aq() { // from class: com.android.launcher3.folder.FolderIcon.2
            @Override // com.android.launcher3.aq
            public void a(com.android.launcher3.a aVar) {
                FolderIcon.this.Zz.qL();
                FolderIcon.this.wQ.qb();
                FolderIcon.this.wQ.animateOpen();
            }
        };
        init();
    }

    public FolderIcon(Context context) {
        super(context);
        this.Zz = new f();
        this.ZA = true;
        this.Zn = new g(0.0f, 0.0f, 0.0f, 0.0f);
        this.mAnimating = false;
        this.ZE = new Rect();
        this.ZF = new com.android.launcher3.a();
        this.ZG = new gu();
        this.rJ = new Point();
        this.ZH = new aq() { // from class: com.android.launcher3.folder.FolderIcon.2
            @Override // com.android.launcher3.aq
            public void a(com.android.launcher3.a aVar) {
                FolderIcon.this.Zz.qL();
                FolderIcon.this.wQ.qb();
                FolderIcon.this.wQ.animateOpen();
            }
        };
        init();
    }

    private void init() {
        this.rw = new com.android.launcher3.h(this);
        this.ry = new bd(new bc(this), this);
        this.ZC = new e();
        this.rz = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        this.ZD = new h(this);
    }

    public static FolderIcon a(int i, Launcher launcher, ViewGroup viewGroup, q qVar) {
        k gT = launcher.gT();
        FolderIcon folderIcon = (FolderIcon) LayoutInflater.from(viewGroup.getContext()).inflate(i, viewGroup, false);
        folderIcon.setClipToPadding(false);
        folderIcon.Zy = (BubbleTextView) folderIcon.findViewById(ba.j.folder_icon_name);
        folderIcon.Zy.setText(qVar.title);
        folderIcon.Zy.setCompoundDrawablePadding(0);
        ((FrameLayout.LayoutParams) folderIcon.Zy.getLayoutParams()).topMargin = gT.vy + gT.vA;
        folderIcon.setTag(qVar);
        folderIcon.setOnClickListener(launcher);
        folderIcon.Yy = qVar;
        folderIcon.pD = launcher;
        folderIcon.rF = launcher.gT().rF;
        folderIcon.setContentDescription(launcher.getString(ba.q.folder_name_format, new Object[]{qVar.title}));
        Folder f = Folder.f(launcher);
        f.setDragController(launcher.jC());
        f.setFolderIcon(folderIcon);
        f.a(qVar);
        folderIcon.setFolder(f);
        folderIcon.setAccessibilityDelegate(launcher.gU());
        qVar.a(folderIcon);
        folderIcon.setOnFocusChangeListener(launcher.AF);
        return folderIcon;
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        Zt = true;
        return super.onSaveInstanceState();
    }

    public Folder getFolder() {
        return this.wQ;
    }

    private void setFolder(Folder folder) {
        this.wQ = folder;
        this.ZB = new c(this.pD.gT().uT);
        this.ZD.aL(false);
    }

    private boolean f(aa aaVar) {
        int i = aaVar.ze;
        return ((i != 0 && i != 1 && i != 6) || this.wQ.isFull() || aaVar == this.Yy || this.wQ.isOpen()) ? false : true;
    }

    public boolean g(aa aaVar) {
        return !this.wQ.isDestroyed() && f(aaVar);
    }

    public void g(bb bbVar) {
        d(bbVar, true);
    }

    public void d(bb bbVar, boolean z) {
        this.Yy.b(bbVar, z);
    }

    public void e(bb bbVar, boolean z) {
        this.Yy.c(bbVar, z);
    }

    public void h(aa aaVar) {
        if (this.wQ.isDestroyed() || !f(aaVar)) {
            return;
        }
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) getLayoutParams();
        this.Zz.b((CellLayout) getParent().getParent(), layoutParams.tN, layoutParams.tO);
        this.ZF.a(this.ZH);
        if ((aaVar instanceof com.android.launcher3.e) || (aaVar instanceof bb) || (aaVar instanceof com.android.launcher3.widget.a)) {
            this.ZF.o(800L);
        }
    }

    public Drawable J(View view) {
        return this.ZD.J(view);
    }

    public void a(bb bbVar, View view, bb bbVar2, DragView dragView, Rect rect, float f, Runnable runnable) {
        J(view);
        g(bbVar);
        this.ZD.b(false, (Runnable) null).start();
        a(bbVar2, dragView, rect, f, 1, runnable);
    }

    public void i(Runnable runnable) {
        this.ZD.b(true, runnable).start();
    }

    public void hI() {
        this.Zz.qL();
        this.ZF.gF();
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0121  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00f3  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(final bb bbVar, DragView dragView, Rect rect, float f, int i, Runnable runnable) {
        Rect rect2;
        float f2;
        int i2;
        boolean z;
        final int i3;
        bbVar.tN = -1;
        bbVar.tO = -1;
        if (dragView != null) {
            DragLayer jq = this.pD.jq();
            Rect rect3 = new Rect();
            jq.b(dragView, rect3);
            if (rect == null) {
                rect2 = new Rect();
                Workspace jt = this.pD.jt();
                jt.setFinalTransitionTransform((CellLayout) getParent().getParent());
                float scaleX = getScaleX();
                float scaleY = getScaleY();
                setScaleX(1.0f);
                setScaleY(1.0f);
                f2 = jq.a(this, rect2);
                setScaleX(scaleX);
                setScaleY(scaleY);
                jt.d((CellLayout) getParent().getParent());
            } else {
                rect2 = rect;
                f2 = f;
            }
            if (i >= this.ZC.pS() && this.ZC.pU()) {
                List<BubbleTextView> bg = bg(0);
                d(bbVar, false);
                List<BubbleTextView> bg2 = bg(0);
                if (!bg.containsAll(bg2)) {
                    int i4 = i;
                    for (int i5 = 0; i5 < bg2.size(); i5++) {
                        if (bg2.get(i5).getTag().equals(bbVar)) {
                            i4 = i5;
                        }
                    }
                    this.ZD.a(bg, bg2, bbVar);
                    i2 = i4;
                    z = true;
                    if (!z) {
                        g(bbVar);
                    }
                    int[] iArr = new int[2];
                    float f3 = f(i2, i2 + 1, iArr);
                    iArr[0] = Math.round(iArr[0] * f2);
                    iArr[1] = Math.round(iArr[1] * f2);
                    rect2.offset(iArr[0] - (dragView.getMeasuredWidth() / 2), iArr[1] - (dragView.getMeasuredHeight() / 2));
                    float f4 = f3 * f2;
                    int i6 = i2;
                    jq.a(dragView, rect3, rect2, i2 >= this.ZC.pS() ? 0.5f : 0.0f, 1.0f, 1.0f, f4, f4, 400, new DecelerateInterpolator(2.0f), new AccelerateInterpolator(2.0f), runnable, 0, (View) null);
                    this.wQ.d(bbVar);
                    if (z) {
                        i3 = i6;
                        this.ZD.b(i3, true);
                    } else {
                        i3 = i6;
                    }
                    postDelayed(new Runnable() { // from class: com.android.launcher3.folder.FolderIcon.3
                        @Override // java.lang.Runnable
                        public void run() {
                            FolderIcon.this.ZD.b(i3, false);
                            FolderIcon.this.wQ.e(bbVar);
                            FolderIcon.this.invalidate();
                        }
                    }, 400L);
                    return;
                }
                e(bbVar, false);
            }
            i2 = i;
            z = false;
            if (!z) {
            }
            int[] iArr2 = new int[2];
            float f32 = f(i2, i2 + 1, iArr2);
            iArr2[0] = Math.round(iArr2[0] * f2);
            iArr2[1] = Math.round(iArr2[1] * f2);
            rect2.offset(iArr2[0] - (dragView.getMeasuredWidth() / 2), iArr2[1] - (dragView.getMeasuredHeight() / 2));
            float f42 = f32 * f2;
            int i62 = i2;
            jq.a(dragView, rect3, rect2, i2 >= this.ZC.pS() ? 0.5f : 0.0f, 1.0f, 1.0f, f42, f42, 400, new DecelerateInterpolator(2.0f), new AccelerateInterpolator(2.0f), runnable, 0, (View) null);
            this.wQ.d(bbVar);
            if (z) {
            }
            postDelayed(new Runnable() { // from class: com.android.launcher3.folder.FolderIcon.3
                @Override // java.lang.Runnable
                public void run() {
                    FolderIcon.this.ZD.b(i3, false);
                    FolderIcon.this.wQ.e(bbVar);
                    FolderIcon.this.invalidate();
                }
            }, 400L);
            return;
        }
        g(bbVar);
    }

    public void e(m.a aVar) {
        bb bbVar;
        if (aVar.wl instanceof com.android.launcher3.e) {
            bbVar = ((com.android.launcher3.e) aVar.wl).gI();
        } else if (aVar.wn instanceof com.android.launcher3.dragndrop.a) {
            bbVar = new bb((bb) aVar.wl);
        } else {
            bbVar = (bb) aVar.wl;
        }
        bb bbVar2 = bbVar;
        this.wQ.qg();
        a(bbVar2, aVar.wk, null, 1.0f, this.Yy.wW.size(), aVar.wp);
    }

    public void setBadgeInfo(gu guVar) {
        i(this.ZG.hd(), guVar.hd());
        this.ZG = guVar;
    }

    public a getLayoutRule() {
        return this.ZC;
    }

    private void i(boolean z, boolean z2) {
        float f = z2 ? 1.0f : 0.0f;
        if ((z ^ z2) && isShown()) {
            d(f).start();
        } else {
            this.rH = f;
            invalidate();
        }
    }

    public Animator d(float... fArr) {
        return ObjectAnimator.ofFloat(this, rL, fArr);
    }

    public boolean hd() {
        return this.ZG != null && this.ZG.hd();
    }

    private float f(int i, int i2, int[] iArr) {
        this.Zn = this.ZD.a(Math.min(this.ZC.pS(), i), i2, this.Zn);
        this.Zn.abl += this.Zz.qA();
        this.Zn.abm += this.Zz.qB();
        float qS = (this.Zn.scale * this.ZD.qS()) / 2.0f;
        float f = this.Zn.abl + qS;
        float f2 = this.Zn.abm + qS;
        iArr[0] = Math.round(f);
        iArr[1] = Math.round(f2);
        return this.Zn.scale;
    }

    public void setFolderBackground(f fVar) {
        this.Zz = fVar;
        this.Zz.L(this);
    }

    public void setBackgroundVisible(boolean z) {
        this.ZA = z;
        invalidate();
    }

    public f getFolderBackground() {
        return this.Zz;
    }

    public h getPreviewItemManager() {
        return this.ZD;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        int save;
        super.dispatchDraw(canvas);
        if (this.ZA) {
            this.ZD.qQ();
            if (!this.Zz.qK()) {
                this.Zz.drawBackground(canvas);
            }
            if (this.wQ == null) {
                return;
            }
            if (this.wQ.getItemCount() != 0 || this.mAnimating) {
                if (canvas.isHardwareAccelerated()) {
                    save = canvas.saveLayer(0.0f, 0.0f, getWidth(), getHeight(), null, 31);
                } else {
                    save = canvas.save();
                    if (this.ZC.pT()) {
                        canvas.clipPath(this.Zz.qI(), Region.Op.INTERSECT);
                    }
                }
                this.ZD.draw(canvas);
                if (this.ZC.pT() && canvas.isHardwareAccelerated()) {
                    this.Zz.j(canvas);
                }
                canvas.restoreToCount(save);
                if (this.ZC.pT() && !this.Zz.qK()) {
                    this.Zz.h(canvas);
                }
                g(canvas);
            }
        }
    }

    public void g(Canvas canvas) {
        if ((this.ZG == null || !this.ZG.hd()) && this.rH <= 0.0f) {
            return;
        }
        int qy = this.Zz.qy();
        int qz = this.Zz.qz();
        int i = (int) (this.Zz.aaH * this.Zz.mScale);
        this.ZE.set(qy, qz, qy + i, i + qz);
        float max = Math.max(0.0f, this.rH - this.Zz.qE());
        this.rJ.set(getWidth() - this.ZE.right, this.ZE.top);
        this.rF.a(canvas, IconPalette.getFolderBadgePalette(getResources()), this.ZG, this.ZE, max, this.rJ);
    }

    public void setTextVisible(boolean z) {
        if (z) {
            this.Zy.setVisibility(0);
        } else {
            this.Zy.setVisibility(4);
        }
    }

    public boolean getTextVisible() {
        return this.Zy.getVisibility() == 0;
    }

    public List<BubbleTextView> getPreviewItems() {
        return bg(0);
    }

    public List<BubbleTextView> bg(int i) {
        this.ZB.b(this.wQ.getInfo());
        ArrayList arrayList = new ArrayList();
        List<BubbleTextView> bf = this.wQ.bf(i);
        int size = bf.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (this.ZB.K(i, i2)) {
                arrayList.add(bf.get(i2));
            }
            if (arrayList.size() == 9) {
                break;
            }
        }
        return arrayList;
    }

    @Override // android.view.View
    protected boolean verifyDrawable(@NonNull Drawable drawable) {
        return this.ZD.verifyDrawable(drawable) || super.verifyDrawable(drawable);
    }

    @Override // com.android.launcher3.q.a
    public void onItemsChanged(boolean z) {
        this.ZD.aL(z);
        invalidate();
        requestLayout();
    }

    @Override // com.android.launcher3.q.a
    public void a(bb bbVar, int i) {
        boolean hd = this.ZG.hd();
        this.ZG.b(this.pD.jf().p(bbVar));
        i(hd, this.ZG.hd());
        invalidate();
        requestLayout();
    }

    @Override // com.android.launcher3.q.a
    public void b(bb bbVar) {
        boolean hd = this.ZG.hd();
        this.ZG.c(this.pD.jf().p(bbVar));
        i(hd, this.ZG.hd());
        invalidate();
        requestLayout();
    }

    @Override // com.android.launcher3.q.a
    public void a(CharSequence charSequence) {
        this.Zy.setText(charSequence);
        setContentDescription(getContext().getString(ba.q.folder_name_format, charSequence));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x003c, code lost:
    
        return r0;
     */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean onTouchEvent = super.onTouchEvent(motionEvent);
        if (this.ry.l(motionEvent)) {
            this.rw.cancelLongPress();
            return true;
        }
        switch (motionEvent.getAction()) {
            case 0:
                this.rw.hO();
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
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        this.rw.cancelLongPress();
    }

    public void removeListeners() {
        this.Yy.b(this);
        this.Yy.b(this.wQ);
    }

    public void aK(boolean z) {
        final PreviewImageView aB = PreviewImageView.aB(getContext());
        aB.qP();
        a(aB);
        qn();
        ObjectAnimator a2 = ac.a(aB, 1.0f, 1.0f, 1.0f);
        a2.setDuration(getResources().getInteger(ba.k.config_folderExpandDuration));
        a2.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.folder.FolderIcon.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                aB.qP();
                FolderIcon.this.setVisibility(0);
            }
        });
        a2.start();
        if (z) {
            return;
        }
        a2.end();
    }

    public void qn() {
        ((CellLayout.LayoutParams) getLayoutParams()).tW = true;
        if (this.Yy.tH == -101) {
            ((CellLayout) getParent().getParent()).hu();
        }
    }

    public void qo() {
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) getLayoutParams();
        layoutParams.tW = false;
        if (this.Yy.tH == -101) {
            ((CellLayout) getParent().getParent()).setFolderLeaveBehindCell(layoutParams.tN, layoutParams.tO);
        }
    }

    public void qp() {
        qo();
        PreviewImageView aB = PreviewImageView.aB(getContext());
        a(aB);
        setVisibility(4);
        ObjectAnimator a2 = ac.a(aB, 0.0f, 1.5f, 1.5f);
        a2.setDuration(getResources().getInteger(ba.k.config_folderExpandDuration));
        a2.start();
    }

    private void a(PreviewImageView previewImageView) {
        previewImageView.M(this);
        if (this.wQ != null) {
            previewImageView.setPivotX(this.wQ.getPivotXForIconAnimation());
            previewImageView.setPivotY(this.wQ.getPivotYForIconAnimation());
            this.wQ.bringToFront();
        }
    }

    public void bh(int i) {
        this.ZD.bh(i);
    }

    public void qq() {
        this.Zz.aA(getContext());
    }
}
