package com.android.launcher3.folder;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.ArrayMap;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.PagedView;
import com.android.launcher3.ShortcutAndWidgetContainer;
import com.android.launcher3.Workspace;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.k;
import com.android.launcher3.p;
import com.android.launcher3.pageindicators.PageIndicator;
import def.ha;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;

/* loaded from: classes.dex */
public class FolderPagedView extends PagedView {
    private static final String TAG = "FolderPagedView";
    private static final boolean ZR = true;
    private static final int ZS = 30;
    private static final float ZT = 0.9f;
    private static final float ZU = 0.07f;
    private static final int[] ZV = new int[2];
    private static final int tj = 230;
    private PageIndicator Gr;
    private final ha Vr;

    @ViewDebug.ExportedProperty(category = "launcher")
    private final int ZN;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int ZP;
    final ArrayMap<View, Runnable> ZW;

    @ViewDebug.ExportedProperty(category = "launcher")
    private final int ZX;

    @ViewDebug.ExportedProperty(category = "launcher")
    private final int ZY;
    private int ZZ;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int aaa;
    private p.a aab;
    private final LayoutInflater mInflater;
    public final boolean mIsRtl;
    private Folder wQ;

    public boolean isFull() {
        return false;
    }

    public FolderPagedView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.ZW = new ArrayMap<>();
        ad.U(context);
        this.ZX = 3;
        this.ZY = 3;
        this.ZN = this.ZX * this.ZY;
        this.mInflater = LayoutInflater.from(context);
        this.mIsRtl = bf.b(getResources());
        setImportantForAccessibility(1);
        this.Vr = new ha(this);
    }

    public void setFolder(Folder folder) {
        this.wQ = folder;
        this.aab = new p.a(folder);
        this.Gr = (PageIndicator) folder.findViewById(ba.j.folder_page_indicator);
        u(folder);
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0025  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void a(int i, int i2, int i3, int i4, int i5, int i6, int[] iArr) {
        int i7;
        int i8;
        boolean z;
        int max;
        int i9;
        if (i >= i6) {
            i8 = i4;
            i7 = i5;
            z = true;
        } else {
            i7 = i3;
            i8 = i2;
            z = false;
        }
        while (!z) {
            if (i8 * i7 < i) {
                if ((i8 <= i7 || i7 == i5) && i8 < i4) {
                    max = i8 + 1;
                } else if (i7 < i5) {
                    i9 = i7 + 1;
                    max = i8;
                    if (i9 == 0) {
                        i9++;
                    }
                } else {
                    max = i8;
                }
                i9 = i7;
                if (i9 == 0) {
                }
            } else {
                int i10 = i7 - 1;
                if (i10 * i8 >= i && i7 >= i8) {
                    i9 = Math.max(0, i10);
                    max = i8;
                } else {
                    int i11 = i8 - 1;
                    max = i11 * i7 >= i ? Math.max(0, i11) : i8;
                    i9 = i7;
                }
            }
            boolean z2 = max == i8 && i9 == i7;
            i7 = i9;
            z = z2;
            i8 = max;
        }
        iArr[0] = i8;
        iArr[1] = i7;
    }

    public void setupContentDimensions(int i) {
        this.ZZ = i;
        a(i, this.ZP, this.aaa, this.ZX, this.ZY, this.ZN, ZV);
        this.ZP = this.ZX;
        this.aaa = this.ZY;
        for (int pageCount = getPageCount() - 1; pageCount >= 0; pageCount--) {
            ah(pageCount).setGridSize(this.ZP, this.aaa);
        }
    }

    @Override // com.android.launcher3.PagedView, android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        this.Vr.draw(canvas);
        super.dispatchDraw(canvas);
    }

    public ArrayList<bb> k(ArrayList<bb> arrayList) {
        ArrayList<View> arrayList2 = new ArrayList<>();
        ArrayList<bb> arrayList3 = new ArrayList<>();
        Iterator<bb> it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(h(it.next()));
        }
        a(arrayList2, arrayList2.size(), false);
        return arrayList3;
    }

    public void bj(int i) {
        ArrayList<View> arrayList = new ArrayList<>(this.wQ.getItemsInReadingOrder());
        arrayList.add(bf.c(i, 0, arrayList.size()), null);
        a(arrayList, arrayList.size(), false);
    }

    public int qr() {
        int itemCount = getItemCount();
        bj(itemCount);
        setCurrentPage(itemCount / this.ZN);
        return itemCount;
    }

    public View b(bb bbVar, int i) {
        View h = h(bbVar);
        bj(i);
        a(h, bbVar, i);
        return h;
    }

    public void a(View view, bb bbVar, int i) {
        int i2 = i % this.ZN;
        int i3 = i / this.ZN;
        bbVar.zh = i;
        bbVar.tN = i2 % this.ZP;
        bbVar.tO = i2 / this.ZP;
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
        layoutParams.tN = bbVar.tN;
        layoutParams.tO = bbVar.tO;
        CellLayout ah = ah(i3);
        if (ah != null) {
            ah.a(view, -1, this.wQ.pD.d(bbVar), layoutParams, true);
        }
    }

    @SuppressLint({"InflateParams"})
    public View h(bb bbVar) {
        BubbleTextView bubbleTextView = (BubbleTextView) this.mInflater.inflate(ba.m.folder_application, (ViewGroup) null, false);
        bubbleTextView.a(bbVar);
        bubbleTextView.setHapticFeedbackEnabled(false);
        bubbleTextView.setOnClickListener(this.wQ);
        bubbleTextView.setOnLongClickListener(this.wQ);
        bubbleTextView.setOnFocusChangeListener(this.Vr);
        bubbleTextView.setOnKeyListener(this.aab);
        bubbleTextView.setLayoutParams(new CellLayout.LayoutParams(bbVar.tN, bbVar.tO, bbVar.spanX, bbVar.spanY));
        return bubbleTextView;
    }

    @Override // com.android.launcher3.PagedView
    /* renamed from: bk, reason: merged with bridge method [inline-methods] */
    public CellLayout ah(int i) {
        return (CellLayout) getChildAt(i);
    }

    public CellLayout getCurrentCellLayout() {
        return ah(getNextPage());
    }

    private CellLayout qs() {
        k gT = Launcher.S(getContext()).gT();
        CellLayout cellLayout = (CellLayout) this.mInflater.inflate(ba.m.folder_page, (ViewGroup) this, false);
        cellLayout.setCellDimensions(gT.vJ, gT.vK);
        cellLayout.getShortcutsAndWidgets().setMotionEventSplittingEnabled(false);
        cellLayout.setInvertIfRtl(true);
        cellLayout.setGridSize(this.ZP, this.aaa);
        addView(cellLayout, -1, generateDefaultLayoutParams());
        return cellLayout;
    }

    @Override // com.android.launcher3.PagedView
    protected int getChildGap() {
        return getPaddingLeft() + getPaddingRight();
    }

    public void setFixedSize(int i, int i2) {
        int paddingLeft = i - (getPaddingLeft() + getPaddingRight());
        int paddingTop = i2 - (getPaddingTop() + getPaddingBottom());
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            ((CellLayout) getChildAt(childCount)).setFixedSize(paddingLeft, paddingTop);
        }
    }

    public void K(View view) {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            ah(childCount).removeView(view);
        }
    }

    @Override // android.view.View
    protected void onScrollChanged(int i, int i2, int i3, int i4) {
        super.onScrollChanged(i, i2, i3, i4);
        this.Gr.setScroll(i, this.FQ);
    }

    public void a(ArrayList<View> arrayList, int i) {
        a(arrayList, i, true);
    }

    @SuppressLint({"RtlHardcoded"})
    private void a(ArrayList<View> arrayList, int i, boolean z) {
        int i2;
        int i3 = i;
        ArrayList arrayList2 = new ArrayList();
        for (int i4 = 0; i4 < getChildCount(); i4++) {
            CellLayout cellLayout = (CellLayout) getChildAt(i4);
            cellLayout.removeAllViews();
            arrayList2.add(cellLayout);
        }
        setupContentDimensions(i3);
        Iterator it = arrayList2.iterator();
        c cVar = new c(Launcher.S(getContext()).gT().uT);
        int i5 = 0;
        CellLayout cellLayout2 = null;
        int i6 = 0;
        int i7 = 0;
        while (i5 < i3) {
            View view = arrayList.size() > i5 ? arrayList.get(i5) : null;
            if (cellLayout2 == null || i6 >= this.ZN) {
                if (it.hasNext()) {
                    cellLayout2 = (CellLayout) it.next();
                } else {
                    cellLayout2 = qs();
                }
                i6 = 0;
            }
            if (view != null) {
                CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
                int i8 = i6 % this.ZP;
                int i9 = i6 / this.ZP;
                aa aaVar = (aa) view.getTag();
                if (aaVar.tN != i8 || aaVar.tO != i9 || aaVar.zh != i7) {
                    aaVar.tN = i8;
                    aaVar.tO = i9;
                    aaVar.zh = i7;
                    if (z) {
                        this.wQ.pD.jz().b(aaVar, this.wQ.Yy.id, 0L, aaVar.tN, aaVar.tO);
                    }
                }
                layoutParams.tN = aaVar.tN;
                layoutParams.tO = aaVar.tO;
                cellLayout2.a(view, -1, this.wQ.pD.d(aaVar), layoutParams, true);
                if (cVar.bi(i7) && (view instanceof BubbleTextView)) {
                    ((BubbleTextView) view).hf();
                }
            }
            i7++;
            i6++;
            i5++;
            i3 = i;
        }
        boolean z2 = false;
        while (it.hasNext()) {
            removeView((View) it.next());
            z2 = true;
        }
        if (z2) {
            i2 = 0;
            setCurrentPage(0);
        } else {
            i2 = 0;
        }
        setEnableOverscroll(getPageCount() > 1);
        PageIndicator pageIndicator = this.Gr;
        if (getPageCount() <= 1) {
            i2 = 8;
        }
        pageIndicator.setVisibility(i2);
        this.wQ.YB.setGravity(getPageCount() > 1 ? this.mIsRtl ? 5 : 3 : 1);
    }

    public int getDesiredWidth() {
        if (getPageCount() <= 0) {
            return 0;
        }
        return getPaddingRight() + ah(0).getDesiredWidth() + getPaddingLeft();
    }

    public int getDesiredHeight() {
        if (getPageCount() <= 0) {
            return 0;
        }
        return getPaddingBottom() + ah(0).getDesiredHeight() + getPaddingTop();
    }

    public int getItemCount() {
        int childCount = getChildCount() - 1;
        if (childCount < 0) {
            return 0;
        }
        return ah(childCount).getShortcutsAndWidgets().getChildCount() + (childCount * this.ZN);
    }

    public int L(int i, int i2) {
        int nextPage = getNextPage();
        CellLayout ah = ah(nextPage);
        ah.b(i, i2, 1, 1, ZV);
        if (this.wQ.qc()) {
            ZV[0] = (ah.getCountX() - ZV[0]) - 1;
        }
        return Math.min(this.ZZ - 1, (nextPage * this.ZN) + (ZV[1] * this.ZP) + ZV[0]);
    }

    public View getFirstItem() {
        if (getChildCount() < 1) {
            return null;
        }
        ShortcutAndWidgetContainer shortcutsAndWidgets = getCurrentCellLayout().getShortcutsAndWidgets();
        if (this.ZP > 0) {
            return shortcutsAndWidgets.i(0, 0);
        }
        return shortcutsAndWidgets.getChildAt(0);
    }

    public View getLastItem() {
        if (getChildCount() < 1) {
            return null;
        }
        ShortcutAndWidgetContainer shortcutsAndWidgets = getCurrentCellLayout().getShortcutsAndWidgets();
        int childCount = shortcutsAndWidgets.getChildCount() - 1;
        if (this.ZP > 0) {
            return shortcutsAndWidgets.i(childCount % this.ZP, childCount / this.ZP);
        }
        return shortcutsAndWidgets.getChildAt(childCount);
    }

    public View c(Workspace.c cVar) {
        for (int i = 0; i < getChildCount(); i++) {
            CellLayout ah = ah(i);
            for (int i2 = 0; i2 < ah.getCountY(); i2++) {
                for (int i3 = 0; i3 < ah.getCountX(); i3++) {
                    View i4 = ah.i(i3, i2);
                    if (i4 != null && cVar.evaluate((aa) i4.getTag(), i4)) {
                        return i4;
                    }
                }
            }
        }
        return null;
    }

    public String getAccessibilityDescription() {
        return getContext().getString(ba.q.folder_opened, Integer.valueOf(this.ZP), Integer.valueOf(this.aaa));
    }

    public void setFocusOnFirstChild() {
        View i = getCurrentCellLayout().i(0, 0);
        if (i != null) {
            i.requestFocus();
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void ak(int i) {
        super.ak(i);
        if (this.wQ != null) {
            this.wQ.qk();
        }
    }

    public void bl(int i) {
        int am = (am(getNextPage()) + ((int) (((i == 0) ^ this.mIsRtl ? -0.07f : ZU) * getWidth()))) - getScrollX();
        if (am != 0) {
            this.FR.setInterpolator(new DecelerateInterpolator());
            this.FR.startScroll(getScrollX(), 0, am, 0, 500);
            invalidate();
        }
    }

    public void qt() {
        if (getScrollX() != am(getNextPage())) {
            ar(getNextPage());
        }
    }

    public void qu() {
        if (this.ZW.isEmpty()) {
            return;
        }
        for (Map.Entry entry : new ArrayMap(this.ZW).entrySet()) {
            ((View) entry.getKey()).animate().cancel();
            ((Runnable) entry.getValue()).run();
        }
    }

    public boolean bm(int i) {
        return i / this.ZN == getNextPage();
    }

    @Override // com.android.launcher3.PagedView
    protected void lC() {
        super.lC();
        bn(getCurrentPage() - 1);
        bn(getCurrentPage() + 1);
    }

    public void bn(int i) {
        CellLayout ah = ah(i);
        if (ah != null) {
            ShortcutAndWidgetContainer shortcutsAndWidgets = ah.getShortcutsAndWidgets();
            for (int childCount = shortcutsAndWidgets.getChildCount() - 1; childCount >= 0; childCount--) {
                BubbleTextView bubbleTextView = (BubbleTextView) shortcutsAndWidgets.getChildAt(childCount);
                bubbleTextView.hf();
                Drawable drawable = bubbleTextView.getCompoundDrawables()[1];
                if (drawable != null) {
                    drawable.setCallback(bubbleTextView);
                }
            }
        }
    }

    public int getAllocatedContentSize() {
        return this.ZZ;
    }

    public void M(int i, int i2) {
        int i3;
        int i4;
        final int i5 = i;
        qu();
        int nextPage = getNextPage();
        int i6 = i2 / this.ZN;
        int i7 = i2 % this.ZN;
        if (i6 != nextPage) {
            Log.e(TAG, "Cannot animate when the target cell is invisible");
        }
        int i8 = i5 % this.ZN;
        int i9 = i5 / this.ZN;
        if (i2 == i5) {
            return;
        }
        int i10 = -1;
        int i11 = 0;
        if (i2 > i5) {
            if (i9 < nextPage) {
                i10 = nextPage * this.ZN;
                i8 = 0;
            } else {
                i5 = -1;
            }
            i4 = 1;
        } else {
            if (i9 > nextPage) {
                i3 = ((nextPage + 1) * this.ZN) - 1;
                i8 = this.ZN - 1;
            } else {
                i5 = -1;
                i3 = -1;
            }
            i10 = i3;
            i4 = -1;
        }
        while (i5 != i10) {
            int i12 = i5 + i4;
            int i13 = i12 / this.ZN;
            int i14 = i12 % this.ZN;
            int i15 = i14 % this.ZP;
            int i16 = i14 / this.ZP;
            CellLayout ah = ah(i13);
            final View i17 = ah.i(i15, i16);
            if (i17 != null) {
                if (nextPage != i13) {
                    ah.removeView(i17);
                    a(i17, (bb) i17.getTag(), i5);
                } else {
                    final float translationX = i17.getTranslationX();
                    Runnable runnable = new Runnable() { // from class: com.android.launcher3.folder.FolderPagedView.1
                        @Override // java.lang.Runnable
                        public void run() {
                            FolderPagedView.this.ZW.remove(i17);
                            i17.setTranslationX(translationX);
                            ((CellLayout) i17.getParent().getParent()).removeView(i17);
                            FolderPagedView.this.a(i17, (bb) i17.getTag(), i5);
                        }
                    };
                    i17.animate().translationXBy((i4 > 0) ^ this.mIsRtl ? -i17.getWidth() : i17.getWidth()).setDuration(230L).setStartDelay(0L).withEndAction(runnable);
                    this.ZW.put(i17, runnable);
                }
            }
            i5 = i12;
        }
        if ((i7 - i8) * i4 <= 0) {
            return;
        }
        CellLayout ah2 = ah(nextPage);
        float f = 30.0f;
        while (i8 != i7) {
            int i18 = i8 + i4;
            View i19 = ah2.i(i18 % this.ZP, i18 / this.ZP);
            if (i19 != null) {
                ((aa) i19.getTag()).zh -= i4;
            }
            if (ah2.a(i19, i8 % this.ZP, i8 / this.ZP, tj, i11, true, true)) {
                int i20 = (int) (i11 + f);
                f *= ZT;
                i11 = i20;
            }
            i8 = i18;
        }
    }

    public int qv() {
        return this.ZN;
    }
}
