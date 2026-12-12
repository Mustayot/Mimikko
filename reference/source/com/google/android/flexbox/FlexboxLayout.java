package com.google.android.flexbox;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.annotation.NonNull;
import android.support.v4.view.ViewCompat;
import android.util.AttributeSet;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.flexbox.b;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class FlexboxLayout extends ViewGroup {
    public static final int aTB = 0;
    public static final int aTC = 1;
    public static final int aTD = 2;
    public static final int aTE = 3;
    public static final int aTF = 4;
    public static final int aTG = 5;
    public static final int aTg = 0;
    public static final int aTh = 1;
    public static final int aTi = 2;
    public static final int aTj = 3;
    public static final int aTl = 0;
    public static final int aTm = 1;
    public static final int aTn = 2;
    public static final int aTp = 0;
    public static final int aTq = 1;
    public static final int aTr = 2;
    public static final int aTs = 3;
    public static final int aTt = 4;
    public static final int aTv = 0;
    public static final int aTw = 1;
    public static final int aTx = 2;
    public static final int aTy = 3;
    public static final int aTz = 4;
    private int aTA;
    private int aTH;
    private int[] aTI;
    private SparseIntArray aTJ;
    private List<d> aTK;
    private boolean[] aTL;
    private int aTk;
    private int aTo;
    private int aTu;

    @Retention(RetentionPolicy.SOURCE)
    public @interface a {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface b {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface c {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface e {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface f {
    }

    public FlexboxLayout(Context context) {
        this(context, null);
    }

    public FlexboxLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public FlexboxLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.aTK = new ArrayList();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.l.FlexboxLayout, i, 0);
        this.aTk = obtainStyledAttributes.getInt(b.l.FlexboxLayout_flexDirection, 0);
        this.aTo = obtainStyledAttributes.getInt(b.l.FlexboxLayout_flexWrap, 0);
        this.aTu = obtainStyledAttributes.getInt(b.l.FlexboxLayout_justifyContent, 0);
        this.aTA = obtainStyledAttributes.getInt(b.l.FlexboxLayout_alignItems, 4);
        this.aTH = obtainStyledAttributes.getInt(b.l.FlexboxLayout_alignContent, 5);
        obtainStyledAttributes.recycle();
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (Hc()) {
            this.aTI = Hb();
        }
        if (this.aTL == null || this.aTL.length < getChildCount()) {
            this.aTL = new boolean[getChildCount()];
        }
        switch (this.aTk) {
            case 0:
            case 1:
                measureHorizontal(i, i2);
                break;
            case 2:
            case 3:
                measureVertical(i, i2);
                break;
            default:
                throw new IllegalStateException("Invalid value for the flex direction is set: " + this.aTk);
        }
        Arrays.fill(this.aTL, false);
    }

    public View eC(int i) {
        if (i < 0 || i >= this.aTI.length) {
            return null;
        }
        return getChildAt(this.aTI[i]);
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        this.aTI = a(view, i, layoutParams);
        super.addView(view, i, layoutParams);
    }

    private int[] a(View view, int i, ViewGroup.LayoutParams layoutParams) {
        int childCount = getChildCount();
        List<g> eD = eD(childCount);
        g gVar = new g();
        if (view != null && (layoutParams instanceof LayoutParams)) {
            gVar.order = ((LayoutParams) layoutParams).order;
        } else {
            gVar.order = 1;
        }
        if (i == -1 || i == childCount) {
            gVar.index = childCount;
        } else if (i < getChildCount()) {
            gVar.index = i;
            while (i < childCount) {
                eD.get(i).index++;
                i++;
            }
        } else {
            gVar.index = childCount;
        }
        eD.add(gVar);
        return c(childCount + 1, eD);
    }

    private int[] Hb() {
        int childCount = getChildCount();
        return c(childCount, eD(childCount));
    }

    private int[] c(int i, List<g> list) {
        Collections.sort(list);
        if (this.aTJ == null) {
            this.aTJ = new SparseIntArray(i);
        }
        this.aTJ.clear();
        int[] iArr = new int[i];
        int i2 = 0;
        for (g gVar : list) {
            iArr[i2] = gVar.index;
            this.aTJ.append(i2, gVar.order);
            i2++;
        }
        return iArr;
    }

    @NonNull
    private List<g> eD(int i) {
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < i; i2++) {
            LayoutParams layoutParams = (LayoutParams) getChildAt(i2).getLayoutParams();
            g gVar = new g();
            gVar.order = layoutParams.order;
            gVar.index = i2;
            arrayList.add(gVar);
        }
        return arrayList;
    }

    private boolean Hc() {
        int childCount = getChildCount();
        if (this.aTJ == null) {
            this.aTJ = new SparseIntArray(childCount);
        }
        if (this.aTJ.size() != childCount) {
            return true;
        }
        for (int i = 0; i < childCount; i++) {
            View childAt = getChildAt(i);
            if (childAt != null && ((LayoutParams) childAt.getLayoutParams()).order != this.aTJ.get(i)) {
                return true;
            }
        }
        return false;
    }

    private void measureHorizontal(int i, int i2) {
        int max;
        int i3;
        int i4;
        int i5;
        LayoutParams layoutParams;
        AnonymousClass1 anonymousClass1;
        int mode = View.MeasureSpec.getMode(i);
        int size = View.MeasureSpec.getSize(i);
        this.aTK.clear();
        int childCount = getChildCount();
        int paddingStart = ViewCompat.getPaddingStart(this);
        int paddingEnd = ViewCompat.getPaddingEnd(this);
        AnonymousClass1 anonymousClass12 = null;
        d dVar = new d();
        int i6 = paddingStart + paddingEnd;
        dVar.aTM = i6;
        int i7 = 0;
        d dVar2 = dVar;
        int i8 = 0;
        int i9 = Integer.MIN_VALUE;
        int i10 = 0;
        while (i10 < childCount) {
            View eC = eC(i10);
            if (eC == null) {
                a(i10, childCount, dVar2);
            } else if (eC.getVisibility() == 8) {
                dVar2.itemCount++;
                a(i10, childCount, dVar2);
            } else {
                LayoutParams layoutParams2 = (LayoutParams) eC.getLayoutParams();
                if (layoutParams2.aUe == 4) {
                    dVar2.aTR.add(Integer.valueOf(i10));
                }
                int i11 = layoutParams2.width;
                if (layoutParams2.aUf != -1.0f && mode == 1073741824) {
                    i11 = Math.round(size * layoutParams2.aUf);
                }
                eC.measure(getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight() + layoutParams2.leftMargin + layoutParams2.rightMargin, i11), getChildMeasureSpec(i2, getPaddingTop() + getPaddingBottom() + layoutParams2.topMargin + layoutParams2.bottomMargin, layoutParams2.height));
                ab(eC);
                int combineMeasuredStates = ViewCompat.combineMeasuredStates(i8, ViewCompat.getMeasuredState(eC));
                max = Math.max(i9, eC.getMeasuredHeight() + layoutParams2.topMargin + layoutParams2.bottomMargin);
                int i12 = this.aTo;
                int i13 = dVar2.aTM;
                int measuredWidth = eC.getMeasuredWidth() + layoutParams2.leftMargin + layoutParams2.rightMargin;
                int i14 = mode;
                int i15 = size;
                i3 = mode;
                d dVar3 = dVar2;
                i4 = size;
                i5 = i10;
                if (a(i12, i14, i15, i13, measuredWidth, layoutParams2)) {
                    this.aTK.add(dVar3);
                    anonymousClass1 = null;
                    dVar2 = new d();
                    dVar2.itemCount = 1;
                    dVar2.aTM = i6;
                    layoutParams = layoutParams2;
                    max = eC.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
                } else {
                    layoutParams = layoutParams2;
                    anonymousClass1 = null;
                    dVar3.itemCount++;
                    dVar2 = dVar3;
                }
                dVar2.aTM += eC.getMeasuredWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
                dVar2.aTO += layoutParams.aUc;
                dVar2.aTP += layoutParams.aUd;
                dVar2.aTN = Math.max(dVar2.aTN, max);
                if (this.aTo != 2) {
                    dVar2.aTQ = Math.max(dVar2.aTQ, eC.getBaseline() + layoutParams.topMargin);
                } else {
                    dVar2.aTQ = Math.max(dVar2.aTQ, (eC.getMeasuredHeight() - eC.getBaseline()) + layoutParams.bottomMargin);
                }
                a(i5, childCount, dVar2);
                i8 = combineMeasuredStates;
                i10 = i5 + 1;
                anonymousClass12 = anonymousClass1;
                i9 = max;
                mode = i3;
                size = i4;
            }
            max = i9;
            i3 = mode;
            i4 = size;
            anonymousClass1 = anonymousClass12;
            i5 = i10;
            i10 = i5 + 1;
            anonymousClass12 = anonymousClass1;
            i9 = max;
            mode = i3;
            size = i4;
        }
        l(this.aTk, i, i2);
        if (this.aTA == 3) {
            for (d dVar4 : this.aTK) {
                int i16 = Integer.MIN_VALUE;
                for (int i17 = i7; i17 < i7 + dVar4.itemCount; i17++) {
                    View eC2 = eC(i17);
                    LayoutParams layoutParams3 = (LayoutParams) eC2.getLayoutParams();
                    if (this.aTo != 2) {
                        i16 = Math.max(i16, eC2.getHeight() + Math.max(dVar4.aTQ - eC2.getBaseline(), layoutParams3.topMargin) + layoutParams3.bottomMargin);
                    } else {
                        i16 = Math.max(i16, eC2.getHeight() + layoutParams3.topMargin + Math.max((dVar4.aTQ - eC2.getMeasuredHeight()) + eC2.getBaseline(), layoutParams3.bottomMargin));
                    }
                }
                dVar4.aTN = i16;
                i7 += dVar4.itemCount;
            }
        }
        k(this.aTk, i, i2, getPaddingTop() + getPaddingBottom());
        aA(this.aTk, this.aTA);
        l(this.aTk, i, i2, i8);
    }

    private void measureVertical(int i, int i2) {
        int max;
        LayoutParams layoutParams;
        AnonymousClass1 anonymousClass1;
        int i3 = i;
        int mode = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i2);
        this.aTK.clear();
        int childCount = getChildCount();
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        AnonymousClass1 anonymousClass12 = null;
        d dVar = new d();
        int i4 = paddingTop + paddingBottom;
        dVar.aTM = i4;
        int i5 = 0;
        int i6 = Integer.MIN_VALUE;
        d dVar2 = dVar;
        int i7 = 0;
        while (i7 < childCount) {
            View eC = eC(i7);
            if (eC == null) {
                a(i7, childCount, dVar2);
            } else if (eC.getVisibility() == 8) {
                dVar2.itemCount++;
                a(i7, childCount, dVar2);
            } else {
                LayoutParams layoutParams2 = (LayoutParams) eC.getLayoutParams();
                if (layoutParams2.aUe == 4) {
                    dVar2.aTR.add(Integer.valueOf(i7));
                }
                int i8 = layoutParams2.height;
                if (layoutParams2.aUf != -1.0f && mode == 1073741824) {
                    i8 = Math.round(size * layoutParams2.aUf);
                }
                eC.measure(getChildMeasureSpec(i3, getPaddingLeft() + getPaddingRight() + layoutParams2.leftMargin + layoutParams2.rightMargin, layoutParams2.width), getChildMeasureSpec(i2, getPaddingTop() + getPaddingBottom() + layoutParams2.topMargin + layoutParams2.bottomMargin, i8));
                ab(eC);
                int combineMeasuredStates = ViewCompat.combineMeasuredStates(i5, ViewCompat.getMeasuredState(eC));
                max = Math.max(i6, eC.getMeasuredWidth() + layoutParams2.leftMargin + layoutParams2.rightMargin);
                d dVar3 = dVar2;
                if (a(this.aTo, mode, size, dVar2.aTM, eC.getMeasuredHeight() + layoutParams2.topMargin + layoutParams2.bottomMargin, layoutParams2)) {
                    this.aTK.add(dVar3);
                    anonymousClass1 = null;
                    dVar2 = new d();
                    dVar2.itemCount = 1;
                    dVar2.aTM = i4;
                    layoutParams = layoutParams2;
                    max = eC.getMeasuredWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
                } else {
                    layoutParams = layoutParams2;
                    anonymousClass1 = null;
                    dVar3.itemCount++;
                    dVar2 = dVar3;
                }
                dVar2.aTM += eC.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
                dVar2.aTO += layoutParams.aUc;
                dVar2.aTP += layoutParams.aUd;
                dVar2.aTN = Math.max(dVar2.aTN, max);
                a(i7, childCount, dVar2);
                i5 = combineMeasuredStates;
                i7++;
                i3 = i;
                int i9 = max;
                anonymousClass12 = anonymousClass1;
                i6 = i9;
            }
            AnonymousClass1 anonymousClass13 = anonymousClass12;
            max = i6;
            anonymousClass1 = anonymousClass13;
            i7++;
            i3 = i;
            int i92 = max;
            anonymousClass12 = anonymousClass1;
            i6 = i92;
        }
        l(this.aTk, i, i2);
        k(this.aTk, i, i2, getPaddingLeft() + getPaddingRight());
        aA(this.aTk, this.aTA);
        l(this.aTk, i, i2, i5);
    }

    /* JADX WARN: Removed duplicated region for block: B:12:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:13:0x002e  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x002b  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0038  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void ab(View view) {
        boolean z;
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        boolean z2 = true;
        if (view.getMeasuredWidth() < layoutParams.minWidth) {
            measuredWidth = layoutParams.minWidth;
        } else if (view.getMeasuredWidth() > layoutParams.maxWidth) {
            measuredWidth = layoutParams.maxWidth;
        } else {
            z = false;
            if (measuredHeight >= layoutParams.minHeight) {
                measuredHeight = layoutParams.minHeight;
            } else if (measuredHeight > layoutParams.maxHeight) {
                measuredHeight = layoutParams.maxHeight;
            } else {
                z2 = z;
            }
            if (z2) {
                return;
            }
            view.measure(View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824), View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824));
            return;
        }
        z = true;
        if (measuredHeight >= layoutParams.minHeight) {
        }
        if (z2) {
        }
    }

    private void a(int i, int i2, d dVar) {
        if (i != i2 - 1 || dVar.itemCount == 0) {
            return;
        }
        this.aTK.add(dVar);
    }

    private void l(int i, int i2, int i3) {
        int i4;
        int paddingLeft;
        int b2;
        switch (i) {
            case 0:
            case 1:
                int mode = View.MeasureSpec.getMode(i2);
                int size = View.MeasureSpec.getSize(i2);
                if (mode != 1073741824) {
                    size = getLargestMainSize();
                }
                i4 = size;
                paddingLeft = getPaddingLeft() + getPaddingRight();
                break;
            case 2:
            case 3:
                int mode2 = View.MeasureSpec.getMode(i3);
                i4 = View.MeasureSpec.getSize(i3);
                if (mode2 != 1073741824) {
                    i4 = getLargestMainSize();
                }
                paddingLeft = getPaddingTop() + getPaddingBottom();
                break;
            default:
                throw new IllegalArgumentException("Invalid flex direction: " + i);
        }
        int i5 = 0;
        for (d dVar : this.aTK) {
            if (dVar.aTM < i4) {
                b2 = a(dVar, i, i4, paddingLeft, i5);
            } else {
                b2 = b(dVar, i, i4, paddingLeft, i5);
            }
            i5 = b2;
        }
    }

    private int a(d dVar, int i, int i2, int i3, int i4) {
        float f2;
        int i5;
        float f3;
        int i6 = i;
        if (dVar.aTO <= 0.0f || i2 < dVar.aTM) {
            return i4 + dVar.itemCount;
        }
        int i7 = dVar.aTM;
        float f4 = (i2 - dVar.aTM) / dVar.aTO;
        dVar.aTM = i3;
        int i8 = 0;
        int i9 = i4;
        boolean z = false;
        float f5 = 0.0f;
        while (i8 < dVar.itemCount) {
            View eC = eC(i9);
            if (eC != null) {
                if (eC.getVisibility() == 8) {
                    i9++;
                } else {
                    LayoutParams layoutParams = (LayoutParams) eC.getLayoutParams();
                    if (i6 == 0 || i6 == 1) {
                        if (!this.aTL[i9]) {
                            float measuredWidth = eC.getMeasuredWidth() + (layoutParams.aUc * f4);
                            if (i8 == dVar.itemCount - 1) {
                                measuredWidth += f5;
                                f5 = 0.0f;
                            }
                            int round = Math.round(measuredWidth);
                            if (round > layoutParams.maxWidth) {
                                round = layoutParams.maxWidth;
                                this.aTL[i9] = true;
                                dVar.aTO -= layoutParams.aUc;
                                i5 = 1073741824;
                                z = true;
                            } else {
                                f5 += measuredWidth - round;
                                double d2 = f5;
                                if (d2 > 1.0d) {
                                    round++;
                                    Double.isNaN(d2);
                                    f2 = (float) (d2 - 1.0d);
                                } else {
                                    if (d2 < -1.0d) {
                                        round--;
                                        Double.isNaN(d2);
                                        f2 = (float) (d2 + 1.0d);
                                    }
                                    i5 = 1073741824;
                                }
                                f5 = f2;
                                i5 = 1073741824;
                            }
                            eC.measure(View.MeasureSpec.makeMeasureSpec(round, i5), View.MeasureSpec.makeMeasureSpec(eC.getMeasuredHeight(), i5));
                        }
                        dVar.aTM += eC.getMeasuredWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
                    } else {
                        if (!this.aTL[i9]) {
                            float measuredHeight = eC.getMeasuredHeight() + (layoutParams.aUc * f4);
                            if (i8 == dVar.itemCount - 1) {
                                measuredHeight += f5;
                                f5 = 0.0f;
                            }
                            int round2 = Math.round(measuredHeight);
                            if (round2 > layoutParams.maxHeight) {
                                round2 = layoutParams.maxHeight;
                                this.aTL[i9] = true;
                                dVar.aTO -= layoutParams.aUc;
                                z = true;
                            } else {
                                f5 += measuredHeight - round2;
                                double d3 = f5;
                                if (d3 > 1.0d) {
                                    round2++;
                                    Double.isNaN(d3);
                                    f3 = (float) (d3 - 1.0d);
                                } else if (d3 < -1.0d) {
                                    round2--;
                                    Double.isNaN(d3);
                                    f3 = (float) (d3 + 1.0d);
                                }
                                f5 = f3;
                            }
                            eC.measure(View.MeasureSpec.makeMeasureSpec(eC.getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(round2, 1073741824));
                        }
                        dVar.aTM += eC.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
                    }
                    i9++;
                }
            }
            i8++;
            i6 = i;
        }
        if (z && i7 != dVar.aTM) {
            a(dVar, i, i2, i3, i4);
        }
        return i9;
    }

    private int b(d dVar, int i, int i2, int i3, int i4) {
        int i5;
        int i6 = i;
        int i7 = dVar.aTM;
        if (dVar.aTP <= 0.0f || i2 > dVar.aTM) {
            return i4 + dVar.itemCount;
        }
        float f2 = (dVar.aTM - i2) / dVar.aTP;
        dVar.aTM = i3;
        int i8 = 0;
        int i9 = i4;
        boolean z = false;
        float f3 = 0.0f;
        while (i8 < dVar.itemCount) {
            View eC = eC(i9);
            if (eC != null) {
                if (eC.getVisibility() == 8) {
                    i9++;
                } else {
                    LayoutParams layoutParams = (LayoutParams) eC.getLayoutParams();
                    if (i6 == 0 || i6 == 1) {
                        if (!this.aTL[i9]) {
                            float measuredWidth = eC.getMeasuredWidth() - (layoutParams.aUd * f2);
                            if (i8 == dVar.itemCount - 1) {
                                measuredWidth += f3;
                                f3 = 0.0f;
                            }
                            int round = Math.round(measuredWidth);
                            if (round < layoutParams.minWidth) {
                                round = layoutParams.minWidth;
                                this.aTL[i9] = true;
                                dVar.aTP -= layoutParams.aUd;
                                i5 = 1073741824;
                                z = true;
                            } else {
                                f3 += measuredWidth - round;
                                double d2 = f3;
                                if (d2 > 1.0d) {
                                    round++;
                                    f3 -= 1.0f;
                                } else if (d2 < -1.0d) {
                                    round--;
                                    f3 += 1.0f;
                                }
                                i5 = 1073741824;
                            }
                            eC.measure(View.MeasureSpec.makeMeasureSpec(round, i5), View.MeasureSpec.makeMeasureSpec(eC.getMeasuredHeight(), i5));
                        }
                        dVar.aTM += eC.getMeasuredWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
                    } else {
                        if (!this.aTL[i9]) {
                            float measuredHeight = eC.getMeasuredHeight() - (layoutParams.aUd * f2);
                            if (i8 == dVar.itemCount - 1) {
                                measuredHeight += f3;
                                f3 = 0.0f;
                            }
                            int round2 = Math.round(measuredHeight);
                            if (round2 < layoutParams.minHeight) {
                                round2 = layoutParams.minHeight;
                                this.aTL[i9] = true;
                                dVar.aTP -= layoutParams.aUd;
                                z = true;
                            } else {
                                f3 += measuredHeight - round2;
                                double d3 = f3;
                                if (d3 > 1.0d) {
                                    round2++;
                                    f3 -= 1.0f;
                                } else if (d3 < -1.0d) {
                                    round2--;
                                    f3 += 1.0f;
                                }
                            }
                            eC.measure(View.MeasureSpec.makeMeasureSpec(eC.getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(round2, 1073741824));
                        }
                        dVar.aTM += eC.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
                    }
                    i9++;
                }
            }
            i8++;
            i6 = i;
        }
        if (z && i7 != dVar.aTM) {
            b(dVar, i, i2, i3, i4);
        }
        return i9;
    }

    private void k(int i, int i2, int i3, int i4) {
        int mode;
        int size;
        switch (i) {
            case 0:
            case 1:
                mode = View.MeasureSpec.getMode(i3);
                size = View.MeasureSpec.getSize(i3);
                break;
            case 2:
            case 3:
                mode = View.MeasureSpec.getMode(i2);
                size = View.MeasureSpec.getSize(i2);
                break;
            default:
                throw new IllegalArgumentException("Invalid flex direction: " + i);
        }
        if (mode == 1073741824) {
            int sumOfCrossSize = getSumOfCrossSize() + i4;
            int i5 = 0;
            if (this.aTK.size() == 1) {
                this.aTK.get(0).aTN = size - i4;
                return;
            }
            if (this.aTK.size() < 2 || sumOfCrossSize >= size) {
                return;
            }
            switch (this.aTH) {
                case 1:
                    int i6 = size - sumOfCrossSize;
                    d dVar = new d();
                    dVar.aTN = i6;
                    this.aTK.add(0, dVar);
                    return;
                case 2:
                    int i7 = (size - sumOfCrossSize) / 2;
                    ArrayList arrayList = new ArrayList();
                    d dVar2 = new d();
                    dVar2.aTN = i7;
                    while (i5 < this.aTK.size()) {
                        if (i5 == 0) {
                            arrayList.add(dVar2);
                        }
                        arrayList.add(this.aTK.get(i5));
                        if (i5 == this.aTK.size() - 1) {
                            arrayList.add(dVar2);
                        }
                        i5++;
                    }
                    this.aTK = arrayList;
                    return;
                case 3:
                    float size2 = (size - sumOfCrossSize) / (this.aTK.size() - 1);
                    ArrayList arrayList2 = new ArrayList();
                    float f2 = 0.0f;
                    while (i5 < this.aTK.size()) {
                        arrayList2.add(this.aTK.get(i5));
                        if (i5 != this.aTK.size() - 1) {
                            d dVar3 = new d();
                            if (i5 == this.aTK.size() - 2) {
                                dVar3.aTN = Math.round(f2 + size2);
                                f2 = 0.0f;
                            } else {
                                dVar3.aTN = Math.round(size2);
                            }
                            f2 += size2 - dVar3.aTN;
                            if (f2 > 1.0f) {
                                dVar3.aTN++;
                                f2 -= 1.0f;
                            } else if (f2 < -1.0f) {
                                dVar3.aTN--;
                                f2 += 1.0f;
                            }
                            arrayList2.add(dVar3);
                        }
                        i5++;
                    }
                    this.aTK = arrayList2;
                    return;
                case 4:
                    int size3 = (size - sumOfCrossSize) / (this.aTK.size() * 2);
                    ArrayList arrayList3 = new ArrayList();
                    d dVar4 = new d();
                    dVar4.aTN = size3;
                    for (d dVar5 : this.aTK) {
                        arrayList3.add(dVar4);
                        arrayList3.add(dVar5);
                        arrayList3.add(dVar4);
                    }
                    this.aTK = arrayList3;
                    return;
                case 5:
                    float size4 = (size - sumOfCrossSize) / this.aTK.size();
                    float f3 = 0.0f;
                    while (i5 < this.aTK.size()) {
                        d dVar6 = this.aTK.get(i5);
                        float f4 = dVar6.aTN + size4;
                        if (i5 == this.aTK.size() - 1) {
                            f4 += f3;
                            f3 = 0.0f;
                        }
                        int round = Math.round(f4);
                        f3 += f4 - round;
                        if (f3 > 1.0f) {
                            round++;
                            f3 -= 1.0f;
                        } else if (f3 < -1.0f) {
                            round--;
                            f3 += 1.0f;
                        }
                        dVar6.aTN = round;
                        i5++;
                    }
                    return;
                default:
                    return;
            }
        }
    }

    private void aA(int i, int i2) {
        if (i2 == 4) {
            int i3 = 0;
            for (d dVar : this.aTK) {
                int i4 = i3;
                int i5 = 0;
                while (i5 < dVar.itemCount) {
                    View eC = eC(i4);
                    LayoutParams layoutParams = (LayoutParams) eC.getLayoutParams();
                    if (layoutParams.aUe == -1 || layoutParams.aUe == 4) {
                        switch (i) {
                            case 0:
                            case 1:
                                i(eC, dVar.aTN);
                                break;
                            case 2:
                            case 3:
                                j(eC, dVar.aTN);
                                break;
                            default:
                                throw new IllegalArgumentException("Invalid flex direction: " + i);
                        }
                    }
                    i5++;
                    i4++;
                }
                i3 = i4;
            }
            return;
        }
        for (d dVar2 : this.aTK) {
            Iterator<Integer> it = dVar2.aTR.iterator();
            while (it.hasNext()) {
                View eC2 = eC(it.next().intValue());
                switch (i) {
                    case 0:
                    case 1:
                        i(eC2, dVar2.aTN);
                        break;
                    case 2:
                    case 3:
                        j(eC2, dVar2.aTN);
                        break;
                    default:
                        throw new IllegalArgumentException("Invalid flex direction: " + i);
                }
            }
        }
    }

    private void i(View view, int i) {
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        view.measure(View.MeasureSpec.makeMeasureSpec(view.getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(Math.max((i - layoutParams.topMargin) - layoutParams.bottomMargin, 0), 1073741824));
    }

    private void j(View view, int i) {
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        view.measure(View.MeasureSpec.makeMeasureSpec(Math.max((i - layoutParams.leftMargin) - layoutParams.rightMargin, 0), 1073741824), View.MeasureSpec.makeMeasureSpec(view.getMeasuredHeight(), 1073741824));
    }

    private void l(int i, int i2, int i3, int i4) {
        int sumOfCrossSize;
        int largestMainSize;
        int resolveSizeAndState;
        int resolveSizeAndState2;
        int mode = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i2);
        int mode2 = View.MeasureSpec.getMode(i3);
        int size2 = View.MeasureSpec.getSize(i3);
        switch (i) {
            case 0:
            case 1:
                sumOfCrossSize = getSumOfCrossSize() + getPaddingTop() + getPaddingBottom();
                largestMainSize = getLargestMainSize();
                break;
            case 2:
            case 3:
                sumOfCrossSize = getLargestMainSize();
                largestMainSize = getSumOfCrossSize() + getPaddingLeft() + getPaddingRight();
                break;
            default:
                throw new IllegalArgumentException("Invalid flex direction: " + i);
        }
        if (mode == Integer.MIN_VALUE) {
            if (size < largestMainSize) {
                i4 = ViewCompat.combineMeasuredStates(i4, 16777216);
            } else {
                size = largestMainSize;
            }
            resolveSizeAndState = ViewCompat.resolveSizeAndState(size, i2, i4);
        } else if (mode == 0) {
            resolveSizeAndState = ViewCompat.resolveSizeAndState(largestMainSize, i2, i4);
        } else if (mode == 1073741824) {
            if (size < largestMainSize) {
                i4 = ViewCompat.combineMeasuredStates(i4, 16777216);
            }
            resolveSizeAndState = ViewCompat.resolveSizeAndState(size, i2, i4);
        } else {
            throw new IllegalStateException("Unknown width mode is set: " + mode);
        }
        if (mode2 == Integer.MIN_VALUE) {
            if (size2 < sumOfCrossSize) {
                i4 = ViewCompat.combineMeasuredStates(i4, 256);
                sumOfCrossSize = size2;
            }
            resolveSizeAndState2 = ViewCompat.resolveSizeAndState(sumOfCrossSize, i3, i4);
        } else if (mode2 == 0) {
            resolveSizeAndState2 = ViewCompat.resolveSizeAndState(sumOfCrossSize, i3, i4);
        } else if (mode2 == 1073741824) {
            if (size2 < sumOfCrossSize) {
                i4 = ViewCompat.combineMeasuredStates(i4, 256);
            }
            resolveSizeAndState2 = ViewCompat.resolveSizeAndState(size2, i3, i4);
        } else {
            throw new IllegalStateException("Unknown height mode is set: " + mode2);
        }
        setMeasuredDimension(resolveSizeAndState, resolveSizeAndState2);
    }

    private boolean a(int i, int i2, int i3, int i4, int i5, LayoutParams layoutParams) {
        if (i == 0) {
            return false;
        }
        if (layoutParams.aUg) {
            return true;
        }
        return (i2 == 1073741824 || i2 == Integer.MIN_VALUE) && i3 < i4 + i5;
    }

    private int getLargestMainSize() {
        Iterator<d> it = this.aTK.iterator();
        int i = Integer.MIN_VALUE;
        while (it.hasNext()) {
            i = Math.max(i, it.next().aTM);
        }
        return i;
    }

    private int getSumOfCrossSize() {
        Iterator<d> it = this.aTK.iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().aTN;
        }
        return i;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        boolean z2;
        int layoutDirection = ViewCompat.getLayoutDirection(this);
        switch (this.aTk) {
            case 0:
                b(layoutDirection == 1, i, i2, i3, i4);
                return;
            case 1:
                b(layoutDirection != 1, i, i2, i3, i4);
                return;
            case 2:
                z2 = layoutDirection == 1;
                a(this.aTo == 2 ? !z2 : z2, false, i, i2, i3, i4);
                return;
            case 3:
                z2 = layoutDirection == 1;
                a(this.aTo == 2 ? !z2 : z2, true, i, i2, i3, i4);
                return;
            default:
                throw new IllegalStateException("Invalid flex direction is set: " + this.aTk);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x00ad  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void b(boolean z, int i, int i2, int i3, int i4) {
        float f2;
        float f3;
        float f4;
        int i5;
        LayoutParams layoutParams;
        int i6;
        int i7;
        d dVar;
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int i8 = i3 - i;
        int paddingBottom = (i4 - i2) - getPaddingBottom();
        int paddingTop = getPaddingTop();
        Iterator<d> it = this.aTK.iterator();
        int i9 = paddingBottom;
        int i10 = paddingTop;
        int i11 = 0;
        while (it.hasNext()) {
            d next = it.next();
            switch (this.aTu) {
                case 0:
                    f2 = paddingLeft;
                    f3 = i8 - paddingRight;
                    f4 = 0.0f;
                    float max = Math.max(f4, 0.0f);
                    int i12 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                        View eC = eC(i12);
                        if (eC != null) {
                            if (eC.getVisibility() == 8) {
                                i12++;
                            } else {
                                LayoutParams layoutParams2 = (LayoutParams) eC.getLayoutParams();
                                float f5 = f2 + layoutParams2.leftMargin;
                                float f6 = f3 - layoutParams2.rightMargin;
                                if (this.aTo != 2) {
                                    layoutParams = layoutParams2;
                                    i6 = i12;
                                    i7 = i5;
                                    dVar = next;
                                    if (z) {
                                        a(eC, dVar, this.aTo, this.aTA, Math.round(f6) - eC.getMeasuredWidth(), i10, Math.round(f6), i10 + eC.getMeasuredHeight());
                                    } else {
                                        a(eC, dVar, this.aTo, this.aTA, Math.round(f5), i10, Math.round(f5) + eC.getMeasuredWidth(), i10 + eC.getMeasuredHeight());
                                    }
                                } else if (z) {
                                    layoutParams = layoutParams2;
                                    i6 = i12;
                                    i7 = i5;
                                    dVar = next;
                                    a(eC, next, this.aTo, this.aTA, Math.round(f6) - eC.getMeasuredWidth(), i9 - eC.getMeasuredHeight(), Math.round(f6), i9);
                                } else {
                                    layoutParams = layoutParams2;
                                    i6 = i12;
                                    i7 = i5;
                                    dVar = next;
                                    a(eC, dVar, this.aTo, this.aTA, Math.round(f5), i9 - eC.getMeasuredHeight(), Math.round(f5) + eC.getMeasuredWidth(), i9);
                                }
                                i12 = i6 + 1;
                                f2 = f5 + eC.getMeasuredWidth() + max + layoutParams.rightMargin;
                                f3 = f6 - ((eC.getMeasuredWidth() + max) + layoutParams.leftMargin);
                                i5 = i7 + 1;
                                next = dVar;
                            }
                        }
                        i7 = i5;
                        dVar = next;
                        i5 = i7 + 1;
                        next = dVar;
                    }
                    d dVar2 = next;
                    i10 += dVar2.aTN;
                    i9 -= dVar2.aTN;
                    i11 = i12;
                case 1:
                    f2 = (i8 - next.aTM) + paddingRight;
                    f3 = next.aTM - paddingLeft;
                    f4 = 0.0f;
                    float max2 = Math.max(f4, 0.0f);
                    int i122 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar22 = next;
                    i10 += dVar22.aTN;
                    i9 -= dVar22.aTN;
                    i11 = i122;
                case 2:
                    f2 = ((i8 - next.aTM) / 2.0f) + paddingLeft;
                    f3 = (i8 - paddingRight) - ((i8 - next.aTM) / 2.0f);
                    f4 = 0.0f;
                    float max22 = Math.max(f4, 0.0f);
                    int i1222 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar222 = next;
                    i10 += dVar222.aTN;
                    i9 -= dVar222.aTN;
                    i11 = i1222;
                case 3:
                    f2 = paddingLeft;
                    f4 = (i8 - next.aTM) / (next.itemCount != 1 ? next.itemCount - 1 : 1.0f);
                    f3 = i8 - paddingRight;
                    float max222 = Math.max(f4, 0.0f);
                    int i12222 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar2222 = next;
                    i10 += dVar2222.aTN;
                    i9 -= dVar2222.aTN;
                    i11 = i12222;
                case 4:
                    f4 = next.itemCount != 0 ? (i8 - next.aTM) / next.itemCount : 0.0f;
                    float f7 = f4 / 2.0f;
                    f2 = paddingLeft + f7;
                    f3 = (i8 - paddingRight) - f7;
                    float max2222 = Math.max(f4, 0.0f);
                    int i122222 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar22222 = next;
                    i10 += dVar22222.aTN;
                    i9 -= dVar22222.aTN;
                    i11 = i122222;
                default:
                    throw new IllegalStateException("Invalid justifyContent is set: " + this.aTu);
            }
        }
    }

    private void a(View view, d dVar, int i, int i2, int i3, int i4, int i5, int i6) {
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        if (layoutParams.aUe != -1) {
            i2 = layoutParams.aUe;
        }
        int i7 = dVar.aTN;
        switch (i2) {
            case 0:
            case 4:
                if (i != 2) {
                    view.layout(i3, i4 + layoutParams.topMargin, i5, i6 + layoutParams.topMargin);
                    break;
                } else {
                    view.layout(i3, i4 - layoutParams.bottomMargin, i5, i6 - layoutParams.bottomMargin);
                    break;
                }
            case 1:
                if (i != 2) {
                    int i8 = i4 + i7;
                    view.layout(i3, (i8 - view.getMeasuredHeight()) - layoutParams.bottomMargin, i5, i8 - layoutParams.bottomMargin);
                    break;
                } else {
                    view.layout(i3, (i4 - i7) + view.getMeasuredHeight() + layoutParams.topMargin, i5, (i6 - i7) + view.getMeasuredHeight() + layoutParams.topMargin);
                    break;
                }
            case 2:
                int measuredHeight = (i7 - view.getMeasuredHeight()) / 2;
                if (i != 2) {
                    int i9 = i4 + measuredHeight;
                    view.layout(i3, (layoutParams.topMargin + i9) - layoutParams.bottomMargin, i5, ((i9 + view.getMeasuredHeight()) + layoutParams.topMargin) - layoutParams.bottomMargin);
                    break;
                } else {
                    int i10 = i4 - measuredHeight;
                    view.layout(i3, (layoutParams.topMargin + i10) - layoutParams.bottomMargin, i5, ((i10 + view.getMeasuredHeight()) + layoutParams.topMargin) - layoutParams.bottomMargin);
                    break;
                }
            case 3:
                if (i != 2) {
                    int max = Math.max(dVar.aTQ - view.getBaseline(), layoutParams.topMargin);
                    view.layout(i3, i4 + max, i5, i6 + max);
                    break;
                } else {
                    int max2 = Math.max((dVar.aTQ - view.getMeasuredHeight()) + view.getBaseline(), layoutParams.bottomMargin);
                    view.layout(i3, i4 - max2, i5, i6 - max2);
                    break;
                }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x00ad  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(boolean z, boolean z2, int i, int i2, int i3, int i4) {
        float f2;
        float f3;
        float f4;
        int i5;
        LayoutParams layoutParams;
        int i6;
        int i7;
        d dVar;
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int paddingRight = getPaddingRight();
        int paddingLeft = getPaddingLeft();
        int i8 = i4 - i2;
        Iterator<d> it = this.aTK.iterator();
        int i9 = paddingLeft;
        int i10 = (i3 - i) - paddingRight;
        int i11 = 0;
        while (it.hasNext()) {
            d next = it.next();
            switch (this.aTu) {
                case 0:
                    f2 = paddingTop;
                    f3 = i8 - paddingBottom;
                    f4 = 0.0f;
                    float max = Math.max(f4, 0.0f);
                    int i12 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                        View eC = eC(i12);
                        if (eC != null) {
                            if (eC.getVisibility() == 8) {
                                i12++;
                            } else {
                                LayoutParams layoutParams2 = (LayoutParams) eC.getLayoutParams();
                                float f5 = f2 + layoutParams2.topMargin;
                                float f6 = f3 - layoutParams2.bottomMargin;
                                if (!z) {
                                    layoutParams = layoutParams2;
                                    i6 = i12;
                                    i7 = i5;
                                    dVar = next;
                                    if (z2) {
                                        a(eC, dVar, false, this.aTA, i9, Math.round(f6) - eC.getMeasuredHeight(), i9 + eC.getMeasuredWidth(), Math.round(f6));
                                    } else {
                                        a(eC, dVar, false, this.aTA, i9, Math.round(f5), i9 + eC.getMeasuredWidth(), Math.round(f5) + eC.getMeasuredHeight());
                                    }
                                } else if (z2) {
                                    layoutParams = layoutParams2;
                                    i6 = i12;
                                    i7 = i5;
                                    dVar = next;
                                    a(eC, next, true, this.aTA, i10 - eC.getMeasuredWidth(), Math.round(f6) - eC.getMeasuredHeight(), i10, Math.round(f6));
                                } else {
                                    layoutParams = layoutParams2;
                                    i6 = i12;
                                    i7 = i5;
                                    dVar = next;
                                    a(eC, dVar, true, this.aTA, i10 - eC.getMeasuredWidth(), Math.round(f5), i10, Math.round(f5) + eC.getMeasuredHeight());
                                }
                                i12 = i6 + 1;
                                f2 = f5 + eC.getMeasuredHeight() + max + layoutParams.bottomMargin;
                                f3 = f6 - ((eC.getMeasuredHeight() + max) + layoutParams.topMargin);
                                i5 = i7 + 1;
                                next = dVar;
                            }
                        }
                        i7 = i5;
                        dVar = next;
                        i5 = i7 + 1;
                        next = dVar;
                    }
                    d dVar2 = next;
                    i9 += dVar2.aTN;
                    i10 -= dVar2.aTN;
                    i11 = i12;
                case 1:
                    f2 = (i8 - next.aTM) + paddingBottom;
                    f3 = next.aTM - paddingTop;
                    f4 = 0.0f;
                    float max2 = Math.max(f4, 0.0f);
                    int i122 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar22 = next;
                    i9 += dVar22.aTN;
                    i10 -= dVar22.aTN;
                    i11 = i122;
                case 2:
                    f2 = ((i8 - next.aTM) / 2.0f) + paddingTop;
                    f3 = (i8 - paddingBottom) - ((i8 - next.aTM) / 2.0f);
                    f4 = 0.0f;
                    float max22 = Math.max(f4, 0.0f);
                    int i1222 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar222 = next;
                    i9 += dVar222.aTN;
                    i10 -= dVar222.aTN;
                    i11 = i1222;
                case 3:
                    f2 = paddingTop;
                    f4 = (i8 - next.aTM) / (next.itemCount != 1 ? next.itemCount - 1 : 1.0f);
                    f3 = i8 - paddingBottom;
                    float max222 = Math.max(f4, 0.0f);
                    int i12222 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar2222 = next;
                    i9 += dVar2222.aTN;
                    i10 -= dVar2222.aTN;
                    i11 = i12222;
                case 4:
                    f4 = next.itemCount != 0 ? (i8 - next.aTM) / next.itemCount : 0.0f;
                    float f7 = f4 / 2.0f;
                    f2 = paddingTop + f7;
                    f3 = (i8 - paddingBottom) - f7;
                    float max2222 = Math.max(f4, 0.0f);
                    int i122222 = i11;
                    i5 = 0;
                    while (i5 < next.itemCount) {
                    }
                    d dVar22222 = next;
                    i9 += dVar22222.aTN;
                    i10 -= dVar22222.aTN;
                    i11 = i122222;
                default:
                    throw new IllegalStateException("Invalid justifyContent is set: " + this.aTu);
            }
        }
    }

    private void a(View view, d dVar, boolean z, int i, int i2, int i3, int i4, int i5) {
        LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
        if (layoutParams.aUe != -1) {
            i = layoutParams.aUe;
        }
        int i6 = dVar.aTN;
        switch (i) {
            case 0:
            case 3:
            case 4:
                if (!z) {
                    view.layout(i2 + layoutParams.leftMargin, i3, i4 + layoutParams.leftMargin, i5);
                    break;
                } else {
                    view.layout(i2 - layoutParams.rightMargin, i3, i4 - layoutParams.rightMargin, i5);
                    break;
                }
            case 1:
                if (!z) {
                    view.layout(((i2 + i6) - view.getMeasuredWidth()) - layoutParams.rightMargin, i3, ((i4 + i6) - view.getMeasuredWidth()) - layoutParams.rightMargin, i5);
                    break;
                } else {
                    view.layout((i2 - i6) + view.getMeasuredWidth() + layoutParams.leftMargin, i3, (i4 - i6) + view.getMeasuredWidth() + layoutParams.leftMargin, i5);
                    break;
                }
            case 2:
                int measuredWidth = (i6 - view.getMeasuredWidth()) / 2;
                if (!z) {
                    view.layout(((i2 + measuredWidth) + layoutParams.leftMargin) - layoutParams.rightMargin, i3, ((i4 + measuredWidth) + layoutParams.leftMargin) - layoutParams.rightMargin, i5);
                    break;
                } else {
                    view.layout(((i2 - measuredWidth) + layoutParams.leftMargin) - layoutParams.rightMargin, i3, ((i4 - measuredWidth) + layoutParams.leftMargin) - layoutParams.rightMargin, i5);
                    break;
                }
        }
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof LayoutParams;
    }

    @Override // android.view.ViewGroup
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new LayoutParams(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new LayoutParams(layoutParams);
    }

    public int getFlexDirection() {
        return this.aTk;
    }

    public void setFlexDirection(int i) {
        if (this.aTk != i) {
            this.aTk = i;
            requestLayout();
        }
    }

    public int getFlexWrap() {
        return this.aTo;
    }

    public void setFlexWrap(int i) {
        if (this.aTo != i) {
            this.aTo = i;
            requestLayout();
        }
    }

    public int getJustifyContent() {
        return this.aTu;
    }

    public void setJustifyContent(int i) {
        if (this.aTu != i) {
            this.aTu = i;
            requestLayout();
        }
    }

    public int getAlignItems() {
        return this.aTA;
    }

    public void setAlignItems(int i) {
        if (this.aTA != i) {
            this.aTA = i;
            requestLayout();
        }
    }

    public int getAlignContent() {
        return this.aTH;
    }

    public void setAlignContent(int i) {
        if (this.aTH != i) {
            this.aTH = i;
            requestLayout();
        }
    }

    public static class LayoutParams extends ViewGroup.MarginLayoutParams {
        private static final int MAX_SIZE = 16777215;
        private static final int aTS = 1;
        private static final float aTT = 0.0f;
        private static final float aTU = 1.0f;
        public static final float aTV = -1.0f;
        public static final int aTW = -1;
        public static final int aTX = 0;
        public static final int aTY = 1;
        public static final int aTZ = 2;
        public static final int aUa = 3;
        public static final int aUb = 4;
        public float aUc;
        public float aUd;
        public int aUe;
        public float aUf;
        public boolean aUg;
        public int maxHeight;
        public int maxWidth;
        public int minHeight;
        public int minWidth;
        public int order;

        public LayoutParams(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.order = 1;
            this.aUc = 0.0f;
            this.aUd = 1.0f;
            this.aUe = -1;
            this.aUf = -1.0f;
            this.maxWidth = 16777215;
            this.maxHeight = 16777215;
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.l.FlexboxLayout_Layout);
            this.order = obtainStyledAttributes.getInt(b.l.FlexboxLayout_Layout_layout_order, 1);
            this.aUc = obtainStyledAttributes.getFloat(b.l.FlexboxLayout_Layout_layout_flexGrow, 0.0f);
            this.aUd = obtainStyledAttributes.getFloat(b.l.FlexboxLayout_Layout_layout_flexShrink, 1.0f);
            this.aUe = obtainStyledAttributes.getInt(b.l.FlexboxLayout_Layout_layout_alignSelf, -1);
            this.aUf = obtainStyledAttributes.getFraction(b.l.FlexboxLayout_Layout_layout_flexBasisPercent, 1, 1, -1.0f);
            this.minWidth = obtainStyledAttributes.getDimensionPixelSize(b.l.FlexboxLayout_Layout_layout_minWidth, 0);
            this.minHeight = obtainStyledAttributes.getDimensionPixelSize(b.l.FlexboxLayout_Layout_layout_minHeight, 0);
            this.maxWidth = obtainStyledAttributes.getDimensionPixelSize(b.l.FlexboxLayout_Layout_layout_maxWidth, 16777215);
            this.maxHeight = obtainStyledAttributes.getDimensionPixelSize(b.l.FlexboxLayout_Layout_layout_maxHeight, 16777215);
            this.aUg = obtainStyledAttributes.getBoolean(b.l.FlexboxLayout_Layout_layout_wrapBefore, false);
            obtainStyledAttributes.recycle();
        }

        public LayoutParams(LayoutParams layoutParams) {
            super((ViewGroup.MarginLayoutParams) layoutParams);
            this.order = 1;
            this.aUc = 0.0f;
            this.aUd = 1.0f;
            this.aUe = -1;
            this.aUf = -1.0f;
            this.maxWidth = 16777215;
            this.maxHeight = 16777215;
            this.order = layoutParams.order;
            this.aUc = layoutParams.aUc;
            this.aUd = layoutParams.aUd;
            this.aUe = layoutParams.aUe;
            this.aUf = layoutParams.aUf;
            this.minWidth = layoutParams.minWidth;
            this.minHeight = layoutParams.minHeight;
            this.maxWidth = layoutParams.maxWidth;
            this.maxHeight = layoutParams.maxHeight;
            this.aUg = layoutParams.aUg;
        }

        public LayoutParams(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.order = 1;
            this.aUc = 0.0f;
            this.aUd = 1.0f;
            this.aUe = -1;
            this.aUf = -1.0f;
            this.maxWidth = 16777215;
            this.maxHeight = 16777215;
        }

        public LayoutParams(int i, int i2) {
            super(new ViewGroup.LayoutParams(i, i2));
            this.order = 1;
            this.aUc = 0.0f;
            this.aUd = 1.0f;
            this.aUe = -1;
            this.aUf = -1.0f;
            this.maxWidth = 16777215;
            this.maxHeight = 16777215;
        }
    }

    private static class g implements Comparable<g> {
        int index;
        int order;

        private g() {
        }

        @Override // java.lang.Comparable
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compareTo(@NonNull g gVar) {
            if (this.order != gVar.order) {
                return this.order - gVar.order;
            }
            return this.index - gVar.index;
        }

        public String toString() {
            return "Order{order=" + this.order + ", index=" + this.index + '}';
        }
    }

    private static class d {
        int aTM;
        int aTN;
        float aTO;
        float aTP;
        int aTQ;
        List<Integer> aTR;
        int itemCount;

        private d() {
            this.aTR = new ArrayList();
        }
    }
}
