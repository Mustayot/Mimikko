package me.relex.circleindicator;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.support.annotation.AnimatorRes;
import android.support.annotation.DrawableRes;
import android.support.v4.view.ViewPager;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.Interpolator;
import android.widget.LinearLayout;
import me.relex.circleindicator.b;

/* loaded from: classes2.dex */
public class CircleIndicator extends LinearLayout {
    private static final int dSD = 5;
    private ViewPager dSE;
    private int dSF;
    private int dSG;
    private int dSH;
    private int dSI;
    private Animator dSJ;
    private Animator dSK;
    private Animator dSL;
    private Animator dSM;
    private DataSetObserver dSN;
    private int mIndicatorHeight;
    private int mIndicatorMargin;
    private int mIndicatorWidth;
    private final ViewPager.OnPageChangeListener mInternalPageChangeListener;
    private int mLastPosition;

    public CircleIndicator(Context context) {
        super(context);
        this.mIndicatorMargin = -1;
        this.mIndicatorWidth = -1;
        this.mIndicatorHeight = -1;
        this.dSF = b.a.scale_with_alpha;
        this.dSG = 0;
        this.dSH = b.c.white_radius;
        this.dSI = b.c.white_radius;
        this.mLastPosition = -1;
        this.mInternalPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: me.relex.circleindicator.CircleIndicator.1
            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                View childAt;
                if (CircleIndicator.this.dSE.getAdapter() == null || CircleIndicator.this.dSE.getAdapter().getCount() <= 0) {
                    return;
                }
                if (CircleIndicator.this.dSK.isRunning()) {
                    CircleIndicator.this.dSK.end();
                    CircleIndicator.this.dSK.cancel();
                }
                if (CircleIndicator.this.dSJ.isRunning()) {
                    CircleIndicator.this.dSJ.end();
                    CircleIndicator.this.dSJ.cancel();
                }
                if (CircleIndicator.this.mLastPosition >= 0 && (childAt = CircleIndicator.this.getChildAt(CircleIndicator.this.mLastPosition)) != null) {
                    childAt.setBackgroundResource(CircleIndicator.this.dSI);
                    CircleIndicator.this.dSK.setTarget(childAt);
                    CircleIndicator.this.dSK.start();
                }
                View childAt2 = CircleIndicator.this.getChildAt(i);
                if (childAt2 != null) {
                    childAt2.setBackgroundResource(CircleIndicator.this.dSH);
                    CircleIndicator.this.dSJ.setTarget(childAt2);
                    CircleIndicator.this.dSJ.start();
                }
                CircleIndicator.this.mLastPosition = i;
            }
        };
        this.dSN = new DataSetObserver() { // from class: me.relex.circleindicator.CircleIndicator.2
            @Override // android.database.DataSetObserver
            public void onChanged() {
                int count;
                super.onChanged();
                if (CircleIndicator.this.dSE == null || (count = CircleIndicator.this.dSE.getAdapter().getCount()) == CircleIndicator.this.getChildCount()) {
                    return;
                }
                if (CircleIndicator.this.mLastPosition < count) {
                    CircleIndicator.this.mLastPosition = CircleIndicator.this.dSE.getCurrentItem();
                } else {
                    CircleIndicator.this.mLastPosition = -1;
                }
                CircleIndicator.this.aRe();
            }
        };
        init(context, null);
    }

    public CircleIndicator(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mIndicatorMargin = -1;
        this.mIndicatorWidth = -1;
        this.mIndicatorHeight = -1;
        this.dSF = b.a.scale_with_alpha;
        this.dSG = 0;
        this.dSH = b.c.white_radius;
        this.dSI = b.c.white_radius;
        this.mLastPosition = -1;
        this.mInternalPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: me.relex.circleindicator.CircleIndicator.1
            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                View childAt;
                if (CircleIndicator.this.dSE.getAdapter() == null || CircleIndicator.this.dSE.getAdapter().getCount() <= 0) {
                    return;
                }
                if (CircleIndicator.this.dSK.isRunning()) {
                    CircleIndicator.this.dSK.end();
                    CircleIndicator.this.dSK.cancel();
                }
                if (CircleIndicator.this.dSJ.isRunning()) {
                    CircleIndicator.this.dSJ.end();
                    CircleIndicator.this.dSJ.cancel();
                }
                if (CircleIndicator.this.mLastPosition >= 0 && (childAt = CircleIndicator.this.getChildAt(CircleIndicator.this.mLastPosition)) != null) {
                    childAt.setBackgroundResource(CircleIndicator.this.dSI);
                    CircleIndicator.this.dSK.setTarget(childAt);
                    CircleIndicator.this.dSK.start();
                }
                View childAt2 = CircleIndicator.this.getChildAt(i);
                if (childAt2 != null) {
                    childAt2.setBackgroundResource(CircleIndicator.this.dSH);
                    CircleIndicator.this.dSJ.setTarget(childAt2);
                    CircleIndicator.this.dSJ.start();
                }
                CircleIndicator.this.mLastPosition = i;
            }
        };
        this.dSN = new DataSetObserver() { // from class: me.relex.circleindicator.CircleIndicator.2
            @Override // android.database.DataSetObserver
            public void onChanged() {
                int count;
                super.onChanged();
                if (CircleIndicator.this.dSE == null || (count = CircleIndicator.this.dSE.getAdapter().getCount()) == CircleIndicator.this.getChildCount()) {
                    return;
                }
                if (CircleIndicator.this.mLastPosition < count) {
                    CircleIndicator.this.mLastPosition = CircleIndicator.this.dSE.getCurrentItem();
                } else {
                    CircleIndicator.this.mLastPosition = -1;
                }
                CircleIndicator.this.aRe();
            }
        };
        init(context, attributeSet);
    }

    public CircleIndicator(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mIndicatorMargin = -1;
        this.mIndicatorWidth = -1;
        this.mIndicatorHeight = -1;
        this.dSF = b.a.scale_with_alpha;
        this.dSG = 0;
        this.dSH = b.c.white_radius;
        this.dSI = b.c.white_radius;
        this.mLastPosition = -1;
        this.mInternalPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: me.relex.circleindicator.CircleIndicator.1
            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i2) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i2, float f, int i22) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i2) {
                View childAt;
                if (CircleIndicator.this.dSE.getAdapter() == null || CircleIndicator.this.dSE.getAdapter().getCount() <= 0) {
                    return;
                }
                if (CircleIndicator.this.dSK.isRunning()) {
                    CircleIndicator.this.dSK.end();
                    CircleIndicator.this.dSK.cancel();
                }
                if (CircleIndicator.this.dSJ.isRunning()) {
                    CircleIndicator.this.dSJ.end();
                    CircleIndicator.this.dSJ.cancel();
                }
                if (CircleIndicator.this.mLastPosition >= 0 && (childAt = CircleIndicator.this.getChildAt(CircleIndicator.this.mLastPosition)) != null) {
                    childAt.setBackgroundResource(CircleIndicator.this.dSI);
                    CircleIndicator.this.dSK.setTarget(childAt);
                    CircleIndicator.this.dSK.start();
                }
                View childAt2 = CircleIndicator.this.getChildAt(i2);
                if (childAt2 != null) {
                    childAt2.setBackgroundResource(CircleIndicator.this.dSH);
                    CircleIndicator.this.dSJ.setTarget(childAt2);
                    CircleIndicator.this.dSJ.start();
                }
                CircleIndicator.this.mLastPosition = i2;
            }
        };
        this.dSN = new DataSetObserver() { // from class: me.relex.circleindicator.CircleIndicator.2
            @Override // android.database.DataSetObserver
            public void onChanged() {
                int count;
                super.onChanged();
                if (CircleIndicator.this.dSE == null || (count = CircleIndicator.this.dSE.getAdapter().getCount()) == CircleIndicator.this.getChildCount()) {
                    return;
                }
                if (CircleIndicator.this.mLastPosition < count) {
                    CircleIndicator.this.mLastPosition = CircleIndicator.this.dSE.getCurrentItem();
                } else {
                    CircleIndicator.this.mLastPosition = -1;
                }
                CircleIndicator.this.aRe();
            }
        };
        init(context, attributeSet);
    }

    @TargetApi(21)
    public CircleIndicator(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.mIndicatorMargin = -1;
        this.mIndicatorWidth = -1;
        this.mIndicatorHeight = -1;
        this.dSF = b.a.scale_with_alpha;
        this.dSG = 0;
        this.dSH = b.c.white_radius;
        this.dSI = b.c.white_radius;
        this.mLastPosition = -1;
        this.mInternalPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: me.relex.circleindicator.CircleIndicator.1
            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i22) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i22, float f, int i222) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i22) {
                View childAt;
                if (CircleIndicator.this.dSE.getAdapter() == null || CircleIndicator.this.dSE.getAdapter().getCount() <= 0) {
                    return;
                }
                if (CircleIndicator.this.dSK.isRunning()) {
                    CircleIndicator.this.dSK.end();
                    CircleIndicator.this.dSK.cancel();
                }
                if (CircleIndicator.this.dSJ.isRunning()) {
                    CircleIndicator.this.dSJ.end();
                    CircleIndicator.this.dSJ.cancel();
                }
                if (CircleIndicator.this.mLastPosition >= 0 && (childAt = CircleIndicator.this.getChildAt(CircleIndicator.this.mLastPosition)) != null) {
                    childAt.setBackgroundResource(CircleIndicator.this.dSI);
                    CircleIndicator.this.dSK.setTarget(childAt);
                    CircleIndicator.this.dSK.start();
                }
                View childAt2 = CircleIndicator.this.getChildAt(i22);
                if (childAt2 != null) {
                    childAt2.setBackgroundResource(CircleIndicator.this.dSH);
                    CircleIndicator.this.dSJ.setTarget(childAt2);
                    CircleIndicator.this.dSJ.start();
                }
                CircleIndicator.this.mLastPosition = i22;
            }
        };
        this.dSN = new DataSetObserver() { // from class: me.relex.circleindicator.CircleIndicator.2
            @Override // android.database.DataSetObserver
            public void onChanged() {
                int count;
                super.onChanged();
                if (CircleIndicator.this.dSE == null || (count = CircleIndicator.this.dSE.getAdapter().getCount()) == CircleIndicator.this.getChildCount()) {
                    return;
                }
                if (CircleIndicator.this.mLastPosition < count) {
                    CircleIndicator.this.mLastPosition = CircleIndicator.this.dSE.getCurrentItem();
                } else {
                    CircleIndicator.this.mLastPosition = -1;
                }
                CircleIndicator.this.aRe();
            }
        };
        init(context, attributeSet);
    }

    private void init(Context context, AttributeSet attributeSet) {
        e(context, attributeSet);
        hJ(context);
    }

    private void e(Context context, AttributeSet attributeSet) {
        if (attributeSet == null) {
            return;
        }
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.e.CircleIndicator);
        this.mIndicatorWidth = obtainStyledAttributes.getDimensionPixelSize(b.e.CircleIndicator_ci_width, -1);
        this.mIndicatorHeight = obtainStyledAttributes.getDimensionPixelSize(b.e.CircleIndicator_ci_height, -1);
        this.mIndicatorMargin = obtainStyledAttributes.getDimensionPixelSize(b.e.CircleIndicator_ci_margin, -1);
        this.dSF = obtainStyledAttributes.getResourceId(b.e.CircleIndicator_ci_animator, b.a.scale_with_alpha);
        this.dSG = obtainStyledAttributes.getResourceId(b.e.CircleIndicator_ci_animator_reverse, 0);
        this.dSH = obtainStyledAttributes.getResourceId(b.e.CircleIndicator_ci_drawable, b.c.white_radius);
        this.dSI = obtainStyledAttributes.getResourceId(b.e.CircleIndicator_ci_drawable_unselected, this.dSH);
        setOrientation(obtainStyledAttributes.getInt(b.e.CircleIndicator_ci_orientation, -1) == 1 ? 1 : 0);
        int i = obtainStyledAttributes.getInt(b.e.CircleIndicator_ci_gravity, -1);
        if (i < 0) {
            i = 17;
        }
        setGravity(i);
        obtainStyledAttributes.recycle();
    }

    public void I(int i, int i2, int i3) {
        a(i, i2, i3, b.a.scale_with_alpha, 0, b.c.white_radius, b.c.white_radius);
    }

    public void a(int i, int i2, int i3, @AnimatorRes int i4, @AnimatorRes int i5, @DrawableRes int i6, @DrawableRes int i7) {
        this.mIndicatorWidth = i;
        this.mIndicatorHeight = i2;
        this.mIndicatorMargin = i3;
        this.dSF = i4;
        this.dSG = i5;
        this.dSH = i6;
        this.dSI = i7;
        hJ(getContext());
    }

    private void hJ(Context context) {
        this.mIndicatorWidth = this.mIndicatorWidth < 0 ? dip2px(5.0f) : this.mIndicatorWidth;
        this.mIndicatorHeight = this.mIndicatorHeight < 0 ? dip2px(5.0f) : this.mIndicatorHeight;
        this.mIndicatorMargin = this.mIndicatorMargin < 0 ? dip2px(5.0f) : this.mIndicatorMargin;
        this.dSF = this.dSF == 0 ? b.a.scale_with_alpha : this.dSF;
        this.dSJ = hK(context);
        this.dSL = hK(context);
        this.dSL.setDuration(0L);
        this.dSK = hL(context);
        this.dSM = hL(context);
        this.dSM.setDuration(0L);
        this.dSH = this.dSH == 0 ? b.c.white_radius : this.dSH;
        this.dSI = this.dSI == 0 ? this.dSH : this.dSI;
    }

    private Animator hK(Context context) {
        return AnimatorInflater.loadAnimator(context, this.dSF);
    }

    private Animator hL(Context context) {
        if (this.dSG == 0) {
            Animator loadAnimator = AnimatorInflater.loadAnimator(context, this.dSF);
            loadAnimator.setInterpolator(new a());
            return loadAnimator;
        }
        return AnimatorInflater.loadAnimator(context, this.dSG);
    }

    public void setViewPager(ViewPager viewPager) {
        this.dSE = viewPager;
        if (this.dSE == null || this.dSE.getAdapter() == null) {
            return;
        }
        this.mLastPosition = -1;
        aRe();
        this.dSE.removeOnPageChangeListener(this.mInternalPageChangeListener);
        this.dSE.addOnPageChangeListener(this.mInternalPageChangeListener);
        this.mInternalPageChangeListener.onPageSelected(this.dSE.getCurrentItem());
    }

    public DataSetObserver getDataSetObserver() {
        return this.dSN;
    }

    @Deprecated
    public void setOnPageChangeListener(ViewPager.OnPageChangeListener onPageChangeListener) {
        if (this.dSE == null) {
            throw new NullPointerException("can not find Viewpager , setViewPager first");
        }
        this.dSE.removeOnPageChangeListener(onPageChangeListener);
        this.dSE.addOnPageChangeListener(onPageChangeListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aRe() {
        removeAllViews();
        int count = this.dSE.getAdapter().getCount();
        if (count <= 0) {
            return;
        }
        int currentItem = this.dSE.getCurrentItem();
        int orientation = getOrientation();
        for (int i = 0; i < count; i++) {
            if (currentItem == i) {
                a(orientation, this.dSH, this.dSL);
            } else {
                a(orientation, this.dSI, this.dSM);
            }
        }
    }

    private void a(int i, @DrawableRes int i2, Animator animator) {
        if (animator.isRunning()) {
            animator.end();
            animator.cancel();
        }
        View view = new View(getContext());
        view.setBackgroundResource(i2);
        addView(view, this.mIndicatorWidth, this.mIndicatorHeight);
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) view.getLayoutParams();
        if (i == 0) {
            layoutParams.leftMargin = this.mIndicatorMargin;
            layoutParams.rightMargin = this.mIndicatorMargin;
        } else {
            layoutParams.topMargin = this.mIndicatorMargin;
            layoutParams.bottomMargin = this.mIndicatorMargin;
        }
        view.setLayoutParams(layoutParams);
        animator.setTarget(view);
        animator.start();
    }

    private class a implements Interpolator {
        private a() {
        }

        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f) {
            return Math.abs(1.0f - f);
        }
    }

    public int dip2px(float f) {
        return (int) ((f * getResources().getDisplayMetrics().density) + 0.5f);
    }
}
