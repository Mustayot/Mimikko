package com.daimajia.swipe;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.support.annotation.Nullable;
import android.support.v4.view.GravityCompat;
import android.support.v4.view.ViewCompat;
import android.support.v4.widget.ViewDragHelper;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.FrameLayout;
import com.daimajia.swipe.b;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class SwipeLayout extends FrameLayout {

    @Deprecated
    public static final int aOS = -1;
    private static final int aOT = 1;
    private static final int aOU = 2;
    private static final int aOV = 4;
    private static final int aOW = 8;
    private static final DragEdge aOX = DragEdge.Right;
    private DragEdge aOY;
    private int aOZ;
    private LinkedHashMap<DragEdge, View> aPa;
    private ShowMode aPb;
    private float[] aPc;
    private List<f> aPd;
    private List<d> aPe;
    private Map<View, ArrayList<c>> aPf;
    private Map<View, Boolean> aPg;
    private a aPh;
    private boolean aPi;
    private boolean[] aPj;
    private boolean aPk;
    private ViewDragHelper.Callback aPl;
    private int aPm;
    private List<b> aPn;
    private float aPo;
    private float aPp;
    View.OnClickListener aPq;
    View.OnLongClickListener aPr;
    private Rect aPs;
    private GestureDetector aPt;
    private ViewDragHelper mDragHelper;
    private boolean mIsBeingDragged;
    private int mTouchSlop;

    public enum DragEdge {
        Left,
        Top,
        Right,
        Bottom
    }

    public enum ShowMode {
        LayDown,
        PullOut
    }

    public enum Status {
        Middle,
        Open,
        Close
    }

    public interface a {
        void a(SwipeLayout swipeLayout, boolean z);
    }

    public interface b {
        void m(SwipeLayout swipeLayout);
    }

    public interface c {
        void a(View view, DragEdge dragEdge, float f, int i);
    }

    public interface d {
        boolean shouldDenySwipe(MotionEvent motionEvent);
    }

    public interface f {
        void a(SwipeLayout swipeLayout);

        void a(SwipeLayout swipeLayout, float f, float f2);

        void a(SwipeLayout swipeLayout, int i, int i2);

        void b(SwipeLayout swipeLayout);

        void c(SwipeLayout swipeLayout);

        void d(SwipeLayout swipeLayout);
    }

    public SwipeLayout(Context context) {
        this(context, null);
    }

    public SwipeLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SwipeLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.aOY = aOX;
        this.aOZ = 0;
        this.aPa = new LinkedHashMap<>();
        this.aPc = new float[4];
        this.aPd = new ArrayList();
        this.aPe = new ArrayList();
        this.aPf = new HashMap();
        this.aPg = new HashMap();
        this.aPi = true;
        this.aPj = new boolean[]{true, true, true, true};
        this.aPk = false;
        this.aPl = new ViewDragHelper.Callback() { // from class: com.daimajia.swipe.SwipeLayout.1
            boolean aPu = true;

            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public int clampViewPositionHorizontal(View view, int i2, int i3) {
                if (view == SwipeLayout.this.getSurfaceView()) {
                    switch (AnonymousClass4.aPw[SwipeLayout.this.aOY.ordinal()]) {
                        case 1:
                        case 2:
                            return SwipeLayout.this.getPaddingLeft();
                        case 3:
                            if (i2 < SwipeLayout.this.getPaddingLeft()) {
                                return SwipeLayout.this.getPaddingLeft();
                            }
                            if (i2 > SwipeLayout.this.getPaddingLeft() + SwipeLayout.this.aOZ) {
                                return SwipeLayout.this.getPaddingLeft() + SwipeLayout.this.aOZ;
                            }
                            break;
                        case 4:
                            if (i2 > SwipeLayout.this.getPaddingLeft()) {
                                return SwipeLayout.this.getPaddingLeft();
                            }
                            if (i2 < SwipeLayout.this.getPaddingLeft() - SwipeLayout.this.aOZ) {
                                return SwipeLayout.this.getPaddingLeft() - SwipeLayout.this.aOZ;
                            }
                            break;
                    }
                } else if (SwipeLayout.this.getCurrentBottomView() == view) {
                    switch (AnonymousClass4.aPw[SwipeLayout.this.aOY.ordinal()]) {
                        case 1:
                        case 2:
                            return SwipeLayout.this.getPaddingLeft();
                        case 3:
                            if (SwipeLayout.this.aPb == ShowMode.PullOut && i2 > SwipeLayout.this.getPaddingLeft()) {
                                return SwipeLayout.this.getPaddingLeft();
                            }
                            break;
                        case 4:
                            if (SwipeLayout.this.aPb == ShowMode.PullOut && i2 < SwipeLayout.this.getMeasuredWidth() - SwipeLayout.this.aOZ) {
                                return SwipeLayout.this.getMeasuredWidth() - SwipeLayout.this.aOZ;
                            }
                            break;
                    }
                }
                return i2;
            }

            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public int clampViewPositionVertical(View view, int i2, int i3) {
                if (view == SwipeLayout.this.getSurfaceView()) {
                    switch (AnonymousClass4.aPw[SwipeLayout.this.aOY.ordinal()]) {
                        case 1:
                            if (i2 < SwipeLayout.this.getPaddingTop()) {
                                return SwipeLayout.this.getPaddingTop();
                            }
                            if (i2 > SwipeLayout.this.getPaddingTop() + SwipeLayout.this.aOZ) {
                                return SwipeLayout.this.getPaddingTop() + SwipeLayout.this.aOZ;
                            }
                            break;
                        case 2:
                            if (i2 < SwipeLayout.this.getPaddingTop() - SwipeLayout.this.aOZ) {
                                return SwipeLayout.this.getPaddingTop() - SwipeLayout.this.aOZ;
                            }
                            if (i2 > SwipeLayout.this.getPaddingTop()) {
                                return SwipeLayout.this.getPaddingTop();
                            }
                            break;
                        case 3:
                        case 4:
                            return SwipeLayout.this.getPaddingTop();
                    }
                } else {
                    View surfaceView = SwipeLayout.this.getSurfaceView();
                    int top = surfaceView == null ? 0 : surfaceView.getTop();
                    switch (AnonymousClass4.aPw[SwipeLayout.this.aOY.ordinal()]) {
                        case 1:
                            if (SwipeLayout.this.aPb == ShowMode.PullOut) {
                                if (i2 > SwipeLayout.this.getPaddingTop()) {
                                    return SwipeLayout.this.getPaddingTop();
                                }
                            } else {
                                int i4 = top + i3;
                                if (i4 >= SwipeLayout.this.getPaddingTop()) {
                                    if (i4 > SwipeLayout.this.getPaddingTop() + SwipeLayout.this.aOZ) {
                                        return SwipeLayout.this.getPaddingTop() + SwipeLayout.this.aOZ;
                                    }
                                } else {
                                    return SwipeLayout.this.getPaddingTop();
                                }
                            }
                            break;
                        case 2:
                            if (SwipeLayout.this.aPb == ShowMode.PullOut) {
                                if (i2 < SwipeLayout.this.getMeasuredHeight() - SwipeLayout.this.aOZ) {
                                    return SwipeLayout.this.getMeasuredHeight() - SwipeLayout.this.aOZ;
                                }
                            } else {
                                int i5 = top + i3;
                                if (i5 < SwipeLayout.this.getPaddingTop()) {
                                    if (i5 <= SwipeLayout.this.getPaddingTop() - SwipeLayout.this.aOZ) {
                                        return SwipeLayout.this.getPaddingTop() - SwipeLayout.this.aOZ;
                                    }
                                } else {
                                    return SwipeLayout.this.getPaddingTop();
                                }
                            }
                            break;
                        case 3:
                        case 4:
                            return SwipeLayout.this.getPaddingTop();
                    }
                }
                return i2;
            }

            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public boolean tryCaptureView(View view, int i2) {
                boolean z = view == SwipeLayout.this.getSurfaceView() || SwipeLayout.this.getBottomViews().contains(view);
                if (z) {
                    this.aPu = SwipeLayout.this.getOpenStatus() == Status.Close;
                }
                return z;
            }

            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public int getViewHorizontalDragRange(View view) {
                return SwipeLayout.this.aOZ;
            }

            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public int getViewVerticalDragRange(View view) {
                return SwipeLayout.this.aOZ;
            }

            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public void onViewReleased(View view, float f2, float f3) {
                super.onViewReleased(view, f2, f3);
                Iterator it = SwipeLayout.this.aPd.iterator();
                while (it.hasNext()) {
                    ((f) it.next()).a(SwipeLayout.this, f2, f3);
                }
                SwipeLayout.this.b(f2, f3, this.aPu);
                SwipeLayout.this.invalidate();
            }

            @Override // android.support.v4.widget.ViewDragHelper.Callback
            public void onViewPositionChanged(View view, int i2, int i3, int i4, int i5) {
                View surfaceView = SwipeLayout.this.getSurfaceView();
                if (surfaceView == null) {
                    return;
                }
                View currentBottomView = SwipeLayout.this.getCurrentBottomView();
                int left = surfaceView.getLeft();
                int right = surfaceView.getRight();
                int top = surfaceView.getTop();
                int bottom = surfaceView.getBottom();
                if (view == surfaceView) {
                    if (SwipeLayout.this.aPb == ShowMode.PullOut && currentBottomView != null) {
                        if (SwipeLayout.this.aOY == DragEdge.Left || SwipeLayout.this.aOY == DragEdge.Right) {
                            currentBottomView.offsetLeftAndRight(i4);
                        } else {
                            currentBottomView.offsetTopAndBottom(i5);
                        }
                    }
                } else if (SwipeLayout.this.getBottomViews().contains(view)) {
                    if (SwipeLayout.this.aPb != ShowMode.PullOut) {
                        Rect b2 = SwipeLayout.this.b(SwipeLayout.this.aOY);
                        if (currentBottomView != null) {
                            currentBottomView.layout(b2.left, b2.top, b2.right, b2.bottom);
                        }
                        int left2 = surfaceView.getLeft() + i4;
                        int top2 = surfaceView.getTop() + i5;
                        if (SwipeLayout.this.aOY != DragEdge.Left || left2 >= SwipeLayout.this.getPaddingLeft()) {
                            if (SwipeLayout.this.aOY != DragEdge.Right || left2 <= SwipeLayout.this.getPaddingLeft()) {
                                if (SwipeLayout.this.aOY != DragEdge.Top || top2 >= SwipeLayout.this.getPaddingTop()) {
                                    if (SwipeLayout.this.aOY == DragEdge.Bottom && top2 > SwipeLayout.this.getPaddingTop()) {
                                        top2 = SwipeLayout.this.getPaddingTop();
                                    }
                                } else {
                                    top2 = SwipeLayout.this.getPaddingTop();
                                }
                            } else {
                                left2 = SwipeLayout.this.getPaddingLeft();
                            }
                        } else {
                            left2 = SwipeLayout.this.getPaddingLeft();
                        }
                        surfaceView.layout(left2, top2, SwipeLayout.this.getMeasuredWidth() + left2, SwipeLayout.this.getMeasuredHeight() + top2);
                    } else {
                        surfaceView.offsetLeftAndRight(i4);
                        surfaceView.offsetTopAndBottom(i5);
                    }
                }
                SwipeLayout.this.i(left, top, right, bottom);
                SwipeLayout.this.h(left, top, i4, i5);
                SwipeLayout.this.invalidate();
            }
        };
        this.aPm = 0;
        this.aPo = -1.0f;
        this.aPp = -1.0f;
        this.aPt = new GestureDetector(getContext(), new e());
        this.mDragHelper = ViewDragHelper.create(this, this.aPl);
        this.mTouchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.c.SwipeLayout);
        int i2 = obtainStyledAttributes.getInt(b.c.SwipeLayout_drag_edge, 2);
        this.aPc[DragEdge.Left.ordinal()] = obtainStyledAttributes.getDimension(b.c.SwipeLayout_leftEdgeSwipeOffset, 0.0f);
        this.aPc[DragEdge.Right.ordinal()] = obtainStyledAttributes.getDimension(b.c.SwipeLayout_rightEdgeSwipeOffset, 0.0f);
        this.aPc[DragEdge.Top.ordinal()] = obtainStyledAttributes.getDimension(b.c.SwipeLayout_topEdgeSwipeOffset, 0.0f);
        this.aPc[DragEdge.Bottom.ordinal()] = obtainStyledAttributes.getDimension(b.c.SwipeLayout_bottomEdgeSwipeOffset, 0.0f);
        setClickToClose(obtainStyledAttributes.getBoolean(b.c.SwipeLayout_clickToClose, this.aPk));
        if ((i2 & 1) == 1) {
            this.aPa.put(DragEdge.Left, null);
        }
        if ((i2 & 4) == 4) {
            this.aPa.put(DragEdge.Top, null);
        }
        if ((i2 & 2) == 2) {
            this.aPa.put(DragEdge.Right, null);
        }
        if ((i2 & 8) == 8) {
            this.aPa.put(DragEdge.Bottom, null);
        }
        this.aPb = ShowMode.values()[obtainStyledAttributes.getInt(b.c.SwipeLayout_show_mode, ShowMode.PullOut.ordinal())];
        obtainStyledAttributes.recycle();
    }

    public void a(f fVar) {
        this.aPd.add(fVar);
    }

    public void b(f fVar) {
        this.aPd.remove(fVar);
    }

    public void a(d dVar) {
        this.aPe.add(dVar);
    }

    public void b(d dVar) {
        this.aPe.remove(dVar);
    }

    public void FO() {
        this.aPe.clear();
    }

    public void a(int i, c cVar) {
        View findViewById = findViewById(i);
        if (findViewById == null) {
            throw new IllegalArgumentException("Child does not belong to SwipeListener.");
        }
        if (!this.aPg.containsKey(findViewById)) {
            this.aPg.put(findViewById, false);
        }
        if (this.aPf.get(findViewById) == null) {
            this.aPf.put(findViewById, new ArrayList<>());
        }
        this.aPf.get(findViewById).add(cVar);
    }

    public void a(int[] iArr, c cVar) {
        for (int i : iArr) {
            a(i, cVar);
        }
    }

    public void b(int i, c cVar) {
        View findViewById = findViewById(i);
        if (findViewById == null) {
            return;
        }
        this.aPg.remove(findViewById);
        if (this.aPf.containsKey(findViewById)) {
            this.aPf.get(findViewById).remove(cVar);
        }
    }

    public void es(int i) {
        View findViewById = findViewById(i);
        if (findViewById != null) {
            this.aPf.remove(findViewById);
            this.aPg.remove(findViewById);
        }
    }

    protected boolean a(View view, Rect rect, DragEdge dragEdge, int i, int i2, int i3, int i4) {
        if (this.aPg.get(view).booleanValue()) {
            return false;
        }
        int i5 = rect.left;
        int i6 = rect.right;
        int i7 = rect.top;
        int i8 = rect.bottom;
        if (getShowMode() == ShowMode.LayDown) {
            if (dragEdge == DragEdge.Right && i3 <= i5) {
                return true;
            }
            if (dragEdge == DragEdge.Left && i >= i6) {
                return true;
            }
            if (dragEdge == DragEdge.Top && i2 >= i8) {
                return true;
            }
            if (dragEdge == DragEdge.Bottom && i4 <= i7) {
                return true;
            }
        } else if (getShowMode() == ShowMode.PullOut) {
            if (dragEdge == DragEdge.Right && i6 <= getWidth()) {
                return true;
            }
            if (dragEdge == DragEdge.Left && i5 >= getPaddingLeft()) {
                return true;
            }
            if (dragEdge == DragEdge.Top && i7 >= getPaddingTop()) {
                return true;
            }
            if (dragEdge == DragEdge.Bottom && i8 <= getHeight()) {
                return true;
            }
        }
        return false;
    }

    protected boolean b(View view, Rect rect, DragEdge dragEdge, int i, int i2, int i3, int i4) {
        int i5 = rect.left;
        int i6 = rect.right;
        int i7 = rect.top;
        int i8 = rect.bottom;
        if (getShowMode() == ShowMode.LayDown) {
            switch (dragEdge) {
                case Top:
                    if (i2 < i7 || i2 >= i8) {
                    }
                    break;
                case Bottom:
                    if (i4 <= i7 || i4 > i8) {
                    }
                    break;
                case Left:
                    if (i >= i6 || i < i5) {
                    }
                    break;
                case Right:
                    if (i3 <= i5 || i3 > i6) {
                    }
                    break;
            }
            return true;
        }
        if (getShowMode() != ShowMode.PullOut) {
            return false;
        }
        switch (dragEdge) {
            case Top:
                if (i7 >= getPaddingTop() || i8 < getPaddingTop()) {
                }
                break;
            case Bottom:
                if (i7 >= getHeight() || i7 < getPaddingTop()) {
                }
                break;
            case Left:
                if (i6 < getPaddingLeft() || i5 >= getPaddingLeft()) {
                }
                break;
            case Right:
                if (i5 > getWidth() || i6 <= getWidth()) {
                }
                break;
        }
        return true;
    }

    protected Rect aa(View view) {
        Rect rect = new Rect(view.getLeft(), view.getTop(), 0, 0);
        View view2 = view;
        while (view2.getParent() != null && view2 != getRootView() && (view2 = (View) view2.getParent()) != this) {
            rect.left += view2.getLeft();
            rect.top += view2.getTop();
        }
        rect.right = rect.left + view.getMeasuredWidth();
        rect.bottom = rect.top + view.getMeasuredHeight();
        return rect;
    }

    protected void h(int i, int i2, int i3, int i4) {
        DragEdge dragEdge = getDragEdge();
        boolean z = false;
        if (dragEdge != DragEdge.Left ? dragEdge != DragEdge.Right ? dragEdge != DragEdge.Top ? dragEdge != DragEdge.Bottom || i4 <= 0 : i4 >= 0 : i3 <= 0 : i3 >= 0) {
            z = true;
        }
        b(i, i2, z);
    }

    protected void b(int i, int i2, boolean z) {
        FP();
        Status openStatus = getOpenStatus();
        if (this.aPd.isEmpty()) {
            return;
        }
        this.aPm++;
        for (f fVar : this.aPd) {
            if (this.aPm == 1) {
                if (z) {
                    fVar.a(this);
                } else {
                    fVar.c(this);
                }
            }
            fVar.a(this, i - getPaddingLeft(), i2 - getPaddingTop());
        }
        if (openStatus == Status.Close) {
            Iterator<f> it = this.aPd.iterator();
            while (it.hasNext()) {
                it.next().d(this);
            }
            this.aPm = 0;
        }
        if (openStatus == Status.Open) {
            View currentBottomView = getCurrentBottomView();
            if (currentBottomView != null) {
                currentBottomView.setEnabled(true);
            }
            Iterator<f> it2 = this.aPd.iterator();
            while (it2.hasNext()) {
                it2.next().b(this);
            }
            this.aPm = 0;
        }
    }

    private void FP() {
        Status openStatus = getOpenStatus();
        List<View> bottomViews = getBottomViews();
        if (openStatus == Status.Close) {
            for (View view : bottomViews) {
                if (view != null && view.getVisibility() != 4) {
                    view.setVisibility(4);
                }
            }
            return;
        }
        View currentBottomView = getCurrentBottomView();
        if (currentBottomView == null || currentBottomView.getVisibility() == 0) {
            return;
        }
        currentBottomView.setVisibility(0);
    }

    protected void i(int i, int i2, int i3, int i4) {
        if (this.aPf.isEmpty()) {
            return;
        }
        for (Map.Entry<View, ArrayList<c>> entry : this.aPf.entrySet()) {
            View key = entry.getKey();
            Rect aa = aa(key);
            if (b(key, aa, this.aOY, i, i2, i3, i4)) {
                int i5 = 0;
                this.aPg.put(key, false);
                float f2 = 0.0f;
                if (getShowMode() == ShowMode.LayDown) {
                    switch (this.aOY) {
                        case Top:
                            i5 = aa.top - i2;
                            f2 = i5 / key.getHeight();
                            break;
                        case Bottom:
                            i5 = aa.bottom - i4;
                            f2 = i5 / key.getHeight();
                            break;
                        case Left:
                            i5 = aa.left - i;
                            f2 = i5 / key.getWidth();
                            break;
                        case Right:
                            i5 = aa.right - i3;
                            f2 = i5 / key.getWidth();
                            break;
                    }
                } else if (getShowMode() == ShowMode.PullOut) {
                    switch (this.aOY) {
                        case Top:
                            i5 = aa.bottom - getPaddingTop();
                            f2 = i5 / key.getHeight();
                            break;
                        case Bottom:
                            i5 = aa.top - getHeight();
                            f2 = i5 / key.getHeight();
                            break;
                        case Left:
                            i5 = aa.right - getPaddingLeft();
                            f2 = i5 / key.getWidth();
                            break;
                        case Right:
                            i5 = aa.left - getWidth();
                            f2 = i5 / key.getWidth();
                            break;
                    }
                }
                Iterator<c> it = entry.getValue().iterator();
                while (it.hasNext()) {
                    it.next().a(key, this.aOY, Math.abs(f2), i5);
                    if (Math.abs(f2) == 1.0f) {
                        this.aPg.put(key, true);
                    }
                }
            }
            if (a(key, aa, this.aOY, i, i2, i3, i4)) {
                this.aPg.put(key, true);
                Iterator<c> it2 = entry.getValue().iterator();
                while (it2.hasNext()) {
                    c next = it2.next();
                    if (this.aOY == DragEdge.Left || this.aOY == DragEdge.Right) {
                        next.a(key, this.aOY, 1.0f, key.getWidth());
                    } else {
                        next.a(key, this.aOY, 1.0f, key.getHeight());
                    }
                }
            }
        }
    }

    @Override // android.view.View
    public void computeScroll() {
        super.computeScroll();
        if (this.mDragHelper.continueSettling(true)) {
            ViewCompat.postInvalidateOnAnimation(this);
        }
    }

    public void a(b bVar) {
        if (this.aPn == null) {
            this.aPn = new ArrayList();
        }
        this.aPn.add(bVar);
    }

    public void b(b bVar) {
        if (this.aPn != null) {
            this.aPn.remove(bVar);
        }
    }

    public void a(DragEdge dragEdge, View view) {
        a(dragEdge, view, (ViewGroup.LayoutParams) null);
    }

    public void a(DragEdge dragEdge, View view, ViewGroup.LayoutParams layoutParams) {
        if (layoutParams == null) {
            layoutParams = generateDefaultLayoutParams();
        }
        if (!checkLayoutParams(layoutParams)) {
            layoutParams = generateLayoutParams(layoutParams);
        }
        int i = -1;
        switch (dragEdge) {
            case Top:
                i = 48;
                break;
            case Bottom:
                i = 80;
                break;
            case Left:
                i = 3;
                break;
            case Right:
                i = 5;
                break;
        }
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ((FrameLayout.LayoutParams) layoutParams).gravity = i;
        }
        addView(view, 0, layoutParams);
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        int i2;
        try {
            i2 = ((Integer) layoutParams.getClass().getField("gravity").get(layoutParams)).intValue();
        } catch (Exception e2) {
            e2.printStackTrace();
            i2 = 0;
        }
        if (i2 > 0) {
            int absoluteGravity = GravityCompat.getAbsoluteGravity(i2, ViewCompat.getLayoutDirection(this));
            if ((absoluteGravity & 3) == 3) {
                this.aPa.put(DragEdge.Left, view);
            }
            if ((absoluteGravity & 5) == 5) {
                this.aPa.put(DragEdge.Right, view);
            }
            if ((absoluteGravity & 48) == 48) {
                this.aPa.put(DragEdge.Top, view);
            }
            if ((absoluteGravity & 80) == 80) {
                this.aPa.put(DragEdge.Bottom, view);
            }
        } else {
            Iterator<Map.Entry<DragEdge, View>> it = this.aPa.entrySet().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry<DragEdge, View> next = it.next();
                if (next.getValue() == null) {
                    this.aPa.put(next.getKey(), view);
                    break;
                }
            }
        }
        if (view == null || view.getParent() == this) {
            return;
        }
        super.addView(view, i, layoutParams);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        Gb();
        if (this.aPn != null) {
            for (int i5 = 0; i5 < this.aPn.size(); i5++) {
                this.aPn.get(i5).m(this);
            }
        }
    }

    void FQ() {
        Rect bI = bI(false);
        View surfaceView = getSurfaceView();
        if (surfaceView != null) {
            surfaceView.layout(bI.left, bI.top, bI.right, bI.bottom);
            bringChildToFront(surfaceView);
        }
        Rect a2 = a(ShowMode.PullOut, bI);
        View currentBottomView = getCurrentBottomView();
        if (currentBottomView != null) {
            currentBottomView.layout(a2.left, a2.top, a2.right, a2.bottom);
        }
    }

    void FR() {
        Rect bI = bI(false);
        View surfaceView = getSurfaceView();
        if (surfaceView != null) {
            surfaceView.layout(bI.left, bI.top, bI.right, bI.bottom);
            bringChildToFront(surfaceView);
        }
        Rect a2 = a(ShowMode.LayDown, bI);
        View currentBottomView = getCurrentBottomView();
        if (currentBottomView != null) {
            currentBottomView.layout(a2.left, a2.top, a2.right, a2.bottom);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:55:0x00b7  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x00ea  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x011b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void t(MotionEvent motionEvent) {
        boolean z;
        DragEdge dragEdge;
        if (this.mIsBeingDragged) {
            return;
        }
        if (getOpenStatus() == Status.Middle) {
            this.mIsBeingDragged = true;
            return;
        }
        Status openStatus = getOpenStatus();
        float rawX = motionEvent.getRawX() - this.aPo;
        float rawY = motionEvent.getRawY() - this.aPp;
        float degrees = (float) Math.toDegrees(Math.atan(Math.abs(rawY / rawX)));
        if (getOpenStatus() == Status.Close) {
            if (degrees < 45.0f) {
                if (rawX > 0.0f && FU()) {
                    dragEdge = DragEdge.Left;
                } else if (rawX >= 0.0f || !FV()) {
                    return;
                } else {
                    dragEdge = DragEdge.Right;
                }
            } else if (rawY > 0.0f && FW()) {
                dragEdge = DragEdge.Top;
            } else if (rawY >= 0.0f || !FX()) {
                return;
            } else {
                dragEdge = DragEdge.Bottom;
            }
            setCurrentDragEdge(dragEdge);
        }
        if (this.aOY == DragEdge.Right) {
            boolean z2 = ((openStatus == Status.Open && (rawX > ((float) this.mTouchSlop) ? 1 : (rawX == ((float) this.mTouchSlop) ? 0 : -1)) > 0) || (openStatus == Status.Close && (rawX > ((float) (-this.mTouchSlop)) ? 1 : (rawX == ((float) (-this.mTouchSlop)) ? 0 : -1)) < 0)) || openStatus == Status.Middle;
            if (degrees > 30.0f || !z2) {
                z = true;
                if (this.aOY == DragEdge.Left) {
                    boolean z3 = ((openStatus == Status.Open && (rawX > ((float) (-this.mTouchSlop)) ? 1 : (rawX == ((float) (-this.mTouchSlop)) ? 0 : -1)) < 0) || (openStatus == Status.Close && (rawX > ((float) this.mTouchSlop) ? 1 : (rawX == ((float) this.mTouchSlop) ? 0 : -1)) > 0)) || openStatus == Status.Middle;
                    if (degrees > 30.0f || !z3) {
                        z = true;
                    }
                }
                if (this.aOY == DragEdge.Top) {
                    boolean z4 = ((openStatus == Status.Open && (rawY > ((float) (-this.mTouchSlop)) ? 1 : (rawY == ((float) (-this.mTouchSlop)) ? 0 : -1)) < 0) || (openStatus == Status.Close && (rawY > ((float) this.mTouchSlop) ? 1 : (rawY == ((float) this.mTouchSlop) ? 0 : -1)) > 0)) || openStatus == Status.Middle;
                    if (degrees < 60.0f || !z4) {
                        z = true;
                    }
                }
                if (this.aOY == DragEdge.Bottom) {
                    boolean z5 = ((openStatus == Status.Open && (rawY > ((float) this.mTouchSlop) ? 1 : (rawY == ((float) this.mTouchSlop) ? 0 : -1)) > 0) || (openStatus == Status.Close && (rawY > ((float) (-this.mTouchSlop)) ? 1 : (rawY == ((float) (-this.mTouchSlop)) ? 0 : -1)) < 0)) || openStatus == Status.Middle;
                    if (degrees < 60.0f || !z5) {
                        z = true;
                    }
                }
                this.mIsBeingDragged = !z;
            }
        }
        z = false;
        if (this.aOY == DragEdge.Left) {
        }
        if (this.aOY == DragEdge.Top) {
        }
        if (this.aOY == DragEdge.Bottom) {
        }
        this.mIsBeingDragged = !z;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        ViewParent parent;
        if (!FT()) {
            return false;
        }
        if (this.aPk && getOpenStatus() == Status.Open && u(motionEvent)) {
            return true;
        }
        for (d dVar : this.aPe) {
            if (dVar != null && dVar.shouldDenySwipe(motionEvent)) {
                return false;
            }
        }
        switch (motionEvent.getAction()) {
            case 0:
                this.mDragHelper.processTouchEvent(motionEvent);
                this.mIsBeingDragged = false;
                this.aPo = motionEvent.getRawX();
                this.aPp = motionEvent.getRawY();
                if (getOpenStatus() == Status.Middle) {
                    this.mIsBeingDragged = true;
                    break;
                }
                break;
            case 1:
            case 3:
                this.mIsBeingDragged = false;
                this.mDragHelper.processTouchEvent(motionEvent);
                break;
            case 2:
                boolean z = this.mIsBeingDragged;
                t(motionEvent);
                if (this.mIsBeingDragged && (parent = getParent()) != null) {
                    parent.requestDisallowInterceptTouchEvent(true);
                }
                if (!z && this.mIsBeingDragged) {
                    return false;
                }
                break;
            default:
                this.mDragHelper.processTouchEvent(motionEvent);
                break;
        }
        return this.mIsBeingDragged;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:22:0x003f  */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!FT()) {
            return super.onTouchEvent(motionEvent);
        }
        int actionMasked = motionEvent.getActionMasked();
        this.aPt.onTouchEvent(motionEvent);
        switch (actionMasked) {
            case 0:
                this.mDragHelper.processTouchEvent(motionEvent);
                this.aPo = motionEvent.getRawX();
                this.aPp = motionEvent.getRawY();
                t(motionEvent);
                if (this.mIsBeingDragged) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                    this.mDragHelper.processTouchEvent(motionEvent);
                    break;
                }
                break;
            case 1:
            case 3:
                this.mIsBeingDragged = false;
                this.mDragHelper.processTouchEvent(motionEvent);
                break;
            case 2:
                t(motionEvent);
                if (this.mIsBeingDragged) {
                }
                break;
            default:
                this.mDragHelper.processTouchEvent(motionEvent);
                break;
        }
        return super.onTouchEvent(motionEvent) || this.mIsBeingDragged || actionMasked == 0;
    }

    public boolean FS() {
        return this.aPk;
    }

    public void setClickToClose(boolean z) {
        this.aPk = z;
    }

    public void setSwipeEnabled(boolean z) {
        this.aPi = z;
    }

    public boolean FT() {
        return this.aPi;
    }

    public boolean FU() {
        View view = this.aPa.get(DragEdge.Left);
        return view != null && view.getParent() == this && view != getSurfaceView() && this.aPj[DragEdge.Left.ordinal()];
    }

    public void setLeftSwipeEnabled(boolean z) {
        this.aPj[DragEdge.Left.ordinal()] = z;
    }

    public boolean FV() {
        View view = this.aPa.get(DragEdge.Right);
        return view != null && view.getParent() == this && view != getSurfaceView() && this.aPj[DragEdge.Right.ordinal()];
    }

    public void setRightSwipeEnabled(boolean z) {
        this.aPj[DragEdge.Right.ordinal()] = z;
    }

    public boolean FW() {
        View view = this.aPa.get(DragEdge.Top);
        return view != null && view.getParent() == this && view != getSurfaceView() && this.aPj[DragEdge.Top.ordinal()];
    }

    public void setTopSwipeEnabled(boolean z) {
        this.aPj[DragEdge.Top.ordinal()] = z;
    }

    public boolean FX() {
        View view = this.aPa.get(DragEdge.Bottom);
        return view != null && view.getParent() == this && view != getSurfaceView() && this.aPj[DragEdge.Bottom.ordinal()];
    }

    public void setBottomSwipeEnabled(boolean z) {
        this.aPj[DragEdge.Bottom.ordinal()] = z;
    }

    private boolean FY() {
        return getAdapterView() != null;
    }

    private AdapterView getAdapterView() {
        ViewParent parent = getParent();
        if (parent instanceof AdapterView) {
            return (AdapterView) parent;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void FZ() {
        AdapterView adapterView;
        int positionForView;
        if (getOpenStatus() != Status.Close) {
            return;
        }
        ViewParent parent = getParent();
        if (!(parent instanceof AdapterView) || (positionForView = (adapterView = (AdapterView) parent).getPositionForView(this)) == -1) {
            return;
        }
        adapterView.performItemClick(adapterView.getChildAt(positionForView - adapterView.getFirstVisiblePosition()), positionForView, adapterView.getAdapter().getItemId(positionForView));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean Ga() {
        AdapterView<?> adapterView;
        int positionForView;
        if (getOpenStatus() != Status.Close) {
            return false;
        }
        ViewParent parent = getParent();
        if (!(parent instanceof AdapterView) || (positionForView = (adapterView = (AdapterView) parent).getPositionForView(this)) == -1) {
            return false;
        }
        long itemIdAtPosition = adapterView.getItemIdAtPosition(positionForView);
        try {
            Method declaredMethod = AbsListView.class.getDeclaredMethod("performLongPress", View.class, Integer.TYPE, Long.TYPE);
            declaredMethod.setAccessible(true);
            return ((Boolean) declaredMethod.invoke(adapterView, this, Integer.valueOf(positionForView), Long.valueOf(itemIdAtPosition))).booleanValue();
        } catch (Exception e2) {
            e2.printStackTrace();
            boolean onItemLongClick = adapterView.getOnItemLongClickListener() != null ? adapterView.getOnItemLongClickListener().onItemLongClick(adapterView, this, positionForView, itemIdAtPosition) : false;
            if (!onItemLongClick) {
                return onItemLongClick;
            }
            adapterView.performHapticFeedback(0);
            return onItemLongClick;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (FY()) {
            if (this.aPq == null) {
                setOnClickListener(new View.OnClickListener() { // from class: com.daimajia.swipe.SwipeLayout.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        SwipeLayout.this.FZ();
                    }
                });
            }
            if (this.aPr == null) {
                setOnLongClickListener(new View.OnLongClickListener() { // from class: com.daimajia.swipe.SwipeLayout.3
                    @Override // android.view.View.OnLongClickListener
                    public boolean onLongClick(View view) {
                        SwipeLayout.this.Ga();
                        return true;
                    }
                });
            }
        }
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        super.setOnClickListener(onClickListener);
        this.aPq = onClickListener;
    }

    @Override // android.view.View
    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        super.setOnLongClickListener(onLongClickListener);
        this.aPr = onLongClickListener;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean u(MotionEvent motionEvent) {
        View surfaceView = getSurfaceView();
        if (surfaceView == null) {
            return false;
        }
        if (this.aPs == null) {
            this.aPs = new Rect();
        }
        surfaceView.getHitRect(this.aPs);
        return this.aPs.contains((int) motionEvent.getX(), (int) motionEvent.getY());
    }

    class e extends GestureDetector.SimpleOnGestureListener {
        e() {
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onSingleTapUp(MotionEvent motionEvent) {
            if (SwipeLayout.this.aPk && SwipeLayout.this.u(motionEvent)) {
                SwipeLayout.this.close();
            }
            return super.onSingleTapUp(motionEvent);
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onDoubleTap(MotionEvent motionEvent) {
            if (SwipeLayout.this.aPh != null) {
                View currentBottomView = SwipeLayout.this.getCurrentBottomView();
                View surfaceView = SwipeLayout.this.getSurfaceView();
                if (currentBottomView == null || motionEvent.getX() <= currentBottomView.getLeft() || motionEvent.getX() >= currentBottomView.getRight() || motionEvent.getY() <= currentBottomView.getTop() || motionEvent.getY() >= currentBottomView.getBottom()) {
                    currentBottomView = surfaceView;
                }
                SwipeLayout.this.aPh.a(SwipeLayout.this, currentBottomView == surfaceView);
            }
            return true;
        }
    }

    public void setDragDistance(int i) {
        if (i < 0) {
            i = 0;
        }
        this.aOZ = al(i);
        requestLayout();
    }

    public void setShowMode(ShowMode showMode) {
        this.aPb = showMode;
        requestLayout();
    }

    public DragEdge getDragEdge() {
        return this.aOY;
    }

    public int getDragDistance() {
        return this.aOZ;
    }

    public ShowMode getShowMode() {
        return this.aPb;
    }

    public View getSurfaceView() {
        if (getChildCount() == 0) {
            return null;
        }
        return getChildAt(getChildCount() - 1);
    }

    @Nullable
    public View getCurrentBottomView() {
        List<View> bottomViews = getBottomViews();
        if (this.aOY.ordinal() < bottomViews.size()) {
            return bottomViews.get(this.aOY.ordinal());
        }
        return null;
    }

    public List<View> getBottomViews() {
        ArrayList arrayList = new ArrayList();
        for (DragEdge dragEdge : DragEdge.values()) {
            arrayList.add(this.aPa.get(dragEdge));
        }
        return arrayList;
    }

    public Status getOpenStatus() {
        View surfaceView = getSurfaceView();
        if (surfaceView == null) {
            return Status.Close;
        }
        int left = surfaceView.getLeft();
        int top = surfaceView.getTop();
        if (left == getPaddingLeft() && top == getPaddingTop()) {
            return Status.Close;
        }
        if (left == getPaddingLeft() - this.aOZ || left == getPaddingLeft() + this.aOZ || top == getPaddingTop() - this.aOZ || top == getPaddingTop() + this.aOZ) {
            return Status.Open;
        }
        return Status.Middle;
    }

    protected void b(float f2, float f3, boolean z) {
        float minVelocity = this.mDragHelper.getMinVelocity();
        View surfaceView = getSurfaceView();
        DragEdge dragEdge = this.aOY;
        if (dragEdge == null || surfaceView == null) {
            return;
        }
        float f4 = z ? 0.25f : 0.75f;
        if (dragEdge == DragEdge.Left) {
            if (f2 > minVelocity) {
                open();
                return;
            }
            if (f2 < (-minVelocity)) {
                close();
                return;
            } else if ((getSurfaceView().getLeft() * 1.0f) / this.aOZ > f4) {
                open();
                return;
            } else {
                close();
                return;
            }
        }
        if (dragEdge == DragEdge.Right) {
            if (f2 > minVelocity) {
                close();
                return;
            }
            if (f2 < (-minVelocity)) {
                open();
                return;
            } else if (((-getSurfaceView().getLeft()) * 1.0f) / this.aOZ > f4) {
                open();
                return;
            } else {
                close();
                return;
            }
        }
        if (dragEdge == DragEdge.Top) {
            if (f3 > minVelocity) {
                open();
                return;
            }
            if (f3 < (-minVelocity)) {
                close();
                return;
            } else if ((getSurfaceView().getTop() * 1.0f) / this.aOZ > f4) {
                open();
                return;
            } else {
                close();
                return;
            }
        }
        if (dragEdge == DragEdge.Bottom) {
            if (f3 > minVelocity) {
                close();
                return;
            }
            if (f3 < (-minVelocity)) {
                open();
            } else if (((-getSurfaceView().getTop()) * 1.0f) / this.aOZ > f4) {
                open();
            } else {
                close();
            }
        }
    }

    public void open() {
        j(true, true);
    }

    public void aW(boolean z) {
        j(z, true);
    }

    public void j(boolean z, boolean z2) {
        View surfaceView = getSurfaceView();
        View currentBottomView = getCurrentBottomView();
        if (surfaceView == null) {
            return;
        }
        Rect bI = bI(true);
        if (z) {
            this.mDragHelper.smoothSlideViewTo(surfaceView, bI.left, bI.top);
        } else {
            int left = bI.left - surfaceView.getLeft();
            int top = bI.top - surfaceView.getTop();
            surfaceView.layout(bI.left, bI.top, bI.right, bI.bottom);
            if (getShowMode() == ShowMode.PullOut) {
                Rect a2 = a(ShowMode.PullOut, bI);
                if (currentBottomView != null) {
                    currentBottomView.layout(a2.left, a2.top, a2.right, a2.bottom);
                }
            }
            if (z2) {
                i(bI.left, bI.top, bI.right, bI.bottom);
                h(bI.left, bI.top, left, top);
            } else {
                FP();
            }
        }
        invalidate();
    }

    public void a(DragEdge dragEdge) {
        setCurrentDragEdge(dragEdge);
        j(true, true);
    }

    public void a(boolean z, DragEdge dragEdge) {
        setCurrentDragEdge(dragEdge);
        j(z, true);
    }

    public void a(boolean z, boolean z2, DragEdge dragEdge) {
        setCurrentDragEdge(dragEdge);
        j(z, z2);
    }

    public void close() {
        k(true, true);
    }

    public void close(boolean z) {
        k(z, true);
    }

    public void k(boolean z, boolean z2) {
        View surfaceView = getSurfaceView();
        if (surfaceView == null) {
            return;
        }
        if (z) {
            this.mDragHelper.smoothSlideViewTo(getSurfaceView(), getPaddingLeft(), getPaddingTop());
        } else {
            Rect bI = bI(false);
            int left = bI.left - surfaceView.getLeft();
            int top = bI.top - surfaceView.getTop();
            surfaceView.layout(bI.left, bI.top, bI.right, bI.bottom);
            if (z2) {
                i(bI.left, bI.top, bI.right, bI.bottom);
                h(bI.left, bI.top, left, top);
            } else {
                FP();
            }
        }
        invalidate();
    }

    public void toggle() {
        bH(true);
    }

    public void bH(boolean z) {
        if (getOpenStatus() == Status.Open) {
            close(z);
        } else if (getOpenStatus() == Status.Close) {
            aW(z);
        }
    }

    private Rect bI(boolean z) {
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        if (z) {
            if (this.aOY == DragEdge.Left) {
                paddingLeft = this.aOZ + getPaddingLeft();
            } else if (this.aOY == DragEdge.Right) {
                paddingLeft = getPaddingLeft() - this.aOZ;
            } else if (this.aOY == DragEdge.Top) {
                paddingTop = this.aOZ + getPaddingTop();
            } else {
                paddingTop = getPaddingTop() - this.aOZ;
            }
        }
        return new Rect(paddingLeft, paddingTop, getMeasuredWidth() + paddingLeft, getMeasuredHeight() + paddingTop);
    }

    private Rect a(ShowMode showMode, Rect rect) {
        View currentBottomView = getCurrentBottomView();
        int i = rect.left;
        int i2 = rect.top;
        int i3 = rect.right;
        int i4 = rect.bottom;
        if (showMode == ShowMode.PullOut) {
            if (this.aOY == DragEdge.Left) {
                i = rect.left - this.aOZ;
            } else if (this.aOY == DragEdge.Right) {
                i = rect.right;
            } else if (this.aOY == DragEdge.Top) {
                i2 = rect.top - this.aOZ;
            } else {
                i2 = rect.bottom;
            }
            if (this.aOY == DragEdge.Left || this.aOY == DragEdge.Right) {
                int i5 = rect.bottom;
                i3 = i + (currentBottomView != null ? currentBottomView.getMeasuredWidth() : 0);
                i4 = i5;
            } else {
                i4 = (currentBottomView != null ? currentBottomView.getMeasuredHeight() : 0) + i2;
                i3 = rect.right;
            }
        } else if (showMode == ShowMode.LayDown) {
            if (this.aOY == DragEdge.Left) {
                i3 = i + this.aOZ;
            } else if (this.aOY == DragEdge.Right) {
                i = i3 - this.aOZ;
            } else if (this.aOY == DragEdge.Top) {
                i4 = i2 + this.aOZ;
            } else {
                i2 = i4 - this.aOZ;
            }
        }
        return new Rect(i, i2, i3, i4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Rect b(DragEdge dragEdge) {
        int i;
        int measuredHeight;
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        if (dragEdge == DragEdge.Right) {
            paddingLeft = getMeasuredWidth() - this.aOZ;
        } else if (dragEdge == DragEdge.Bottom) {
            paddingTop = getMeasuredHeight() - this.aOZ;
        }
        if (dragEdge == DragEdge.Left || dragEdge == DragEdge.Right) {
            i = this.aOZ + paddingLeft;
            measuredHeight = getMeasuredHeight() + paddingTop;
        } else {
            i = getMeasuredWidth() + paddingLeft;
            measuredHeight = this.aOZ + paddingTop;
        }
        return new Rect(paddingLeft, paddingTop, i, measuredHeight);
    }

    public void setOnDoubleClickListener(a aVar) {
        this.aPh = aVar;
    }

    private int al(float f2) {
        return (int) ((f2 * getContext().getResources().getDisplayMetrics().density) + 0.5f);
    }

    @Deprecated
    public void setDragEdge(DragEdge dragEdge) {
        if (getChildCount() >= 2) {
            this.aPa.put(dragEdge, getChildAt(getChildCount() - 2));
        }
        setCurrentDragEdge(dragEdge);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    public void onViewRemoved(View view) {
        for (Map.Entry entry : new HashMap(this.aPa).entrySet()) {
            if (entry.getValue() == view) {
                this.aPa.remove(entry.getKey());
            }
        }
    }

    public Map<DragEdge, View> getDragEdgeMap() {
        return this.aPa;
    }

    @Deprecated
    public List<DragEdge> getDragEdges() {
        return new ArrayList(this.aPa.keySet());
    }

    @Deprecated
    public void setDragEdges(List<DragEdge> list) {
        int min = Math.min(list.size(), getChildCount() - 1);
        for (int i = 0; i < min; i++) {
            this.aPa.put(list.get(i), getChildAt(i));
        }
        if (list.size() == 0 || list.contains(aOX)) {
            setCurrentDragEdge(aOX);
        } else {
            setCurrentDragEdge(list.get(0));
        }
    }

    @Deprecated
    public void setDragEdges(DragEdge... dragEdgeArr) {
        setDragEdges(Arrays.asList(dragEdgeArr));
    }

    @Deprecated
    public void setBottomViewIds(int i, int i2, int i3, int i4) {
        a(DragEdge.Left, findViewById(i));
        a(DragEdge.Right, findViewById(i2));
        a(DragEdge.Top, findViewById(i3));
        a(DragEdge.Bottom, findViewById(i4));
    }

    private float getCurrentOffset() {
        if (this.aOY == null) {
            return 0.0f;
        }
        return this.aPc[this.aOY.ordinal()];
    }

    private void setCurrentDragEdge(DragEdge dragEdge) {
        if (this.aOY != dragEdge) {
            this.aOY = dragEdge;
            Gb();
        }
    }

    private void Gb() {
        View currentBottomView = getCurrentBottomView();
        if (currentBottomView != null) {
            if (this.aOY == DragEdge.Left || this.aOY == DragEdge.Right) {
                this.aOZ = currentBottomView.getMeasuredWidth() - al(getCurrentOffset());
            } else {
                this.aOZ = currentBottomView.getMeasuredHeight() - al(getCurrentOffset());
            }
        }
        if (this.aPb == ShowMode.PullOut) {
            FQ();
        } else if (this.aPb == ShowMode.LayDown) {
            FR();
        }
        FP();
    }
}
