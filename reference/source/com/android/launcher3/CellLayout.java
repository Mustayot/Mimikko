package com.android.launcher3;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.support.v4.view.ViewCompat;
import android.util.ArrayMap;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.RelativeLayout;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.PagedView;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.DragPreviewProvider;
import com.android.launcher3.m;
import com.android.launcher3.util.ParcelableSparseArray;
import def.azd;
import def.gn;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Stack;

/* loaded from: classes.dex */
public class CellLayout extends ViewGroup implements BubbleTextView.a {
    private static final boolean LOGD = false;
    private static final String TAG = "CellLayout";
    public static final int sU = 0;
    public static final int sV = 1;
    public static final int sW = 2;
    public static final int sX = 3;
    public static final int sh = 2;
    public static final int si = 1;
    public static final int tb = 0;
    public static final int tc = 1;
    public static final int td = 2;
    public static final int te = 3;
    public static final int tf = 4;
    private static final boolean tg = false;
    private static final boolean th = false;
    private static final float ti = 0.12f;
    private static final int tj = 150;
    private static final int to = -100;
    protected final Drawable mBackground;
    private boolean mDragging;
    final int[] mTempLocation;
    private final Rect mTempRect;
    protected final Launcher pD;
    private final int[] pM;
    private final bd ry;
    private int sC;
    private int sD;
    private int sE;
    private int sF;
    private int sG;
    private boolean sH;
    final Rect[] sI;
    final float[] sJ;
    private final x[] sK;
    private int sL;
    private final Paint sM;
    private final ClickShadowView sN;
    final ArrayMap<LayoutParams, Animator> sO;
    final ArrayMap<View, d> sP;
    private boolean sQ;
    private final int[] sR;
    private final TimeInterpolator sS;
    private final ShortcutAndWidgetContainer sT;
    private final int sY;
    private String sZ;

    @ViewDebug.ExportedProperty(category = "launcher")
    int sj;

    @ViewDebug.ExportedProperty(category = "launcher")
    int sk;
    private int sl;
    private int sm;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int sn;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int so;
    private boolean sp;
    private boolean sq;
    private boolean sr;
    private boolean ss;
    final int[] st;
    private com.android.launcher3.util.h su;
    private com.android.launcher3.util.h sv;
    private View.OnTouchListener sw;
    private final ArrayList<com.android.launcher3.folder.f> sx;
    final com.android.launcher3.folder.f sy;
    protected float sz;
    private final float ta;
    final float tk;
    private final ArrayList<View> tl;
    private final Rect tm;
    final int[] tn;
    private com.android.launcher3.accessibility.b tq;
    private boolean tt;
    private RelativeLayout tu;
    private final Stack<Rect> tv;
    private float tw;
    private static final int[] sA = {R.attr.state_active};
    private static final int[] sB = new int[0];
    private static final Paint tp = new Paint();

    @Retention(RetentionPolicy.SOURCE)
    public @interface b {
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    public CellLayout(Context context) {
        this(context, null);
    }

    public CellLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CellLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.sp = false;
        this.sq = true;
        this.sr = true;
        this.ss = true;
        this.st = new int[2];
        this.mTempLocation = new int[2];
        this.sx = new ArrayList<>();
        this.sy = new com.android.launcher3.folder.f();
        this.sC = -1;
        this.sD = -1;
        this.sE = -1;
        this.sF = -1;
        this.sG = -1;
        this.sH = false;
        this.sI = new Rect[4];
        this.sJ = new float[this.sI.length];
        this.sK = new x[this.sI.length];
        this.sL = 0;
        this.sM = new Paint();
        this.sO = new ArrayMap<>();
        this.sP = new ArrayMap<>();
        this.sQ = false;
        this.sR = new int[2];
        this.mDragging = false;
        this.ta = 1.0f;
        this.tl = new ArrayList<>();
        this.tm = new Rect();
        this.pM = new int[2];
        this.tn = new int[2];
        this.mTempRect = new Rect();
        this.tt = false;
        this.tv = new Stack<>();
        this.tw = 0.0f;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ba.s.CellLayout, i, 0);
        this.sY = obtainStyledAttributes.getInteger(ba.s.CellLayout_containerType, 0);
        obtainStyledAttributes.recycle();
        setWillNotDraw(false);
        setClipToPadding(false);
        this.pD = Launcher.S(context);
        k gT = this.pD.gT();
        this.sk = -1;
        this.sj = -1;
        this.sm = -1;
        this.sl = -1;
        this.sn = gT.uT.numColumns;
        this.so = gT.uT.numRows;
        this.su = new com.android.launcher3.util.h(this.sn, this.so);
        this.sv = new com.android.launcher3.util.h(this.sn, this.so);
        this.tn[0] = -100;
        this.tn[1] = -100;
        this.sy.aaM = -1;
        this.sy.aaN = -1;
        setAlwaysDrawnWithCacheEnabled(false);
        Resources resources = getResources();
        this.mBackground = resources.getDrawable(ba.h.bg_celllayout);
        this.mBackground.setCallback(this);
        this.mBackground.setAlpha((int) (this.sz * 255.0f));
        this.tk = gT.vy * ti;
        this.sS = new DecelerateInterpolator(2.5f);
        int[] iArr = this.sR;
        this.sR[1] = -1;
        iArr[0] = -1;
        for (int i2 = 0; i2 < this.sI.length; i2++) {
            this.sI[i2] = new Rect(-1, -1, -1, -1);
        }
        this.sM.setColor(com.android.launcher3.util.ac.h(context, ba.d.workspaceTextColor));
        int integer = resources.getInteger(ba.k.config_dragOutlineFadeTime);
        float integer2 = resources.getInteger(ba.k.config_dragOutlineMaxAlpha);
        Arrays.fill(this.sJ, 0.0f);
        for (final int i3 = 0; i3 < this.sK.length; i3++) {
            final x xVar = new x(this, integer, 0.0f, integer2);
            xVar.iO().setInterpolator(this.sS);
            xVar.iO().addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.CellLayout.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    if (((Bitmap) xVar.getTag()) == null) {
                        valueAnimator.cancel();
                    } else {
                        CellLayout.this.sJ[i3] = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                        CellLayout.this.invalidate(CellLayout.this.sI[i3]);
                    }
                }
            });
            xVar.iO().addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.CellLayout.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (((Float) ((ValueAnimator) animator).getAnimatedValue()).floatValue() == 0.0f) {
                        xVar.setTag(null);
                    }
                }
            });
            this.sK[i3] = xVar;
        }
        this.sT = new ShortcutAndWidgetContainer(context, getContainerTypeForShortcuts());
        this.sT.setCellDimensions(this.sj, this.sk, this.sn, this.so);
        this.ry = new bd(new bc(this), this);
        this.sN = new ClickShadowView(context);
        if (hw()) {
            this.tu = new RelativeLayout(context);
            addView(this.tu, new ViewGroup.LayoutParams(-1, -1));
        }
        addView(this.sN);
        addView(this.sT);
    }

    private int getContainerTypeForShortcuts() {
        if (hz()) {
            return 0;
        }
        return this.sY;
    }

    public ViewGroup getFullScreenWidgetLayer() {
        return this.tu;
    }

    public ClickShadowView getTouchFeedbackView() {
        return this.sN;
    }

    public void d(boolean z, int i) {
        this.tt = z;
        if (!z) {
            ViewCompat.setAccessibilityDelegate(this, null);
            setImportantForAccessibility(2);
            getShortcutsAndWidgets().setImportantForAccessibility(2);
            setOnClickListener(this.pD);
        } else {
            if (i == 2 && !(this.tq instanceof com.android.launcher3.accessibility.h)) {
                this.tq = new com.android.launcher3.accessibility.h(this);
            } else if (i == 1 && !(this.tq instanceof com.android.launcher3.accessibility.d)) {
                this.tq = new com.android.launcher3.accessibility.d(this);
            }
            ViewCompat.setAccessibilityDelegate(this, this.tq);
            setImportantForAccessibility(1);
            getShortcutsAndWidgets().setImportantForAccessibility(1);
            setOnClickListener(this.tq);
        }
        if (getParent() != null) {
            getParent().notifySubtreeAccessibilityStateChanged(this, this, 1);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchHoverEvent(MotionEvent motionEvent) {
        if (this.tt && this.tq.dispatchHoverEvent(motionEvent)) {
            return true;
        }
        return super.dispatchHoverEvent(motionEvent);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.tt) {
            return true;
        }
        if (this.sw != null && this.sw.onTouch(this, motionEvent)) {
            return true;
        }
        if (!hw()) {
            return false;
        }
        onTouchEvent(motionEvent);
        return false;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean onTouchEvent = super.onTouchEvent(motionEvent);
        if (this.pD.zQ.ns() && this.ry.l(motionEvent)) {
            return true;
        }
        return onTouchEvent;
    }

    public void U(boolean z) {
        this.sT.setLayerType(z ? 2 : 0, tp);
    }

    public void hn() {
        this.sT.buildLayer();
    }

    public void setCellDimensions(int i, int i2) {
        this.sj = i;
        this.sl = i;
        this.sk = i2;
        this.sm = i2;
        this.sT.setCellDimensions(this.sj, this.sk, this.sn, this.so);
    }

    public void setGridSize(int i, int i2) {
        this.sn = i;
        this.so = i2;
        this.su = new com.android.launcher3.util.h(this.sn, this.so);
        this.sv = new com.android.launcher3.util.h(this.sn, this.so);
        this.tv.clear();
        this.sT.setCellDimensions(this.sj, this.sk, this.sn, this.so);
        requestLayout();
    }

    public void setInvertIfRtl(boolean z) {
        this.sT.setInvertIfRtl(z);
    }

    public void setDropPending(boolean z) {
        this.sp = z;
    }

    public boolean ho() {
        return this.sp;
    }

    @Override // com.android.launcher3.BubbleTextView.a
    public void setPressedIcon(BubbleTextView bubbleTextView, Bitmap bitmap) {
        if (bubbleTextView == null || bitmap == null) {
            this.sN.c(null);
            this.sN.animate().cancel();
        } else if (this.sN.c(bitmap)) {
            this.sN.a(bubbleTextView, this.sT, null);
            this.sN.hQ();
        }
    }

    public void hp() {
        this.sq = false;
    }

    public boolean hq() {
        return this.sq;
    }

    public boolean hr() {
        return this.ss;
    }

    public void hs() {
        this.ss = false;
    }

    void setIsDragOverlapping(boolean z) {
        if (this.sH != z) {
            this.sH = z;
            this.mBackground.setState(this.sH ? sA : sB);
            invalidate();
        }
    }

    public void ht() {
        this.sr = false;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchSaveInstanceState(SparseArray<Parcelable> sparseArray) {
        if (this.sr) {
            ParcelableSparseArray a2 = a(sparseArray);
            super.dispatchSaveInstanceState(a2);
            sparseArray.put(ba.j.cell_layout_jail_id, a2);
            return;
        }
        super.dispatchSaveInstanceState(sparseArray);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        if (this.sr) {
            sparseArray = a(sparseArray);
        }
        super.dispatchRestoreInstanceState(sparseArray);
    }

    private ParcelableSparseArray a(SparseArray<Parcelable> sparseArray) {
        Parcelable parcelable = sparseArray.get(ba.j.cell_layout_jail_id);
        return parcelable instanceof ParcelableSparseArray ? (ParcelableSparseArray) parcelable : new ParcelableSparseArray();
    }

    public boolean getIsDragOverlapping() {
        return this.sH;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.sq) {
            if (this.sz > 0.0f && !hy()) {
                this.mBackground.draw(canvas);
            }
            Paint paint = this.sM;
            for (int i = 0; i < this.sI.length; i++) {
                float f = this.sJ[i];
                if (f > 0.0f) {
                    Bitmap bitmap = (Bitmap) this.sK[i].getTag();
                    paint.setAlpha((int) (f + 0.5f));
                    canvas.drawBitmap(bitmap, (Rect) null, this.sI[i], paint);
                }
            }
            for (int i2 = 0; i2 < this.sx.size(); i2++) {
                com.android.launcher3.folder.f fVar = this.sx.get(i2);
                c(fVar.aaM, fVar.aaN, this.mTempLocation);
                canvas.save();
                canvas.translate(this.mTempLocation[0], this.mTempLocation[1]);
                fVar.drawBackground(canvas);
                if (!fVar.qD()) {
                    fVar.h(canvas);
                }
                canvas.restore();
            }
            if (this.sy.aaM < 0 || this.sy.aaN < 0) {
                return;
            }
            c(this.sy.aaM, this.sy.aaN, this.mTempLocation);
            canvas.save();
            canvas.translate(this.mTempLocation[0], this.mTempLocation[1]);
            this.sy.i(canvas);
            canvas.restore();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        for (int i = 0; i < this.sx.size(); i++) {
            com.android.launcher3.folder.f fVar = this.sx.get(i);
            if (fVar.qD()) {
                c(fVar.aaM, fVar.aaN, this.mTempLocation);
                canvas.save();
                canvas.translate(this.mTempLocation[0], this.mTempLocation[1]);
                fVar.h(canvas);
                canvas.restore();
            }
        }
    }

    public void a(com.android.launcher3.folder.f fVar) {
        this.sx.add(fVar);
    }

    public void b(com.android.launcher3.folder.f fVar) {
        this.sx.remove(fVar);
    }

    public void setFolderLeaveBehindCell(int i, int i2) {
        View i3 = i(i, i2);
        this.sy.a(this.pD, (View) null, i3.getMeasuredWidth(), i3.getPaddingTop());
        this.sy.aaM = i;
        this.sy.aaN = i2;
        invalidate();
    }

    public void hu() {
        this.sy.aaM = -1;
        this.sy.aaN = -1;
        invalidate();
    }

    public void b(SparseArray<Parcelable> sparseArray) {
        try {
            dispatchRestoreInstanceState(sparseArray);
        } catch (IllegalArgumentException e2) {
            Log.e(TAG, "Ignoring an error while restoring a view instance state", e2);
        }
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            getChildAt(i).cancelLongPress();
        }
    }

    public void setOnInterceptTouchListener(View.OnTouchListener onTouchListener) {
        this.sw = onTouchListener;
    }

    public int getCountX() {
        return this.sn;
    }

    public int getCountY() {
        return this.so;
    }

    public boolean hv() {
        return this.sY == 0 || hz();
    }

    public boolean hw() {
        return this.sY == 3;
    }

    public boolean hx() {
        return this.sY == 0 || hz();
    }

    public boolean hy() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (!(layoutParams instanceof PagedView.LayoutParams)) {
            return false;
        }
        PagedView.LayoutParams layoutParams2 = (PagedView.LayoutParams) layoutParams;
        return layoutParams2.GV && !layoutParams2.GW;
    }

    public boolean hz() {
        return this.sY == 3 && azd.ctl.equals(this.sZ);
    }

    public String getBindFullScreenWidgetAction() {
        return this.sZ;
    }

    public void setBindFullScreenWidgetAction(String str) {
        this.sZ = str;
    }

    public boolean a(View view, int i, int i2, LayoutParams layoutParams, boolean z) {
        if (view instanceof BubbleTextView) {
            ((BubbleTextView) view).setTextVisibility(this.sY != 1);
        }
        view.setScaleX(1.0f);
        view.setScaleY(1.0f);
        if (layoutParams.tN < 0 || layoutParams.tN > this.sn - 1 || layoutParams.tO < 0 || layoutParams.tO > this.so - 1) {
            return false;
        }
        if (layoutParams.tS < 0) {
            layoutParams.tS = this.sn;
        }
        if (layoutParams.tT < 0) {
            layoutParams.tT = this.so;
        }
        view.setId(i2);
        this.sT.addView(view, i, layoutParams);
        if (z) {
            b(view);
        }
        return true;
    }

    @Override // android.view.ViewGroup
    public void removeAllViews() {
        this.su.clear();
        this.sT.removeAllViews();
    }

    @Override // android.view.ViewGroup
    public void removeAllViewsInLayout() {
        if (this.sT.getChildCount() > 0) {
            this.su.clear();
            this.sT.removeAllViewsInLayout();
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(View view) {
        c(view);
        this.sT.removeView(view);
    }

    @Override // android.view.ViewGroup
    public void removeViewAt(int i) {
        c(this.sT.getChildAt(i));
        this.sT.removeViewAt(i);
    }

    @Override // android.view.ViewGroup
    public void removeViewInLayout(View view) {
        c(view);
        this.sT.removeViewInLayout(view);
    }

    @Override // android.view.ViewGroup
    public void removeViews(int i, int i2) {
        for (int i3 = i; i3 < i + i2; i3++) {
            c(this.sT.getChildAt(i3));
        }
        this.sT.removeViews(i, i2);
    }

    @Override // android.view.ViewGroup
    public void removeViewsInLayout(int i, int i2) {
        for (int i3 = i; i3 < i + i2; i3++) {
            c(this.sT.getChildAt(i3));
        }
        this.sT.removeViewsInLayout(i, i2);
    }

    public void a(int i, int i2, int[] iArr) {
        int paddingLeft = getPaddingLeft() + getFixedPaddingLeft();
        int paddingTop = getPaddingTop() + getFixedPaddingTop();
        iArr[0] = (i - paddingLeft) / this.sj;
        iArr[1] = (i2 - paddingTop) / this.sk;
        int i3 = this.sn;
        int i4 = this.so;
        if (iArr[0] < 0) {
            iArr[0] = 0;
        }
        if (iArr[0] >= i3) {
            iArr[0] = i3 - 1;
        }
        if (iArr[1] < 0) {
            iArr[1] = 0;
        }
        if (iArr[1] >= i4) {
            iArr[1] = i4 - 1;
        }
    }

    void b(int i, int i2, int[] iArr) {
        a(i + (this.sj / 2), i2 + (this.sk / 2), iArr);
    }

    void c(int i, int i2, int[] iArr) {
        int paddingLeft = getPaddingLeft() + getFixedPaddingLeft();
        int paddingTop = getPaddingTop() + getFixedPaddingTop();
        iArr[0] = paddingLeft + (i * this.sj);
        iArr[1] = paddingTop + (i2 * this.sk);
    }

    void d(int i, int i2, int[] iArr) {
        a(i, i2, 1, 1, iArr);
    }

    void a(int i, int i2, int i3, int i4, int[] iArr) {
        int paddingLeft = getPaddingLeft() + getFixedPaddingLeft();
        int paddingTop = getPaddingTop() + getFixedPaddingTop();
        iArr[0] = paddingLeft + (i * this.sj) + ((i3 * this.sj) / 2);
        iArr[1] = paddingTop + (i2 * this.sk) + ((i4 * this.sk) / 2);
    }

    void a(int i, int i2, int i3, int i4, Rect rect) {
        int paddingLeft = getPaddingLeft() + getFixedPaddingLeft();
        int paddingTop = getPaddingTop() + getFixedPaddingTop();
        int i5 = paddingLeft + (i * this.sj);
        int i6 = paddingTop + (i2 * this.sk);
        rect.set(i5, i6, (i3 * this.sj) + i5, (i4 * this.sk) + i6);
    }

    public float a(float f, float f2, int[] iArr) {
        d(iArr[0], iArr[1], this.st);
        return (float) Math.hypot(f - this.st[0], f2 - this.st[1]);
    }

    public int getCellWidth() {
        return this.sj;
    }

    public int getCellHeight() {
        return this.sk;
    }

    public void setFixedSize(int i, int i2) {
        this.sC = i;
        this.sD = i2;
    }

    public void setNormalFixedSize(int i, int i2, int i3, int i4) {
        int i5 = this.pD != null ? this.pD.gT().vm : 0;
        this.sC = i - (i5 * 2);
        this.sD = i2;
        setCellDimensions(this.sC / this.sn, this.sD / this.so);
        this.sE = i3;
        this.sF = i4 + i5;
        this.sG = i5;
    }

    public int getFixedPaddingTop() {
        if (this.sE > 0) {
            return this.sE;
        }
        return 0;
    }

    public int getFixedPaddingLeft() {
        if (this.sF > 0) {
            return this.sF;
        }
        return 0;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int i3;
        int i4;
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        int paddingLeft = size - (getPaddingLeft() + getPaddingRight());
        int paddingTop = size2 - (getPaddingTop() + getPaddingBottom());
        if (this.sl < 0 || this.sm < 0) {
            int n = k.n(paddingLeft, this.sn);
            int o = k.o(paddingTop, this.so);
            if (n != this.sj || o != this.sk) {
                this.sj = n;
                this.sk = o;
                this.sT.setCellDimensions(this.sj, this.sk, this.sn, this.so);
            }
        }
        if (this.sC > 0 && this.sD > 0) {
            i3 = this.sC;
            i4 = this.sD;
        } else {
            if (mode == 0 || mode2 == 0) {
                throw new RuntimeException("CellLayout cannot have UNSPECIFIED dimensions");
            }
            i3 = paddingLeft;
            i4 = paddingTop;
        }
        this.sN.measure(View.MeasureSpec.makeMeasureSpec(this.sj + this.sN.getExtraSize(), 1073741824), View.MeasureSpec.makeMeasureSpec(this.sk + this.sN.getExtraSize(), 1073741824));
        this.sT.measure(View.MeasureSpec.makeMeasureSpec(i3, 1073741824), View.MeasureSpec.makeMeasureSpec(i4, 1073741824));
        if (hw()) {
            this.tu.measure(View.MeasureSpec.makeMeasureSpec(paddingLeft, 1073741824), View.MeasureSpec.makeMeasureSpec(paddingTop, 1073741824));
        }
        int measuredWidth = this.sT.getMeasuredWidth();
        int measuredHeight = this.sT.getMeasuredHeight();
        if (this.sC > 0 && this.sD > 0 && this.sE <= 0 && this.sF <= 0) {
            setMeasuredDimension(measuredWidth, measuredHeight);
        } else {
            setMeasuredDimension(size, size2);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        boolean z2 = false;
        if (this.sT.getChildCount() > 0 && ((LayoutParams) this.sT.getChildAt(0).getLayoutParams()).tV) {
            z2 = true;
        }
        int paddingLeft = getPaddingLeft();
        int paddingRight = (i3 - i) - getPaddingRight();
        if (!z2) {
            paddingRight -= (int) Math.ceil(getUnusedHorizontalSpace() / 2.0f);
        }
        int paddingTop = getPaddingTop();
        int paddingBottom = (i4 - i2) - getPaddingBottom();
        if (hw()) {
            this.tu.layout(paddingLeft, paddingTop, paddingRight, paddingBottom);
        }
        if (!z2) {
            paddingLeft += (int) Math.ceil(getUnusedHorizontalSpace() / 2.0f);
        }
        if (this.sE > 0) {
            paddingTop += this.sE;
        }
        this.sN.layout(paddingLeft, paddingTop, this.sN.getMeasuredWidth() + paddingLeft, this.sN.getMeasuredHeight() + paddingTop);
        this.mBackground.getPadding(this.mTempRect);
        if (this.sF > 0 && this.sE > 0 && this.sC > 0 && this.sD > 0) {
            this.sT.layout(paddingLeft, paddingTop, this.sC + paddingLeft, this.sD + paddingTop);
            this.mBackground.setBounds(((paddingLeft - this.mTempRect.left) - getPaddingLeft()) - this.sG, (paddingTop - this.mTempRect.top) - getPaddingTop(), ((paddingLeft - this.mTempRect.left) - getPaddingLeft()) + this.sC + this.sG, ((paddingTop - this.mTempRect.top) - getPaddingTop()) + this.sD);
        } else {
            this.sT.layout(paddingLeft, paddingTop, paddingRight, paddingBottom);
            this.mBackground.setBounds((paddingLeft - this.mTempRect.left) - getPaddingLeft(), (paddingTop - this.mTempRect.top) - getPaddingTop(), paddingRight + this.mTempRect.right + getPaddingRight(), paddingBottom + this.mTempRect.bottom + getPaddingBottom());
        }
    }

    public int getUnusedHorizontalSpace() {
        return ((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight()) - (this.sn * this.sj);
    }

    public float getBackgroundAlpha() {
        return this.sz;
    }

    public void setBackgroundAlpha(float f) {
        if (this.sz != f) {
            this.sz = f;
            this.mBackground.setAlpha((int) (this.sz * 255.0f));
        }
    }

    @Override // android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || (this.sq && drawable == this.mBackground);
    }

    public void setShortcutAndWidgetAlpha(float f) {
        this.sT.setAlpha(f);
    }

    public ShortcutAndWidgetContainer getShortcutsAndWidgets() {
        return this.sT;
    }

    public View i(int i, int i2) {
        return this.sT.i(i, i2);
    }

    public boolean a(final View view, int i, int i2, int i3, int i4, boolean z, boolean z2) {
        int i5;
        ShortcutAndWidgetContainer shortcutsAndWidgets = getShortcutsAndWidgets();
        if (shortcutsAndWidgets.indexOfChild(view) == -1) {
            return false;
        }
        final LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        aa aaVar = (aa) view.getTag();
        if (this.sO.containsKey(layoutParams)) {
            this.sO.get(layoutParams).cancel();
            this.sO.remove(layoutParams);
        }
        final int i6 = layoutParams.x;
        int i7 = layoutParams.y;
        if (z2) {
            com.android.launcher3.util.h hVar = z ? this.su : this.sv;
            hVar.a(layoutParams.tN, layoutParams.tO, layoutParams.tS, layoutParams.tT, false);
            i5 = i7;
            hVar.a(i, i2, layoutParams.tS, layoutParams.tT, true);
        } else {
            i5 = i7;
        }
        layoutParams.tU = true;
        if (z) {
            aaVar.tN = i;
            layoutParams.tN = i;
            aaVar.tO = i2;
            layoutParams.tO = i2;
        } else {
            layoutParams.tP = i;
            layoutParams.tQ = i2;
        }
        shortcutsAndWidgets.setupLp(view);
        layoutParams.tU = false;
        final int i8 = layoutParams.x;
        final int i9 = layoutParams.y;
        layoutParams.x = i6;
        final int i10 = i5;
        layoutParams.y = i10;
        if (i6 == i8 && i10 == i9) {
            layoutParams.tU = true;
            return true;
        }
        ValueAnimator ofFloat = ac.ofFloat(0.0f, 1.0f);
        ofFloat.setDuration(i3);
        this.sO.put(layoutParams, ofFloat);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.CellLayout.3
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                float f = 1.0f - floatValue;
                layoutParams.x = (int) ((i6 * f) + (i8 * floatValue));
                layoutParams.y = (int) ((f * i10) + (floatValue * i9));
                view.requestLayout();
            }
        });
        ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.CellLayout.4
            boolean cancelled = false;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (!this.cancelled) {
                    layoutParams.tU = true;
                    view.requestLayout();
                }
                if (CellLayout.this.sO.containsKey(layoutParams)) {
                    CellLayout.this.sO.remove(layoutParams);
                }
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.cancelled = true;
            }
        });
        ofFloat.setStartDelay(i4);
        ofFloat.start();
        return true;
    }

    void a(View view, DragPreviewProvider dragPreviewProvider, int i, int i2, int i3, int i4, boolean z, m.a aVar) {
        int width;
        int height;
        int i5 = this.sR[0];
        int i6 = this.sR[1];
        if (dragPreviewProvider == null || dragPreviewProvider.generatedDragOutline == null) {
            return;
        }
        Bitmap bitmap = dragPreviewProvider.generatedDragOutline;
        if (i == i5 && i2 == i6) {
            return;
        }
        Point dragVisualizeOffset = aVar.wk.getDragVisualizeOffset();
        Rect dragRegion = aVar.wk.getDragRegion();
        this.sR[0] = i;
        this.sR[1] = i2;
        int i7 = this.sL;
        this.sK[i7].iN();
        this.sL = (i7 + 1) % this.sI.length;
        Rect rect = this.sI[this.sL];
        if (z) {
            b(i, i2, i3, i4, rect);
            if (view instanceof LauncherAppWidgetHostView) {
                k gT = this.pD.gT();
                bf.a(rect, gT.we.x, gT.we.y);
            }
        } else {
            int[] iArr = this.st;
            c(i, i2, iArr);
            int i8 = iArr[0];
            int i9 = iArr[1];
            if (view != null && dragVisualizeOffset == null) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
                int i10 = i8 + marginLayoutParams.leftMargin;
                height = i9 + marginLayoutParams.topMargin + (((this.sk * i4) - bitmap.getHeight()) / 2);
                width = i10 + (((this.sj * i3) - bitmap.getWidth()) / 2);
            } else if (dragVisualizeOffset != null && dragRegion != null) {
                width = i8 + dragVisualizeOffset.x + (((this.sj * i3) - dragRegion.width()) / 2);
                height = i9 + dragVisualizeOffset.y + ((int) Math.max(0.0f, (this.sk - getShortcutsAndWidgets().getCellContentHeight()) / 2.0f));
            } else {
                width = i8 + (((this.sj * i3) - bitmap.getWidth()) / 2);
                height = i9 + (((this.sk * i4) - bitmap.getHeight()) / 2);
            }
            rect.set(width, height, bitmap.getWidth() + width, bitmap.getHeight() + height);
        }
        bf.a(rect, 1.0f);
        this.sK[this.sL].setTag(bitmap);
        this.sK[this.sL].iM();
        if (aVar.wr != null) {
            aVar.wr.c(j(i, i2));
        }
    }

    public String j(int i, int i2) {
        if (this.sY == 1) {
            return getContext().getString(ba.q.move_to_hotseat_position, Integer.valueOf(Math.max(i, i2) + 1));
        }
        return getContext().getString(ba.q.move_to_empty_cell, Integer.valueOf(i2 + 1), Integer.valueOf(i + 1));
    }

    public void hA() {
        this.sK[this.sL].iN();
        int[] iArr = this.sR;
        this.sR[1] = -1;
        iArr[0] = -1;
    }

    int[] a(int i, int i2, int i3, int i4, int i5, int i6, int[] iArr, int[] iArr2) {
        return a(i, i2, i3, i4, i5, i6, true, iArr, iArr2);
    }

    private void hB() {
        if (this.tv.isEmpty()) {
            for (int i = 0; i < this.sn * this.so; i++) {
                this.tv.push(new Rect());
            }
        }
    }

    private void a(Stack<Rect> stack) {
        while (!stack.isEmpty()) {
            this.tv.push(stack.pop());
        }
    }

    private int[] a(int i, int i2, int i3, int i4, int i5, int i6, boolean z, int[] iArr, int[] iArr2) {
        int i7;
        int[] iArr3;
        Rect rect;
        boolean z2;
        int i8;
        Rect rect2;
        int i9;
        Rect rect3;
        int i10 = i3;
        int i11 = i4;
        int i12 = i5;
        int i13 = i6;
        hB();
        int i14 = (int) (i - ((this.sj * (i12 - 1)) / 2.0f));
        int i15 = (int) (i2 - ((this.sk * (i13 - 1)) / 2.0f));
        int[] iArr4 = iArr != null ? iArr : new int[2];
        Rect rect4 = new Rect(-1, -1, -1, -1);
        Stack<Rect> stack = new Stack<>();
        int i16 = this.sn;
        int i17 = this.so;
        if (i10 <= 0 || i11 <= 0 || i12 <= 0 || i13 <= 0 || i12 < i10 || i13 < i11) {
            return iArr4;
        }
        int i18 = 0;
        double d2 = Double.MAX_VALUE;
        while (i18 < i17 - (i11 - 1)) {
            int i19 = 0;
            while (i19 < i16 - (i10 - 1)) {
                if (z) {
                    for (int i20 = 0; i20 < i10; i20++) {
                        int i21 = 0;
                        while (i21 < i11) {
                            iArr3 = iArr4;
                            if (this.su.amu[i19 + i20][i18 + i21]) {
                                i8 = i14;
                                i7 = i15;
                                rect2 = rect4;
                                break;
                            }
                            i21++;
                            iArr4 = iArr3;
                        }
                    }
                    iArr3 = iArr4;
                    boolean z3 = i10 >= i12;
                    boolean z4 = i11 >= i13;
                    boolean z5 = true;
                    while (true) {
                        if (z3 && z4) {
                            break;
                        }
                        if (!z5 || z3) {
                            i9 = i15;
                            rect3 = rect4;
                            if (!z4) {
                                int i22 = 0;
                                while (i22 < i10) {
                                    int i23 = i18 + i11;
                                    int i24 = i10;
                                    if (i23 > i17 - 1 || this.su.amu[i19 + i22][i23]) {
                                        z4 = true;
                                    }
                                    i22++;
                                    i10 = i24;
                                }
                                int i25 = i10;
                                if (!z4) {
                                    i11++;
                                }
                                i10 = i25;
                            }
                        } else {
                            boolean z6 = z3;
                            int i26 = 0;
                            while (i26 < i11) {
                                Rect rect5 = rect4;
                                int i27 = i19 + i10;
                                int i28 = i15;
                                if (i27 > i16 - 1 || this.su.amu[i27][i18 + i26]) {
                                    z6 = true;
                                }
                                i26++;
                                rect4 = rect5;
                                i15 = i28;
                            }
                            i9 = i15;
                            rect3 = rect4;
                            if (!z6) {
                                i10++;
                            }
                            z3 = z6;
                        }
                        z3 |= i10 >= i12;
                        z4 |= i11 >= i13;
                        z5 = !z5;
                        rect4 = rect3;
                        i15 = i9;
                    }
                    i7 = i15;
                    rect = rect4;
                } else {
                    i7 = i15;
                    iArr3 = iArr4;
                    rect = rect4;
                    i10 = -1;
                    i11 = -1;
                }
                d(i19, i18, this.st);
                Rect pop = this.tv.pop();
                pop.set(i19, i18, i19 + i10, i18 + i11);
                Iterator<Rect> it = stack.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z2 = false;
                        break;
                    }
                    if (it.next().contains(pop)) {
                        z2 = true;
                        break;
                    }
                }
                stack.push(pop);
                i8 = i14;
                double hypot = Math.hypot(r5[0] - i14, r5[1] - i7);
                if (hypot > d2 || z2) {
                    rect2 = rect;
                    if (!pop.contains(rect2)) {
                        i19++;
                        rect4 = rect2;
                        iArr4 = iArr3;
                        i15 = i7;
                        i14 = i8;
                        i10 = i3;
                        i11 = i4;
                        i12 = i5;
                        i13 = i6;
                    }
                } else {
                    rect2 = rect;
                }
                iArr3[0] = i19;
                iArr3[1] = i18;
                if (iArr2 != null) {
                    iArr2[0] = i10;
                    iArr2[1] = i11;
                }
                rect2.set(pop);
                d2 = hypot;
                i19++;
                rect4 = rect2;
                iArr4 = iArr3;
                i15 = i7;
                i14 = i8;
                i10 = i3;
                i11 = i4;
                i12 = i5;
                i13 = i6;
            }
            i18++;
            i10 = i3;
            i11 = i4;
            i12 = i5;
            i13 = i6;
        }
        int[] iArr5 = iArr4;
        if (d2 == Double.MAX_VALUE) {
            iArr5[0] = -1;
            iArr5[1] = -1;
        }
        a(stack);
        return iArr5;
    }

    private int[] a(int i, int i2, int i3, int i4, int[] iArr, boolean[][] zArr, boolean[][] zArr2, int[] iArr2) {
        int i5;
        int i6 = i3;
        int i7 = i4;
        int[] iArr3 = iArr2 != null ? iArr2 : new int[2];
        int i8 = this.sn;
        int i9 = this.so;
        int i10 = 0;
        float f = Float.MAX_VALUE;
        int i11 = Integer.MIN_VALUE;
        while (i10 < i9 - (i7 - 1)) {
            int i12 = i11;
            float f2 = f;
            int i13 = 0;
            while (i13 < i8 - (i6 - 1)) {
                for (int i14 = 0; i14 < i6; i14++) {
                    for (int i15 = 0; i15 < i7; i15++) {
                        if (zArr[i13 + i14][i10 + i15] && (zArr2 == null || zArr2[i14][i15])) {
                            i5 = i13;
                            break;
                        }
                    }
                }
                int i16 = i13 - i;
                i5 = i13;
                int i17 = i10 - i2;
                float hypot = (float) Math.hypot(i16, i17);
                int[] iArr4 = this.st;
                b(i16, i17, iArr4);
                int i18 = (iArr[0] * iArr4[0]) + (iArr[1] * iArr4[1]);
                if (Float.compare(hypot, f2) < 0 || (Float.compare(hypot, f2) == 0 && i18 > i12)) {
                    iArr3[0] = i5;
                    iArr3[1] = i10;
                    f2 = hypot;
                    i12 = i18;
                }
                i13 = i5 + 1;
                i6 = i3;
                i7 = i4;
            }
            i10++;
            f = f2;
            i11 = i12;
            i6 = i3;
            i7 = i4;
        }
        if (f == Float.MAX_VALUE) {
            iArr3[0] = -1;
            iArr3[1] = -1;
        }
        return iArr3;
    }

    private boolean a(View view, Rect rect, int[] iArr, c cVar) {
        com.android.launcher3.util.a aVar = cVar.tI.get(view);
        boolean z = false;
        this.sv.a(aVar, false);
        this.sv.a(rect, true);
        a(aVar.tN, aVar.tO, aVar.spanX, aVar.spanY, iArr, this.sv.amu, (boolean[][]) null, this.mTempLocation);
        if (this.mTempLocation[0] >= 0 && this.mTempLocation[1] >= 0) {
            aVar.tN = this.mTempLocation[0];
            aVar.tO = this.mTempLocation[1];
            z = true;
        }
        this.sv.a(aVar, true);
        return z;
    }

    private class e {
        static final int BOTTOM = 8;
        static final int LEFT = 1;
        static final int RIGHT = 4;
        static final int TOP = 2;
        final ArrayList<View> un;
        final c uo;
        final int[] ur;
        final int[] us;
        final int[] ut;
        final int[] uu;
        int uv;
        boolean uw;
        final Rect uq = new Rect();
        final a ux = new a();

        public e(ArrayList<View> arrayList, c cVar) {
            this.ur = new int[CellLayout.this.so];
            this.us = new int[CellLayout.this.so];
            this.ut = new int[CellLayout.this.sn];
            this.uu = new int[CellLayout.this.sn];
            this.un = (ArrayList) arrayList.clone();
            this.uo = cVar;
            hM();
        }

        void hM() {
            for (int i = 0; i < CellLayout.this.sn; i++) {
                this.ut[i] = -1;
                this.uu[i] = -1;
            }
            for (int i2 = 0; i2 < CellLayout.this.so; i2++) {
                this.ur[i2] = -1;
                this.us[i2] = -1;
            }
            this.uv = 15;
            this.uw = true;
        }

        void Q(int i) {
            int size = this.un.size();
            for (int i2 = 0; i2 < size; i2++) {
                com.android.launcher3.util.a aVar = this.uo.tI.get(this.un.get(i2));
                if (i == 4) {
                    int i3 = aVar.tN + aVar.spanX;
                    for (int i4 = aVar.tO; i4 < aVar.tO + aVar.spanY; i4++) {
                        if (i3 > this.us[i4]) {
                            this.us[i4] = i3;
                        }
                    }
                } else if (i != 8) {
                    switch (i) {
                        case 1:
                            int i5 = aVar.tN;
                            for (int i6 = aVar.tO; i6 < aVar.tO + aVar.spanY; i6++) {
                                if (i5 < this.ur[i6] || this.ur[i6] < 0) {
                                    this.ur[i6] = i5;
                                }
                            }
                            break;
                        case 2:
                            int i7 = aVar.tO;
                            for (int i8 = aVar.tN; i8 < aVar.tN + aVar.spanX; i8++) {
                                if (i7 < this.ut[i8] || this.ut[i8] < 0) {
                                    this.ut[i8] = i7;
                                }
                            }
                            break;
                    }
                } else {
                    int i9 = aVar.tO + aVar.spanY;
                    for (int i10 = aVar.tN; i10 < aVar.tN + aVar.spanX; i10++) {
                        if (i9 > this.uu[i10]) {
                            this.uu[i10] = i9;
                        }
                    }
                }
            }
        }

        boolean a(View view, int i) {
            com.android.launcher3.util.a aVar = this.uo.tI.get(view);
            if ((this.uv & i) == i) {
                Q(i);
                this.uv &= i ^ (-1);
            }
            if (i == 4) {
                for (int i2 = aVar.tO; i2 < aVar.tO + aVar.spanY; i2++) {
                    if (this.us[i2] == aVar.tN) {
                        return true;
                    }
                }
                return false;
            }
            if (i != 8) {
                switch (i) {
                    case 1:
                        for (int i3 = aVar.tO; i3 < aVar.tO + aVar.spanY; i3++) {
                            if (this.ur[i3] == aVar.tN + aVar.spanX) {
                                break;
                            }
                        }
                        break;
                    case 2:
                        for (int i4 = aVar.tN; i4 < aVar.tN + aVar.spanX; i4++) {
                            if (this.ut[i4] == aVar.tO + aVar.spanY) {
                                break;
                            }
                        }
                        break;
                }
                return true;
            }
            for (int i5 = aVar.tN; i5 < aVar.tN + aVar.spanX; i5++) {
                if (this.uu[i5] == aVar.tO) {
                    return true;
                }
            }
            return false;
        }

        void m(int i, int i2) {
            Iterator<View> it = this.un.iterator();
            while (it.hasNext()) {
                com.android.launcher3.util.a aVar = this.uo.tI.get(it.next());
                if (i != 4) {
                    switch (i) {
                        case 1:
                            aVar.tN -= i2;
                            break;
                        case 2:
                            aVar.tO -= i2;
                            break;
                        default:
                            aVar.tO += i2;
                            break;
                    }
                } else {
                    aVar.tN += i2;
                }
            }
            hM();
        }

        public void addView(View view) {
            this.un.add(view);
            hM();
        }

        public Rect hN() {
            if (this.uw) {
                this.uo.a(this.un, this.uq);
            }
            return this.uq;
        }

        class a implements Comparator<View> {
            int uy = 0;

            a() {
            }

            @Override // java.util.Comparator
            public int compare(View view, View view2) {
                com.android.launcher3.util.a aVar = e.this.uo.tI.get(view);
                com.android.launcher3.util.a aVar2 = e.this.uo.tI.get(view2);
                int i = this.uy;
                if (i != 4) {
                    switch (i) {
                        case 1:
                            return (aVar2.tN + aVar2.spanX) - (aVar.tN + aVar.spanX);
                        case 2:
                            return (aVar2.tO + aVar2.spanY) - (aVar.tO + aVar.spanY);
                        default:
                            return aVar.tO - aVar2.tO;
                    }
                }
                return aVar.tN - aVar2.tN;
            }
        }

        public void R(int i) {
            this.ux.uy = i;
            Collections.sort(this.uo.tK, this.ux);
        }
    }

    private boolean a(ArrayList<View> arrayList, Rect rect, int[] iArr, View view, c cVar) {
        int i;
        int i2;
        e eVar = new e(arrayList, cVar);
        Rect hN = eVar.hN();
        boolean z = false;
        if (iArr[0] < 0) {
            i2 = hN.right - rect.left;
            i = 1;
        } else if (iArr[0] > 0) {
            i = 4;
            i2 = rect.right - hN.left;
        } else if (iArr[1] < 0) {
            i = 2;
            i2 = hN.bottom - rect.top;
        } else {
            i = 8;
            i2 = rect.bottom - hN.top;
        }
        if (i2 <= 0) {
            return false;
        }
        Iterator<View> it = arrayList.iterator();
        while (it.hasNext()) {
            this.sv.a(cVar.tI.get(it.next()), false);
        }
        cVar.save();
        eVar.R(i);
        boolean z2 = false;
        while (i2 > 0 && !z2) {
            Iterator<View> it2 = cVar.tK.iterator();
            while (true) {
                if (it2.hasNext()) {
                    View next = it2.next();
                    if (!eVar.un.contains(next) && next != view && eVar.a(next, i)) {
                        if (!((LayoutParams) next.getLayoutParams()).tW) {
                            z2 = true;
                            break;
                        }
                        eVar.addView(next);
                        this.sv.a(cVar.tI.get(next), false);
                    }
                }
            }
            i2--;
            eVar.m(i, 1);
        }
        Rect hN2 = eVar.hN();
        if (z2 || hN2.left < 0 || hN2.right > this.sn || hN2.top < 0 || hN2.bottom > this.so) {
            cVar.restore();
        } else {
            z = true;
        }
        Iterator<View> it3 = eVar.un.iterator();
        while (it3.hasNext()) {
            this.sv.a(cVar.tI.get(it3.next()), true);
        }
        return z;
    }

    private boolean b(ArrayList<View> arrayList, Rect rect, int[] iArr, View view, c cVar) {
        boolean z;
        if (arrayList.size() == 0) {
            return true;
        }
        Rect rect2 = new Rect();
        cVar.a(arrayList, rect2);
        Iterator<View> it = arrayList.iterator();
        while (true) {
            z = false;
            if (!it.hasNext()) {
                break;
            }
            this.sv.a(cVar.tI.get(it.next()), false);
        }
        com.android.launcher3.util.h hVar = new com.android.launcher3.util.h(rect2.width(), rect2.height());
        int i = rect2.top;
        int i2 = rect2.left;
        Iterator<View> it2 = arrayList.iterator();
        while (it2.hasNext()) {
            com.android.launcher3.util.a aVar = cVar.tI.get(it2.next());
            hVar.a(aVar.tN - i2, aVar.tO - i, aVar.spanX, aVar.spanY, true);
        }
        this.sv.a(rect, true);
        a(rect2.left, rect2.top, rect2.width(), rect2.height(), iArr, this.sv.amu, hVar.amu, this.mTempLocation);
        if (this.mTempLocation[0] >= 0 && this.mTempLocation[1] >= 0) {
            int i3 = this.mTempLocation[0] - rect2.left;
            int i4 = this.mTempLocation[1] - rect2.top;
            Iterator<View> it3 = arrayList.iterator();
            while (it3.hasNext()) {
                com.android.launcher3.util.a aVar2 = cVar.tI.get(it3.next());
                aVar2.tN += i3;
                aVar2.tO += i4;
            }
            z = true;
        }
        Iterator<View> it4 = arrayList.iterator();
        while (it4.hasNext()) {
            this.sv.a(cVar.tI.get(it4.next()), true);
        }
        return z;
    }

    private boolean c(ArrayList<View> arrayList, Rect rect, int[] iArr, View view, c cVar) {
        if (Math.abs(iArr[0]) + Math.abs(iArr[1]) > 1) {
            int i = iArr[1];
            iArr[1] = 0;
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[1] = i;
            int i2 = iArr[0];
            iArr[0] = 0;
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[0] = i2;
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            int i3 = iArr[1];
            iArr[1] = 0;
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[1] = i3;
            int i4 = iArr[0];
            iArr[0] = 0;
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[0] = i4;
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
        } else {
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            int i5 = iArr[1];
            iArr[1] = iArr[0];
            iArr[0] = i5;
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            if (a(arrayList, rect, iArr, view, cVar)) {
                return true;
            }
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            int i6 = iArr[1];
            iArr[1] = iArr[0];
            iArr[0] = i6;
        }
        return false;
    }

    private boolean a(int i, int i2, int i3, int i4, int[] iArr, View view, c cVar) {
        com.android.launcher3.util.a aVar;
        if (i < 0 || i2 < 0) {
            return false;
        }
        this.tl.clear();
        int i5 = i3 + i;
        int i6 = i4 + i2;
        this.tm.set(i, i2, i5, i6);
        if (view != null && (aVar = cVar.tI.get(view)) != null) {
            aVar.tN = i;
            aVar.tO = i2;
        }
        Rect rect = new Rect(i, i2, i5, i6);
        Rect rect2 = new Rect();
        for (View view2 : cVar.tI.keySet()) {
            if (view2 != view) {
                com.android.launcher3.util.a aVar2 = cVar.tI.get(view2);
                LayoutParams layoutParams = (LayoutParams) view2.getLayoutParams();
                rect2.set(aVar2.tN, aVar2.tO, aVar2.tN + aVar2.spanX, aVar2.tO + aVar2.spanY);
                if (!Rect.intersects(rect, rect2)) {
                    continue;
                } else {
                    if (!layoutParams.tW) {
                        return false;
                    }
                    this.tl.add(view2);
                }
            }
        }
        cVar.tL = new ArrayList<>(this.tl);
        if (c(this.tl, this.tm, iArr, view, cVar) || b(this.tl, this.tm, iArr, view, cVar)) {
            return true;
        }
        Iterator<View> it = this.tl.iterator();
        while (it.hasNext()) {
            if (!a(it.next(), this.tm, iArr, cVar)) {
                return false;
            }
        }
        return true;
    }

    private void b(float f, float f2, int[] iArr) {
        double atan = Math.atan(f2 / f);
        iArr[0] = 0;
        iArr[1] = 0;
        if (Math.abs(Math.cos(atan)) > 0.5d) {
            iArr[0] = (int) Math.signum(f);
        }
        if (Math.abs(Math.sin(atan)) > 0.5d) {
            iArr[1] = (int) Math.signum(f2);
        }
    }

    private c a(int i, int i2, int i3, int i4, int i5, int i6, int[] iArr, View view, boolean z, c cVar) {
        a(cVar, false);
        this.su.a(this.sv);
        int[] b2 = b(i, i2, i5, i6, new int[2]);
        if (a(b2[0], b2[1], i5, i6, iArr, view, cVar)) {
            cVar.tM = true;
            cVar.tN = b2[0];
            cVar.tO = b2[1];
            cVar.spanX = i5;
            cVar.spanY = i6;
        } else {
            if (i5 > i3 && (i4 == i6 || z)) {
                return a(i, i2, i3, i4, i5 - 1, i6, iArr, view, false, cVar);
            }
            if (i6 > i4) {
                return a(i, i2, i3, i4, i5, i6 - 1, iArr, view, true, cVar);
            }
            cVar.tM = false;
        }
        return cVar;
    }

    private void a(c cVar, boolean z) {
        com.android.launcher3.util.a aVar;
        int childCount = this.sT.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.sT.getChildAt(i);
            LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
            if (z) {
                aVar = new com.android.launcher3.util.a(layoutParams.tP, layoutParams.tQ, layoutParams.tS, layoutParams.tT);
            } else {
                aVar = new com.android.launcher3.util.a(layoutParams.tN, layoutParams.tO, layoutParams.tS, layoutParams.tT);
            }
            cVar.a(childAt, aVar);
        }
    }

    private void a(c cVar, View view) {
        this.sv.clear();
        int childCount = this.sT.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.sT.getChildAt(i);
            if (childAt != view) {
                LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
                com.android.launcher3.util.a aVar = cVar.tI.get(childAt);
                if (aVar != null) {
                    layoutParams.tP = aVar.tN;
                    layoutParams.tQ = aVar.tO;
                    layoutParams.tS = aVar.spanX;
                    layoutParams.tT = aVar.spanY;
                    this.sv.a(aVar, true);
                }
            }
        }
        this.sv.a((com.android.launcher3.util.a) cVar, true);
    }

    private void a(c cVar, View view, boolean z) {
        com.android.launcher3.util.a aVar;
        com.android.launcher3.util.h hVar = this.sv;
        hVar.clear();
        int childCount = this.sT.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.sT.getChildAt(i);
            if (childAt != view && (aVar = cVar.tI.get(childAt)) != null) {
                a(childAt, aVar.tN, aVar.tO, 150, 0, false, false);
                hVar.a(aVar, true);
            }
        }
        if (z) {
            hVar.a((com.android.launcher3.util.a) cVar, true);
        }
    }

    private void a(c cVar, View view, int i, int i2) {
        int childCount = this.sT.getChildCount();
        for (int i3 = 0; i3 < childCount; i3++) {
            View childAt = this.sT.getChildAt(i3);
            if (childAt != view) {
                com.android.launcher3.util.a aVar = cVar.tI.get(childAt);
                boolean z = (i2 != 0 || cVar.tL == null || cVar.tL.contains(childAt)) ? false : true;
                LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
                if (aVar != null && !z) {
                    new d(childAt, i2, layoutParams.tN, layoutParams.tO, aVar.tN, aVar.tO, aVar.spanX, aVar.spanY).hK();
                }
            }
        }
    }

    class d {
        private static final int ug = 300;
        private static final int uh = 350;
        private static final float ui = 4.0f;
        public static final int uj = 0;
        public static final int uk = 1;
        final int mode;
        final View tY;
        float tZ;
        float ua;
        float ub;
        float uc;
        final float ud;
        float ue;
        boolean uf = false;
        Animator ul;

        public d(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7) {
            CellLayout.this.a(i2, i3, i6, i7, CellLayout.this.st);
            int i8 = CellLayout.this.st[0];
            int i9 = CellLayout.this.st[1];
            CellLayout.this.a(i4, i5, i6, i7, CellLayout.this.st);
            int i10 = CellLayout.this.st[0] - i8;
            int i11 = CellLayout.this.st[1] - i9;
            this.tY = view;
            this.mode = i;
            V(false);
            this.ud = (1.0f - (ui / view.getWidth())) * this.ue;
            this.tZ = this.ub;
            this.ua = this.uc;
            int i12 = i == 0 ? -1 : 1;
            if (i10 == i11 && i10 == 0) {
                return;
            }
            if (i11 == 0) {
                this.tZ += (-i12) * Math.signum(i10) * CellLayout.this.tk;
                return;
            }
            if (i10 == 0) {
                this.ua += (-i12) * Math.signum(i11) * CellLayout.this.tk;
                return;
            }
            double atan = Math.atan(r2 / r1);
            float f = this.tZ;
            float f2 = -i12;
            double signum = Math.signum(i10) * f2;
            double cos = Math.cos(atan);
            double d = CellLayout.this.tk;
            Double.isNaN(d);
            double abs = Math.abs(cos * d);
            Double.isNaN(signum);
            this.tZ = f + ((int) (signum * abs));
            float f3 = this.ua;
            double signum2 = f2 * Math.signum(i11);
            double sin = Math.sin(atan);
            double d2 = CellLayout.this.tk;
            Double.isNaN(d2);
            double abs2 = Math.abs(sin * d2);
            Double.isNaN(signum2);
            this.ua = f3 + ((int) (signum2 * abs2));
        }

        void V(boolean z) {
            if (z) {
                if (this.tY instanceof LauncherAppWidgetHostView) {
                    LauncherAppWidgetHostView launcherAppWidgetHostView = (LauncherAppWidgetHostView) this.tY;
                    this.ue = launcherAppWidgetHostView.getScaleToFit();
                    this.ub = launcherAppWidgetHostView.getTranslationForCentering().x;
                    this.uc = launcherAppWidgetHostView.getTranslationForCentering().y;
                    return;
                }
                this.ue = 1.0f;
                this.ub = 0.0f;
                this.uc = 0.0f;
                return;
            }
            this.ue = this.tY.getScaleX();
            this.ub = this.tY.getTranslationX();
            this.uc = this.tY.getTranslationY();
        }

        void hK() {
            boolean z = this.tZ == this.ub && this.ua == this.uc;
            if (CellLayout.this.sP.containsKey(this.tY)) {
                CellLayout.this.sP.get(this.tY).cancel();
                CellLayout.this.sP.remove(this.tY);
                if (z) {
                    hL();
                    return;
                }
            }
            if (z) {
                return;
            }
            ValueAnimator ofFloat = ac.ofFloat(0.0f, 1.0f);
            this.ul = ofFloat;
            if (!bf.ag(CellLayout.this.getContext())) {
                ofFloat.setRepeatMode(2);
                ofFloat.setRepeatCount(-1);
            }
            ofFloat.setDuration(this.mode == 0 ? 350L : 300L);
            ofFloat.setStartDelay((int) (Math.random() * 60.0d));
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.CellLayout.d.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    float f = (d.this.mode == 0 && d.this.uf) ? 1.0f : floatValue;
                    float f2 = 1.0f - f;
                    float f3 = (d.this.tZ * f) + (d.this.ub * f2);
                    float f4 = (f * d.this.ua) + (f2 * d.this.uc);
                    d.this.tY.setTranslationX(f3);
                    d.this.tY.setTranslationY(f4);
                    float f5 = (d.this.ud * floatValue) + ((1.0f - floatValue) * d.this.ue);
                    d.this.tY.setScaleX(f5);
                    d.this.tY.setScaleY(f5);
                }
            });
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.CellLayout.d.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                    d.this.V(true);
                    d.this.uf = true;
                }
            });
            CellLayout.this.sP.put(this.tY, this);
            ofFloat.start();
        }

        private void cancel() {
            if (this.ul != null) {
                this.ul.cancel();
            }
        }

        void hL() {
            if (this.ul != null) {
                this.ul.cancel();
            }
            V(true);
            this.ul = ac.a(this.tY, new gn().P(this.ue).L(this.ub).M(this.uc).oC()).setDuration(150L);
            this.ul.setInterpolator(new DecelerateInterpolator(1.5f));
            this.ul.start();
        }
    }

    private void hC() {
        Iterator<d> it = this.sP.values().iterator();
        while (it.hasNext()) {
            it.next().hL();
        }
        this.sP.clear();
    }

    private void hD() {
        int i;
        int i2;
        this.sv.a(this.su);
        long c2 = this.pD.jt().c(this);
        if (this.sY == 1) {
            c2 = -1;
            i = -101;
        } else {
            i = -100;
        }
        int childCount = this.sT.getChildCount();
        int i3 = 0;
        while (i3 < childCount) {
            View childAt = this.sT.getChildAt(i3);
            LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
            aa aaVar = (aa) childAt.getTag();
            if (aaVar != null) {
                boolean z = (aaVar.tN == layoutParams.tP && aaVar.tO == layoutParams.tQ && aaVar.spanX == layoutParams.tS && aaVar.spanY == layoutParams.tT) ? false : true;
                int i4 = layoutParams.tP;
                layoutParams.tN = i4;
                aaVar.tN = i4;
                int i5 = layoutParams.tQ;
                layoutParams.tO = i5;
                aaVar.tO = i5;
                aaVar.spanX = layoutParams.tS;
                aaVar.spanY = layoutParams.tT;
                if (z) {
                    i2 = i3;
                    this.pD.jz().a(aaVar, i, c2, aaVar.tN, aaVar.tO, aaVar.spanX, aaVar.spanY);
                    i3 = i2 + 1;
                }
            }
            i2 = i3;
            i3 = i2 + 1;
        }
    }

    private void setUseTempCoords(boolean z) {
        int childCount = this.sT.getChildCount();
        for (int i = 0; i < childCount; i++) {
            ((LayoutParams) this.sT.getChildAt(i).getLayoutParams()).tR = z;
        }
    }

    private c a(int i, int i2, int i3, int i4, int i5, int i6, View view, c cVar) {
        int[] iArr = new int[2];
        int[] iArr2 = new int[2];
        a(i, i2, i3, i4, i5, i6, iArr, iArr2);
        if (iArr[0] >= 0 && iArr[1] >= 0) {
            a(cVar, false);
            cVar.tN = iArr[0];
            cVar.tO = iArr[1];
            cVar.spanX = iArr2[0];
            cVar.spanY = iArr2[1];
            cVar.tM = true;
        } else {
            cVar.tM = false;
        }
        return cVar;
    }

    private void a(int i, int i2, int i3, int i4, View view, int[] iArr) {
        int[] iArr2 = new int[2];
        b(i, i2, i3, i4, iArr2);
        Rect rect = new Rect();
        a(iArr2[0], iArr2[1], i3, i4, rect);
        rect.offset(i - rect.centerX(), i2 - rect.centerY());
        Rect rect2 = new Rect();
        a(iArr2[0], iArr2[1], i3, i4, view, rect2, this.tl);
        int width = rect2.width();
        int height = rect2.height();
        a(rect2.left, rect2.top, rect2.width(), rect2.height(), rect2);
        int centerX = (rect2.centerX() - i) / i3;
        int centerY = (rect2.centerY() - i2) / i4;
        if (width == this.sn || i3 == this.sn) {
            centerX = 0;
        }
        if (height == this.so || i4 == this.so) {
            centerY = 0;
        }
        if (centerX == 0 && centerY == 0) {
            iArr[0] = 1;
            iArr[1] = 0;
        } else {
            b(centerX, centerY, iArr);
        }
    }

    private void a(int i, int i2, int i3, int i4, View view, Rect rect, ArrayList<View> arrayList) {
        if (rect != null) {
            rect.set(i, i2, i + i3, i2 + i4);
        }
        arrayList.clear();
        Rect rect2 = new Rect(i, i2, i3 + i, i4 + i2);
        Rect rect3 = new Rect();
        int childCount = this.sT.getChildCount();
        for (int i5 = 0; i5 < childCount; i5++) {
            View childAt = this.sT.getChildAt(i5);
            if (childAt != view) {
                LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
                rect3.set(layoutParams.tN, layoutParams.tO, layoutParams.tN + layoutParams.tS, layoutParams.tO + layoutParams.tT);
                if (Rect.intersects(rect2, rect3)) {
                    this.tl.add(childAt);
                    if (rect != null) {
                        rect.union(rect3);
                    }
                }
            }
        }
    }

    boolean b(int i, int i2, int i3, int i4, View view, int[] iArr) {
        int[] b2 = b(i, i2, i3, i4, iArr);
        a(b2[0], b2[1], i3, i4, view, (Rect) null, this.tl);
        return !this.tl.isEmpty();
    }

    void hE() {
        hC();
        if (hF()) {
            int childCount = this.sT.getChildCount();
            for (int i = 0; i < childCount; i++) {
                View childAt = this.sT.getChildAt(i);
                LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
                if (layoutParams.tP != layoutParams.tN || layoutParams.tQ != layoutParams.tO) {
                    layoutParams.tP = layoutParams.tN;
                    layoutParams.tQ = layoutParams.tO;
                    a(childAt, layoutParams.tN, layoutParams.tO, 150, 0, false, false);
                }
            }
            setItemPlacementDirty(false);
        }
    }

    boolean a(int i, int i2, int i3, int i4, View view, int[] iArr, boolean z) {
        int[] iArr2 = new int[2];
        a(i, i2, i3, i4, iArr2);
        c a2 = a(iArr2[0], iArr2[1], i3, i4, i3, i4, iArr, view, true, new c());
        setUseTempCoords(true);
        if (a2 != null && a2.tM) {
            a(a2, view);
            setItemPlacementDirty(true);
            a(a2, view, z);
            if (z) {
                hD();
                hC();
                setItemPlacementDirty(false);
            } else {
                a(a2, view, 150, 1);
            }
            this.sT.requestLayout();
        }
        return a2.tM;
    }

    /* JADX WARN: Code restructure failed: missing block: B:29:0x00f9, code lost:
    
        if (r29 == 3) goto L44;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    int[] a(int i, int i2, int i3, int i4, int i5, int i6, View view, int[] iArr, int[] iArr2, int i7) {
        int i8;
        int i9;
        int i10;
        int[] b2 = b(i, i2, i5, i6, iArr);
        int[] iArr3 = iArr2 == null ? new int[2] : iArr2;
        if ((i7 == 2 || i7 == 3 || i7 == 4) && this.tn[0] != -100) {
            this.pM[0] = this.tn[0];
            this.pM[1] = this.tn[1];
            if (i7 == 2 || i7 == 3) {
                this.tn[0] = -100;
                this.tn[1] = -100;
            }
        } else {
            a(i, i2, i5, i6, view, this.pM);
            this.tn[0] = this.pM[0];
            this.tn[1] = this.pM[1];
        }
        c a2 = a(i, i2, i3, i4, i5, i6, this.pM, view, true, new c());
        c a3 = a(i, i2, i3, i4, i5, i6, view, new c());
        if (a2.tM && a2.hJ() >= a3.hJ()) {
            a3 = a2;
        } else if (!a3.tM) {
            a3 = null;
        }
        if (i7 == 0) {
            if (a3 != null) {
                a(a3, view, 0, 0);
                b2[0] = a3.tN;
                b2[1] = a3.tO;
                iArr3[0] = a3.spanX;
                iArr3[1] = a3.spanY;
            } else {
                iArr3[1] = -1;
                iArr3[0] = -1;
                b2[1] = -1;
                b2[0] = -1;
            }
            return b2;
        }
        boolean z = true;
        setUseTempCoords(true);
        if (a3 != null) {
            b2[0] = a3.tN;
            b2[1] = a3.tO;
            iArr3[0] = a3.spanX;
            iArr3[1] = a3.spanY;
            if (i7 != 1) {
                i9 = 2;
                i10 = i7 != 2 ? 3 : 3;
            } else {
                i9 = 2;
            }
            a(a3, view);
            setItemPlacementDirty(true);
            a(a3, view, i7 == i9);
            if (i7 == i9 || i7 == i10) {
                hD();
                hC();
                setItemPlacementDirty(false);
            } else {
                a(a3, view, 150, 1);
            }
            i8 = 2;
        } else {
            iArr3[1] = -1;
            iArr3[0] = -1;
            b2[1] = -1;
            b2[0] = -1;
            i8 = 2;
            z = false;
        }
        if (i7 == i8 || !z) {
            setUseTempCoords(false);
        }
        this.sT.requestLayout();
        return b2;
    }

    void setItemPlacementDirty(boolean z) {
        this.sQ = z;
    }

    boolean hF() {
        return this.sQ;
    }

    private static class c extends com.android.launcher3.util.a {
        final ArrayMap<View, com.android.launcher3.util.a> tI;
        private final ArrayMap<View, com.android.launcher3.util.a> tJ;
        final ArrayList<View> tK;
        ArrayList<View> tL;
        boolean tM;

        private c() {
            this.tI = new ArrayMap<>();
            this.tJ = new ArrayMap<>();
            this.tK = new ArrayList<>();
            this.tM = false;
        }

        void save() {
            for (View view : this.tI.keySet()) {
                this.tJ.get(view).a(this.tI.get(view));
            }
        }

        void restore() {
            for (View view : this.tJ.keySet()) {
                this.tI.get(view).a(this.tJ.get(view));
            }
        }

        void a(View view, com.android.launcher3.util.a aVar) {
            this.tI.put(view, aVar);
            this.tJ.put(view, new com.android.launcher3.util.a());
            this.tK.add(view);
        }

        int hJ() {
            return this.spanX * this.spanY;
        }

        void a(ArrayList<View> arrayList, Rect rect) {
            Iterator<View> it = arrayList.iterator();
            boolean z = true;
            while (it.hasNext()) {
                com.android.launcher3.util.a aVar = this.tI.get(it.next());
                if (z) {
                    rect.set(aVar.tN, aVar.tO, aVar.tN + aVar.spanX, aVar.tO + aVar.spanY);
                    z = false;
                } else {
                    rect.union(aVar.tN, aVar.tO, aVar.tN + aVar.spanX, aVar.tO + aVar.spanY);
                }
            }
        }
    }

    public int[] b(int i, int i2, int i3, int i4, int[] iArr) {
        return a(i, i2, i3, i4, i3, i4, false, iArr, null);
    }

    boolean hG() {
        return a((int[]) null, 1, 1);
    }

    public boolean a(int[] iArr, int i, int i2) {
        if (iArr == null) {
            iArr = new int[2];
        }
        return this.su.b(iArr, i, i2);
    }

    public int k(int i, int i2) {
        return this.su.W(i, i2);
    }

    void hH() {
        this.mDragging = true;
    }

    void hI() {
        if (this.mDragging) {
            this.mDragging = false;
        }
        int[] iArr = this.sR;
        this.sR[1] = -1;
        iArr[0] = -1;
        this.sK[this.sL].iN();
        this.sL = (this.sL + 1) % this.sK.length;
        hE();
        setIsDragOverlapping(false);
    }

    public void a(View view) {
        if (view != null) {
            ((LayoutParams) view.getLayoutParams()).tX = true;
            view.requestLayout();
            b(view);
        }
    }

    public void b(int i, int i2, int i3, int i4, Rect rect) {
        int i5 = this.sj;
        int i6 = this.sk;
        int paddingLeft = getPaddingLeft() + getFixedPaddingLeft() + (i * i5);
        int paddingTop = getPaddingTop() + getFixedPaddingTop() + (i2 * i6);
        rect.set(paddingLeft, paddingTop, (i3 * i5) + paddingLeft, (i4 * i6) + paddingTop);
    }

    public void b(View view) {
        if (view == null || view.getParent() != this.sT) {
            return;
        }
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        this.su.a(layoutParams.tN, layoutParams.tO, layoutParams.tS, layoutParams.tT, true);
    }

    public void c(View view) {
        if (view == null || view.getParent() != this.sT) {
            return;
        }
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        this.su.a(layoutParams.tN, layoutParams.tO, layoutParams.tS, layoutParams.tT, false);
    }

    public int getDesiredWidth() {
        return getPaddingLeft() + getPaddingRight() + (this.sn * this.sj);
    }

    public int getDesiredHeight() {
        return getPaddingTop() + getPaddingBottom() + (this.so * this.sk);
    }

    public boolean l(int i, int i2) {
        if (i < this.sn && i2 < this.so) {
            return this.su.amu[i][i2];
        }
        throw new RuntimeException("Position exceeds the bound of this CellLayout");
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new LayoutParams(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof LayoutParams;
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new LayoutParams(layoutParams);
    }

    public static class LayoutParams extends ViewGroup.MarginLayoutParams {

        @ViewDebug.ExportedProperty
        public int tN;

        @ViewDebug.ExportedProperty
        public int tO;
        public int tP;
        public int tQ;
        public boolean tR;

        @ViewDebug.ExportedProperty
        public int tS;

        @ViewDebug.ExportedProperty
        public int tT;
        public boolean tU;
        public boolean tV;
        public boolean tW;
        boolean tX;

        @ViewDebug.ExportedProperty
        public int x;

        @ViewDebug.ExportedProperty
        public int y;

        public LayoutParams(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.tU = true;
            this.tV = false;
            this.tW = true;
            this.tS = 1;
            this.tT = 1;
        }

        public LayoutParams(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.tU = true;
            this.tV = false;
            this.tW = true;
            this.tS = 1;
            this.tT = 1;
        }

        public LayoutParams(LayoutParams layoutParams) {
            super((ViewGroup.MarginLayoutParams) layoutParams);
            this.tU = true;
            this.tV = false;
            this.tW = true;
            this.tN = layoutParams.tN;
            this.tO = layoutParams.tO;
            this.tS = layoutParams.tS;
            this.tT = layoutParams.tT;
        }

        public LayoutParams(int i, int i2, int i3, int i4) {
            super(-1, -1);
            this.tU = true;
            this.tV = false;
            this.tW = true;
            this.tN = i;
            this.tO = i2;
            this.tS = i3;
            this.tT = i4;
        }

        public void a(int i, int i2, boolean z, int i3) {
            a(i, i2, z, i3, 1.0f, 1.0f);
        }

        public void a(int i, int i2, boolean z, int i3, float f, float f2) {
            if (this.tU) {
                int i4 = this.tS;
                int i5 = this.tT;
                int i6 = this.tR ? this.tP : this.tN;
                int i7 = this.tR ? this.tQ : this.tO;
                if (z) {
                    i6 = (i3 - i6) - this.tS;
                }
                this.width = (int) ((((i4 * i) / f) - this.leftMargin) - this.rightMargin);
                this.height = (int) ((((i5 * i2) / f2) - this.topMargin) - this.bottomMargin);
                this.x = (i6 * i) + this.leftMargin;
                this.y = (i7 * i2) + this.topMargin;
            }
        }

        public String toString() {
            return "(" + this.tN + ", " + this.tO + ")";
        }

        public void setWidth(int i) {
            this.width = i;
        }

        public int getWidth() {
            return this.width;
        }

        public void setHeight(int i) {
            this.height = i;
        }

        public int getHeight() {
            return this.height;
        }

        public void setX(int i) {
            this.x = i;
        }

        public int getX() {
            return this.x;
        }

        public void setY(int i) {
            this.y = i;
        }

        public int getY() {
            return this.y;
        }
    }

    public static final class a extends com.android.launcher3.util.a {
        public final View tF;
        final long tG;
        final long tH;

        public a(View view, aa aaVar) {
            this.tN = aaVar.tN;
            this.tO = aaVar.tO;
            this.spanX = aaVar.spanX;
            this.spanY = aaVar.spanY;
            this.tF = view;
            this.tG = aaVar.tG;
            this.tH = aaVar.tH;
        }

        @Override // com.android.launcher3.util.a
        public String toString() {
            StringBuilder sb = new StringBuilder();
            sb.append("Cell[view=");
            sb.append(this.tF == null ? "null" : this.tF.getClass());
            sb.append(", x=");
            sb.append(this.tN);
            sb.append(", y=");
            sb.append(this.tO);
            sb.append("]");
            return sb.toString();
        }
    }

    public boolean a(aa aaVar) {
        int[] iArr = new int[2];
        char c2 = 0;
        int i = 0;
        while (i < getCountX()) {
            int i2 = 0;
            while (i2 < getCountY()) {
                c(i, i2, iArr);
                int i3 = i2;
                if (a(iArr[c2], iArr[1], aaVar.zf, aaVar.zg, aaVar.spanX, aaVar.spanY, this.pM, (View) null, true, new c()).tM) {
                    return true;
                }
                i2 = i3 + 1;
                c2 = 0;
            }
            i++;
            c2 = 0;
        }
        return false;
    }

    public boolean b(int i, int i2, int i3, int i4) {
        return this.su.b(i, i2, i3, i4);
    }

    public float P(int i) {
        float x = (getX() - ((i - getMeasuredWidth()) / 2)) + this.pD.jt().getX();
        this.tw = x;
        return x;
    }
}
