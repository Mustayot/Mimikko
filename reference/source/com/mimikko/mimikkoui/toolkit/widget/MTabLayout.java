package com.mimikko.mimikkoui.toolkit.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.DrawableRes;
import android.support.annotation.LayoutRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import android.support.annotation.StringRes;
import android.support.v4.util.Pools;
import android.support.v4.view.GravityCompat;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.PointerIconCompat;
import android.support.v4.view.ViewCompat;
import android.support.v4.view.ViewPager;
import android.support.v4.widget.TextViewCompat;
import android.support.v7.app.ActionBar;
import android.support.v7.appcompat.R;
import android.support.v7.content.res.AppCompatResources;
import android.support.v7.widget.AppCompatImageView;
import android.support.v7.widget.AppCompatTextView;
import android.support.v7.widget.TooltipCompat;
import android.text.Layout;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import def.bfp;
import def.bgn;
import def.bgo;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

@ViewPager.DecorView
/* loaded from: classes2.dex */
public class MTabLayout extends HorizontalScrollView {
    private static final int ANIMATION_DURATION = 300;
    static final int DEFAULT_GAP_TEXT_ICON = 8;
    private static final int DEFAULT_HEIGHT = 48;
    private static final int DEFAULT_HEIGHT_WITH_TEXT_ICON = 72;
    static final int FIXED_WRAP_GUTTER_MIN = 16;
    public static final int GRAVITY_CENTER = 1;
    public static final int GRAVITY_FILL = 0;
    private static final int INVALID_WIDTH = -1;
    public static final int MODE_FIXED = 1;
    public static final int MODE_SCROLLABLE = 0;
    private static final int TAB_MIN_WIDTH_MARGIN = 56;
    static final int cTQ = 24;
    private static final int cTR = 24;
    private static final Pools.Pool<f> cTS = new Pools.SynchronizedPool(16);
    ViewPager bYc;
    private f cTT;
    private final e cTU;
    int cTV;
    int cTW;
    int cTX;
    int cTY;
    int cTZ;
    ColorStateList cUa;
    float cUb;
    float cUc;
    final int cUd;
    int cUe;
    private final int cUf;
    private final int cUg;
    private int cUh;
    private int cUi;
    private int cUj;
    private int cUk;
    int cUl;
    private c cUm;
    private final ArrayList<c> cUn;
    private c cUo;
    private ValueAnimator cUp;
    private PagerAdapter cUq;
    private DataSetObserver cUr;
    private h cUs;
    private a cUt;
    private boolean cUu;
    private int cUv;
    private final Pools.Pool<i> cUw;
    int mMode;
    private final ArrayList<f> mTabs;

    @Retention(RetentionPolicy.SOURCE)
    @RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
    /* loaded from: classes.dex */
    public @interface b {
    }

    public interface c {
        void i(f fVar);

        void j(f fVar);

        void k(f fVar);
    }

    @Retention(RetentionPolicy.SOURCE)
    @RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
    /* loaded from: classes.dex */
    public @interface g {
    }

    public MTabLayout(Context context) {
        this(context, null);
    }

    public MTabLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MTabLayout(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.mTabs = new ArrayList<>();
        this.cUe = Integer.MAX_VALUE;
        this.cUn = new ArrayList<>();
        this.cUw = new Pools.SimplePool(12);
        bgo.checkAppCompatTheme(context);
        setHorizontalScrollBarEnabled(false);
        this.cTU = new e(context);
        super.addView(this.cTU, 0, new FrameLayout.LayoutParams(-2, -1));
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bfp.m.MTabLayout, i2, bfp.l.MTabLayoutStyle);
        this.cTU.setSelectedIndicatorHeight(obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabIndicatorHeight, 0));
        this.cTU.setSelectedIndicatorColor(obtainStyledAttributes.getColor(bfp.m.MTabLayout_mt_tabIndicatorColor, 0));
        this.cUj = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabIndicatorPadding, 0);
        this.cUk = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabIndicatorWidth, 0);
        int dimensionPixelSize = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabPadding, 0);
        this.cTY = dimensionPixelSize;
        this.cTX = dimensionPixelSize;
        this.cTW = dimensionPixelSize;
        this.cTV = dimensionPixelSize;
        this.cTV = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabPaddingStart, this.cTV);
        this.cTW = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabPaddingTop, this.cTW);
        this.cTX = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabPaddingEnd, this.cTX);
        this.cTY = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabPaddingBottom, this.cTY);
        this.cTZ = obtainStyledAttributes.getResourceId(bfp.m.MTabLayout_mt_tabTextAppearance, bfp.l.MTabTextAppearance);
        TypedArray obtainStyledAttributes2 = context.obtainStyledAttributes(this.cTZ, R.styleable.TextAppearance);
        try {
            this.cUb = obtainStyledAttributes2.getDimensionPixelSize(R.styleable.TextAppearance_android_textSize, 0);
            this.cUa = obtainStyledAttributes2.getColorStateList(R.styleable.TextAppearance_android_textColor);
            obtainStyledAttributes2.recycle();
            if (obtainStyledAttributes.hasValue(bfp.m.MTabLayout_mt_tabTextSize)) {
                this.cUb = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabTextSize, 0);
            }
            if (obtainStyledAttributes.hasValue(bfp.m.MTabLayout_mt_tabTextColor)) {
                this.cUa = obtainStyledAttributes.getColorStateList(bfp.m.MTabLayout_mt_tabTextColor);
            }
            if (obtainStyledAttributes.hasValue(bfp.m.MTabLayout_mt_tabSelectedTextColor)) {
                this.cUa = createColorStateList(this.cUa.getDefaultColor(), obtainStyledAttributes.getColor(bfp.m.MTabLayout_mt_tabSelectedTextColor, 0));
            }
            this.cUf = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabMinWidth, -1);
            this.cUg = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabMaxWidth, -1);
            this.cUd = obtainStyledAttributes.getResourceId(bfp.m.MTabLayout_mt_tabBackground, 0);
            this.cUi = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabContentStart, 0);
            this.mMode = obtainStyledAttributes.getInt(bfp.m.MTabLayout_mt_tabMode, 1);
            this.cUl = obtainStyledAttributes.getInt(bfp.m.MTabLayout_mt_tabGravity, 0);
            getResources();
            this.cUc = obtainStyledAttributes.getDimension(bfp.m.MTabLayout_mt_tabTextMultiLineSize, this.cUc);
            this.cUh = obtainStyledAttributes.getDimensionPixelSize(bfp.m.MTabLayout_mt_tabScrollableTabMinWidth, this.cUh);
            this.cUv = obtainStyledAttributes.getDimensionPixelOffset(bfp.m.MTabLayout_mt_tabMinHeight, dpToPx(48));
            obtainStyledAttributes.recycle();
            applyModeAndGravity();
        } catch (Throwable th) {
            obtainStyledAttributes2.recycle();
            throw th;
        }
    }

    public void setSelectedTabIndicatorColor(@ColorInt int i2) {
        this.cTU.setSelectedIndicatorColor(i2);
    }

    public void setSelectedTabIndicatorHeight(int i2) {
        this.cTU.setSelectedIndicatorHeight(i2);
    }

    public void setScrollPosition(int i2, float f2, boolean z) {
        setScrollPosition(i2, f2, z, true);
    }

    void setScrollPosition(int i2, float f2, boolean z, boolean z2) {
        int round = Math.round(i2 + f2);
        if (round < 0 || round >= this.cTU.getChildCount()) {
            return;
        }
        if (z2) {
            this.cTU.setIndicatorPositionFromTabPosition(i2, f2);
        }
        if (this.cUp != null && this.cUp.isRunning()) {
            this.cUp.cancel();
        }
        scrollTo(calculateScrollXForTab(i2, f2), 0);
        if (z) {
            setSelectedTabView(round);
        }
    }

    private float getScrollPosition() {
        return this.cTU.getIndicatorPosition();
    }

    public void a(@NonNull f fVar) {
        a(fVar, this.mTabs.isEmpty());
    }

    public void a(@NonNull f fVar, int i2) {
        a(fVar, i2, this.mTabs.isEmpty());
    }

    public void a(@NonNull f fVar, boolean z) {
        a(fVar, this.mTabs.size(), z);
    }

    public void a(@NonNull f fVar, int i2, boolean z) {
        if (fVar.cUJ != this) {
            throw new IllegalArgumentException("Tab belongs to a different MTabLayout.");
        }
        b(fVar, i2);
        d(fVar);
        if (z) {
            fVar.select();
        }
    }

    private void a(@NonNull MTabItem mTabItem) {
        f aul = aul();
        if (mTabItem.mText != null) {
            aul.q(mTabItem.mText);
        }
        if (mTabItem.mIcon != null) {
            aul.F(mTabItem.mIcon);
        }
        if (mTabItem.cTP != 0) {
            aul.nZ(mTabItem.cTP);
        }
        if (!TextUtils.isEmpty(mTabItem.getContentDescription())) {
            aul.r(mTabItem.getContentDescription());
        }
        a(aul);
    }

    @Deprecated
    public void setOnTabSelectedListener(@Nullable c cVar) {
        if (this.cUm != null) {
            b(this.cUm);
        }
        this.cUm = cVar;
        if (cVar != null) {
            a(cVar);
        }
    }

    public void a(@NonNull c cVar) {
        if (this.cUn.contains(cVar)) {
            return;
        }
        this.cUn.add(cVar);
    }

    public void b(@NonNull c cVar) {
        this.cUn.remove(cVar);
    }

    public void clearOnTabSelectedListeners() {
        this.cUn.clear();
    }

    @NonNull
    public f aul() {
        f acquire = cTS.acquire();
        if (acquire == null) {
            acquire = new f();
        }
        acquire.cUJ = this;
        acquire.cUK = c(acquire);
        return acquire;
    }

    public int getTabCount() {
        return this.mTabs.size();
    }

    @Nullable
    public f nY(int i2) {
        if (i2 < 0 || i2 >= getTabCount()) {
            return null;
        }
        return this.mTabs.get(i2);
    }

    public int getSelectedTabPosition() {
        if (this.cTT != null) {
            return this.cTT.getPosition();
        }
        return -1;
    }

    public void b(f fVar) {
        if (fVar.cUJ != this) {
            throw new IllegalArgumentException("Tab does not belong to this MTabLayout.");
        }
        removeTabAt(fVar.getPosition());
    }

    public void removeTabAt(int i2) {
        int position = this.cTT != null ? this.cTT.getPosition() : 0;
        removeTabViewAt(i2);
        f remove = this.mTabs.remove(i2);
        if (remove != null) {
            remove.reset();
            cTS.release(remove);
        }
        int size = this.mTabs.size();
        for (int i3 = i2; i3 < size; i3++) {
            this.mTabs.get(i3).setPosition(i3);
        }
        if (position == i2) {
            e(this.mTabs.isEmpty() ? null : this.mTabs.get(Math.max(0, i2 - 1)));
        }
    }

    public void removeAllTabs() {
        for (int childCount = this.cTU.getChildCount() - 1; childCount >= 0; childCount--) {
            removeTabViewAt(childCount);
        }
        Iterator<f> it = this.mTabs.iterator();
        while (it.hasNext()) {
            f next = it.next();
            it.remove();
            next.reset();
            cTS.release(next);
        }
        this.cTT = null;
    }

    public void setTabMode(int i2) {
        if (i2 != this.mMode) {
            this.mMode = i2;
            applyModeAndGravity();
        }
    }

    public int getTabMode() {
        return this.mMode;
    }

    public void setTabGravity(int i2) {
        if (this.cUl != i2) {
            this.cUl = i2;
            applyModeAndGravity();
        }
    }

    public int getTabGravity() {
        return this.cUl;
    }

    public void setTabTextColors(@Nullable ColorStateList colorStateList) {
        if (this.cUa != colorStateList) {
            this.cUa = colorStateList;
            updateAllTabs();
        }
    }

    @Nullable
    public ColorStateList getTabTextColors() {
        return this.cUa;
    }

    public void setTabTextColors(int i2, int i3) {
        setTabTextColors(createColorStateList(i2, i3));
    }

    public void setupWithViewPager(@Nullable ViewPager viewPager) {
        setupWithViewPager(viewPager, true);
    }

    public void setupWithViewPager(@Nullable ViewPager viewPager, boolean z) {
        setupWithViewPager(viewPager, z, false);
    }

    private void setupWithViewPager(@Nullable ViewPager viewPager, boolean z, boolean z2) {
        if (this.bYc != null) {
            if (this.cUs != null) {
                this.bYc.removeOnPageChangeListener(this.cUs);
            }
            if (this.cUt != null) {
                this.bYc.removeOnAdapterChangeListener(this.cUt);
            }
        }
        if (this.cUo != null) {
            b(this.cUo);
            this.cUo = null;
        }
        if (viewPager != null) {
            this.bYc = viewPager;
            if (this.cUs == null) {
                this.cUs = new h(this);
            }
            this.cUs.reset();
            viewPager.addOnPageChangeListener(this.cUs);
            this.cUo = new j(viewPager);
            a(this.cUo);
            PagerAdapter adapter = viewPager.getAdapter();
            if (adapter != null) {
                setPagerAdapter(adapter, z);
            }
            if (this.cUt == null) {
                this.cUt = new a();
            }
            this.cUt.setAutoRefresh(z);
            viewPager.addOnAdapterChangeListener(this.cUt);
            setScrollPosition(viewPager.getCurrentItem(), 0.0f, true);
        } else {
            this.bYc = null;
            setPagerAdapter(null, false);
        }
        this.cUu = z2;
    }

    @Deprecated
    public void setTabsFromPagerAdapter(@Nullable PagerAdapter pagerAdapter) {
        setPagerAdapter(pagerAdapter, false);
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return getTabScrollRange() > 0;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.bYc == null) {
            ViewParent parent = getParent();
            if (parent instanceof ViewPager) {
                setupWithViewPager((ViewPager) parent, true, true);
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.cUu) {
            setupWithViewPager(null);
            this.cUu = false;
        }
    }

    private int getTabScrollRange() {
        return Math.max(0, ((this.cTU.getWidth() - getWidth()) - getPaddingLeft()) - getPaddingRight());
    }

    void setPagerAdapter(@Nullable PagerAdapter pagerAdapter, boolean z) {
        if (this.cUq != null && this.cUr != null) {
            this.cUq.unregisterDataSetObserver(this.cUr);
        }
        this.cUq = pagerAdapter;
        if (z && pagerAdapter != null) {
            if (this.cUr == null) {
                this.cUr = new d();
            }
            pagerAdapter.registerDataSetObserver(this.cUr);
        }
        populateFromPagerAdapter();
    }

    void populateFromPagerAdapter() {
        int currentItem;
        removeAllTabs();
        if (this.cUq != null) {
            int count = this.cUq.getCount();
            for (int i2 = 0; i2 < count; i2++) {
                a(aul().q(this.cUq.getPageTitle(i2)), false);
            }
            if (this.bYc == null || count <= 0 || (currentItem = this.bYc.getCurrentItem()) == getSelectedTabPosition() || currentItem >= getTabCount()) {
                return;
            }
            e(nY(currentItem));
        }
    }

    private void updateAllTabs() {
        int size = this.mTabs.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.mTabs.get(i2).updateView();
        }
    }

    private i c(@NonNull f fVar) {
        i acquire = this.cUw != null ? this.cUw.acquire() : null;
        if (acquire == null) {
            acquire = new i(getContext());
        }
        acquire.l(fVar);
        acquire.setFocusable(true);
        acquire.setMinimumWidth(getTabMinWidth());
        return acquire;
    }

    private void b(f fVar, int i2) {
        fVar.setPosition(i2);
        this.mTabs.add(i2, fVar);
        int size = this.mTabs.size();
        while (true) {
            i2++;
            if (i2 >= size) {
                return;
            } else {
                this.mTabs.get(i2).setPosition(i2);
            }
        }
    }

    private void d(f fVar) {
        this.cTU.addView(fVar.cUK, fVar.getPosition(), createLayoutParamsForTabs());
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public void addView(View view) {
        addViewInternal(view);
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public void addView(View view, int i2) {
        addViewInternal(view);
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup, android.view.ViewManager
    public void addView(View view, ViewGroup.LayoutParams layoutParams) {
        addViewInternal(view);
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public void addView(View view, int i2, ViewGroup.LayoutParams layoutParams) {
        addViewInternal(view);
    }

    private void addViewInternal(View view) {
        if (view instanceof MTabItem) {
            a((MTabItem) view);
            return;
        }
        throw new IllegalArgumentException("Only TabItem instances can be added to MTabLayout");
    }

    private LinearLayout.LayoutParams createLayoutParamsForTabs() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -1);
        updateTabViewLayoutParams(layoutParams);
        return layoutParams;
    }

    private void updateTabViewLayoutParams(LinearLayout.LayoutParams layoutParams) {
        if (this.mMode == 1 && this.cUl == 0) {
            layoutParams.width = 0;
            layoutParams.weight = 1.0f;
        } else {
            layoutParams.width = -2;
            layoutParams.weight = 0.0f;
        }
    }

    int dpToPx(int i2) {
        return Math.round(getResources().getDisplayMetrics().density * i2);
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0063, code lost:
    
        if (r1.getMeasuredWidth() != getMeasuredWidth()) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0065, code lost:
    
        r6 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x006f, code lost:
    
        if (r1.getMeasuredWidth() < getMeasuredWidth()) goto L22;
     */
    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void onMeasure(int i2, int i3) {
        int defaultHeight = getDefaultHeight() + getPaddingTop() + getPaddingBottom();
        int mode = View.MeasureSpec.getMode(i3);
        if (mode == Integer.MIN_VALUE) {
            i3 = View.MeasureSpec.makeMeasureSpec(Math.min(defaultHeight, View.MeasureSpec.getSize(i3)), 1073741824);
        } else if (mode == 0) {
            i3 = View.MeasureSpec.makeMeasureSpec(defaultHeight, 1073741824);
        }
        int size = View.MeasureSpec.getSize(i2);
        if (View.MeasureSpec.getMode(i2) != 0) {
            this.cUe = this.cUg > 0 ? this.cUg : size - dpToPx(56);
        }
        super.onMeasure(i2, i3);
        if (getChildCount() == 1) {
            boolean z = false;
            View childAt = getChildAt(0);
            switch (this.mMode) {
            }
            if (z) {
                childAt.measure(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), getChildMeasureSpec(i3, getPaddingTop() + getPaddingBottom(), childAt.getLayoutParams().height));
            }
        }
    }

    private void removeTabViewAt(int i2) {
        i iVar = (i) this.cTU.getChildAt(i2);
        this.cTU.removeViewAt(i2);
        if (iVar != null) {
            iVar.reset();
            this.cUw.release(iVar);
        }
        requestLayout();
    }

    private void animateToTab(int i2) {
        if (i2 == -1) {
            return;
        }
        if (getWindowToken() == null || !ViewCompat.isLaidOut(this) || this.cTU.childrenNeedLayout()) {
            setScrollPosition(i2, 0.0f, true);
            return;
        }
        int scrollX = getScrollX();
        int calculateScrollXForTab = calculateScrollXForTab(i2, 0.0f);
        if (scrollX != calculateScrollXForTab) {
            ensureScrollAnimator();
            this.cUp.setIntValues(scrollX, calculateScrollXForTab);
            this.cUp.start();
        }
        this.cTU.animateIndicatorToPosition(i2, 300);
    }

    private void ensureScrollAnimator() {
        if (this.cUp == null) {
            this.cUp = new ValueAnimator();
            this.cUp.setInterpolator(bgn.cSQ);
            this.cUp.setDuration(300L);
            this.cUp.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.MTabLayout.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    MTabLayout.this.scrollTo(((Integer) valueAnimator.getAnimatedValue()).intValue(), 0);
                }
            });
        }
    }

    void setScrollAnimatorListener(Animator.AnimatorListener animatorListener) {
        ensureScrollAnimator();
        this.cUp.addListener(animatorListener);
    }

    private void setSelectedTabView(int i2) {
        int childCount = this.cTU.getChildCount();
        if (i2 < childCount) {
            int i3 = 0;
            while (i3 < childCount) {
                this.cTU.getChildAt(i3).setSelected(i3 == i2);
                i3++;
            }
        }
    }

    void e(f fVar) {
        b(fVar, true);
    }

    void b(f fVar, boolean z) {
        f fVar2 = this.cTT;
        if (fVar2 == fVar) {
            if (fVar2 != null) {
                h(fVar);
                animateToTab(fVar.getPosition());
                return;
            }
            return;
        }
        int position = fVar != null ? fVar.getPosition() : -1;
        if (z) {
            if ((fVar2 == null || fVar2.getPosition() == -1) && position != -1) {
                setScrollPosition(position, 0.0f, true);
            } else {
                animateToTab(position);
            }
            if (position != -1) {
                setSelectedTabView(position);
            }
        }
        if (fVar2 != null) {
            g(fVar2);
        }
        this.cTT = fVar;
        if (fVar != null) {
            f(fVar);
        }
    }

    private void f(@NonNull f fVar) {
        for (int size = this.cUn.size() - 1; size >= 0; size--) {
            this.cUn.get(size).i(fVar);
        }
    }

    private void g(@NonNull f fVar) {
        for (int size = this.cUn.size() - 1; size >= 0; size--) {
            this.cUn.get(size).j(fVar);
        }
    }

    private void h(@NonNull f fVar) {
        for (int size = this.cUn.size() - 1; size >= 0; size--) {
            this.cUn.get(size).k(fVar);
        }
    }

    private int calculateScrollXForTab(int i2, float f2) {
        if (this.mMode != 0) {
            return 0;
        }
        View childAt = this.cTU.getChildAt(i2);
        int i3 = i2 + 1;
        View childAt2 = i3 < this.cTU.getChildCount() ? this.cTU.getChildAt(i3) : null;
        int width = childAt != null ? childAt.getWidth() : 0;
        int width2 = childAt2 != null ? childAt2.getWidth() : 0;
        int left = (childAt.getLeft() + (width / 2)) - (getWidth() / 2);
        int i4 = (int) ((width + width2) * 0.5f * f2);
        return ViewCompat.getLayoutDirection(this) == 0 ? left + i4 : left - i4;
    }

    private void applyModeAndGravity() {
        ViewCompat.setPaddingRelative(this.cTU, this.mMode == 0 ? Math.max(0, this.cUi - this.cTV) : 0, 0, 0, 0);
        switch (this.mMode) {
            case 0:
                this.cTU.setGravity(GravityCompat.START);
                break;
            case 1:
                this.cTU.setGravity(1);
                break;
        }
        updateTabViews(true);
    }

    void updateTabViews(boolean z) {
        for (int i2 = 0; i2 < this.cTU.getChildCount(); i2++) {
            View childAt = this.cTU.getChildAt(i2);
            childAt.setMinimumWidth(getTabMinWidth());
            updateTabViewLayoutParams((LinearLayout.LayoutParams) childAt.getLayoutParams());
            if (z) {
                childAt.requestLayout();
            }
        }
    }

    public static final class f {
        public static final int INVALID_POSITION = -1;
        MTabLayout cUJ;
        i cUK;
        private CharSequence mContentDesc;
        private View mCustomView;
        private Drawable mIcon;
        private int mPosition = -1;
        private Object mTag;
        private CharSequence mText;

        f() {
        }

        @Nullable
        public Object getTag() {
            return this.mTag;
        }

        @NonNull
        public f aP(@Nullable Object obj) {
            this.mTag = obj;
            return this;
        }

        @Nullable
        public View getCustomView() {
            return this.mCustomView;
        }

        @NonNull
        public f cc(@Nullable View view) {
            this.mCustomView = view;
            updateView();
            return this;
        }

        @NonNull
        public f nZ(@LayoutRes int i) {
            return cc(LayoutInflater.from(this.cUK.getContext()).inflate(i, (ViewGroup) this.cUK, false));
        }

        @Nullable
        public Drawable getIcon() {
            return this.mIcon;
        }

        public int getPosition() {
            return this.mPosition;
        }

        void setPosition(int i) {
            this.mPosition = i;
        }

        @Nullable
        public CharSequence getText() {
            return this.mText;
        }

        @NonNull
        public f F(@Nullable Drawable drawable) {
            this.mIcon = drawable;
            updateView();
            return this;
        }

        @NonNull
        public f oa(@DrawableRes int i) {
            if (this.cUJ == null) {
                throw new IllegalArgumentException("Tab not attached to a MTabLayout");
            }
            return F(AppCompatResources.getDrawable(this.cUJ.getContext(), i));
        }

        @NonNull
        public f q(@Nullable CharSequence charSequence) {
            this.mText = charSequence;
            updateView();
            return this;
        }

        @NonNull
        public f ob(@StringRes int i) {
            if (this.cUJ == null) {
                throw new IllegalArgumentException("Tab not attached to a MTabLayout");
            }
            return q(this.cUJ.getResources().getText(i));
        }

        public void select() {
            if (this.cUJ == null) {
                throw new IllegalArgumentException("Tab not attached to a MTabLayout");
            }
            this.cUJ.e(this);
        }

        public boolean isSelected() {
            if (this.cUJ != null) {
                return this.cUJ.getSelectedTabPosition() == this.mPosition;
            }
            throw new IllegalArgumentException("Tab not attached to a MTabLayout");
        }

        @NonNull
        public f oc(@StringRes int i) {
            if (this.cUJ == null) {
                throw new IllegalArgumentException("Tab not attached to a MTabLayout");
            }
            return r(this.cUJ.getResources().getText(i));
        }

        @NonNull
        public f r(@Nullable CharSequence charSequence) {
            this.mContentDesc = charSequence;
            updateView();
            return this;
        }

        @Nullable
        public CharSequence getContentDescription() {
            return this.mContentDesc;
        }

        void updateView() {
            if (this.cUK != null) {
                this.cUK.update();
            }
        }

        void reset() {
            this.cUJ = null;
            this.cUK = null;
            this.mTag = null;
            this.mIcon = null;
            this.mText = null;
            this.mContentDesc = null;
            this.mPosition = -1;
            this.mCustomView = null;
        }
    }

    class i extends LinearLayout {
        private f cUN;
        private TextView cUO;
        private ImageView cUP;
        private int cUQ;
        private View mCustomView;
        private ImageView mIconView;
        private TextView mTextView;

        public i(Context context) {
            super(context);
            this.cUQ = 2;
            if (MTabLayout.this.cUd != 0) {
                ViewCompat.setBackground(this, AppCompatResources.getDrawable(context, MTabLayout.this.cUd));
            }
            ViewCompat.setPaddingRelative(this, MTabLayout.this.cTV, MTabLayout.this.cTW, MTabLayout.this.cTX, MTabLayout.this.cTY);
            setGravity(17);
            setOrientation(1);
            setClickable(true);
            ViewCompat.setPointerIcon(this, PointerIconCompat.getSystemIcon(getContext(), 1002));
        }

        @Override // android.view.View
        public boolean performClick() {
            boolean performClick = super.performClick();
            if (this.cUN == null) {
                return performClick;
            }
            if (!performClick) {
                playSoundEffect(0);
            }
            this.cUN.select();
            return true;
        }

        @Override // android.view.View
        public void setSelected(boolean z) {
            boolean z2 = isSelected() != z;
            super.setSelected(z);
            if (z2 && z && Build.VERSION.SDK_INT < 16) {
                sendAccessibilityEvent(4);
            }
            if (this.mTextView != null) {
                this.mTextView.setSelected(z);
            }
            if (this.mIconView != null) {
                this.mIconView.setSelected(z);
            }
            if (this.mCustomView != null) {
                this.mCustomView.setSelected(z);
            }
        }

        @Override // android.view.View
        public void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
            super.onInitializeAccessibilityEvent(accessibilityEvent);
            accessibilityEvent.setClassName(ActionBar.Tab.class.getName());
        }

        @Override // android.view.View
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            accessibilityNodeInfo.setClassName(ActionBar.Tab.class.getName());
        }

        @Override // android.widget.LinearLayout, android.view.View
        public void onMeasure(int i, int i2) {
            Layout layout;
            int size = View.MeasureSpec.getSize(i);
            int mode = View.MeasureSpec.getMode(i);
            int tabMaxWidth = MTabLayout.this.getTabMaxWidth();
            if (tabMaxWidth > 0 && (mode == 0 || size > tabMaxWidth)) {
                i = View.MeasureSpec.makeMeasureSpec(MTabLayout.this.cUe, Integer.MIN_VALUE);
            }
            super.onMeasure(i, i2);
            if (this.mTextView != null) {
                getResources();
                float f = MTabLayout.this.cUb;
                int i3 = this.cUQ;
                boolean z = true;
                if (this.mIconView != null && this.mIconView.getVisibility() == 0) {
                    i3 = 1;
                } else if (this.mTextView != null && this.mTextView.getLineCount() > 1) {
                    f = MTabLayout.this.cUc;
                }
                float textSize = this.mTextView.getTextSize();
                int lineCount = this.mTextView.getLineCount();
                int maxLines = TextViewCompat.getMaxLines(this.mTextView);
                if (f != textSize || (maxLines >= 0 && i3 != maxLines)) {
                    if (MTabLayout.this.mMode == 1 && f > textSize && lineCount == 1 && ((layout = this.mTextView.getLayout()) == null || approximateLineWidth(layout, 0, f) > (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight())) {
                        z = false;
                    }
                    if (z) {
                        this.mTextView.setTextSize(0, f);
                        this.mTextView.setMaxLines(i3);
                        super.onMeasure(i, i2);
                    }
                }
            }
        }

        void l(@Nullable f fVar) {
            if (fVar != this.cUN) {
                this.cUN = fVar;
                update();
            }
        }

        void reset() {
            l(null);
            setSelected(false);
        }

        final void update() {
            f fVar = this.cUN;
            View customView = fVar != null ? fVar.getCustomView() : null;
            if (customView != null) {
                ViewParent parent = customView.getParent();
                if (parent != this) {
                    if (parent != null) {
                        ((ViewGroup) parent).removeView(customView);
                    }
                    addView(customView);
                }
                this.mCustomView = customView;
                if (this.mTextView != null) {
                    this.mTextView.setVisibility(8);
                }
                if (this.mIconView != null) {
                    this.mIconView.setVisibility(8);
                    this.mIconView.setImageDrawable(null);
                }
                this.cUO = (TextView) customView.findViewById(android.R.id.text1);
                if (this.cUO != null) {
                    this.cUQ = TextViewCompat.getMaxLines(this.cUO);
                }
                this.cUP = (ImageView) customView.findViewById(android.R.id.icon);
            } else {
                if (this.mCustomView != null) {
                    removeView(this.mCustomView);
                    this.mCustomView = null;
                }
                this.cUO = null;
                this.cUP = null;
            }
            if (this.mCustomView == null) {
                if (this.mIconView == null) {
                    AppCompatImageView appCompatImageView = new AppCompatImageView(getContext());
                    int dpToPx = MTabLayout.this.dpToPx(24);
                    addView(appCompatImageView, 0, new LinearLayout.LayoutParams(dpToPx, dpToPx));
                    this.mIconView = appCompatImageView;
                }
                if (this.mTextView == null) {
                    AppCompatTextView appCompatTextView = new AppCompatTextView(getContext());
                    appCompatTextView.setEllipsize(TextUtils.TruncateAt.END);
                    appCompatTextView.setMaxLines(2);
                    appCompatTextView.setGravity(1);
                    addView(appCompatTextView, new LinearLayout.LayoutParams(-2, -2));
                    this.mTextView = appCompatTextView;
                    this.cUQ = TextViewCompat.getMaxLines(this.mTextView);
                }
                TextViewCompat.setTextAppearance(this.mTextView, MTabLayout.this.cTZ);
                if (MTabLayout.this.cUa != null) {
                    this.mTextView.setTextColor(MTabLayout.this.cUa);
                }
                updateTextAndIcon(this.mTextView, this.mIconView);
            } else if (this.cUO != null || this.cUP != null) {
                updateTextAndIcon(this.cUO, this.cUP);
            }
            setSelected(fVar != null && fVar.isSelected());
        }

        private void updateTextAndIcon(@Nullable TextView textView, @Nullable ImageView imageView) {
            Drawable icon = this.cUN != null ? this.cUN.getIcon() : null;
            CharSequence text = this.cUN != null ? this.cUN.getText() : null;
            CharSequence contentDescription = this.cUN != null ? this.cUN.getContentDescription() : null;
            int i = 0;
            if (imageView != null) {
                if (icon != null) {
                    imageView.setImageDrawable(icon);
                    imageView.setVisibility(0);
                    setVisibility(0);
                } else {
                    imageView.setVisibility(8);
                    imageView.setImageDrawable(null);
                }
                imageView.setContentDescription(contentDescription);
            }
            boolean z = !TextUtils.isEmpty(text);
            if (textView != null) {
                if (z) {
                    textView.setText(text);
                    textView.setVisibility(0);
                    setVisibility(0);
                } else {
                    textView.setVisibility(8);
                    textView.setText((CharSequence) null);
                }
                textView.setContentDescription(contentDescription);
            }
            if (imageView != null) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) imageView.getLayoutParams();
                if (z && imageView.getVisibility() == 0) {
                    i = MTabLayout.this.dpToPx(8);
                }
                if (i != marginLayoutParams.bottomMargin) {
                    marginLayoutParams.bottomMargin = i;
                    imageView.requestLayout();
                }
            }
            TooltipCompat.setTooltipText(this, z ? null : contentDescription);
        }

        public f aum() {
            return this.cUN;
        }

        private float approximateLineWidth(Layout layout, int i, float f) {
            return layout.getLineWidth(i) * (f / layout.getPaint().getTextSize());
        }
    }

    private class e extends LinearLayout {
        private RectF abj;
        private final Paint cUA;
        int cUB;
        float cUC;
        private int cUD;
        private int cUE;
        private ValueAnimator cUF;
        private int cUz;
        private int mLayoutDirection;

        e(Context context) {
            super(context);
            this.abj = new RectF();
            this.cUB = -1;
            this.mLayoutDirection = -1;
            this.cUD = -1;
            this.cUE = -1;
            setWillNotDraw(false);
            this.cUA = new Paint();
            this.cUA.setAntiAlias(true);
        }

        void setSelectedIndicatorColor(int i) {
            if (this.cUA.getColor() != i) {
                this.cUA.setColor(i);
                ViewCompat.postInvalidateOnAnimation(this);
            }
        }

        void setSelectedIndicatorHeight(int i) {
            if (this.cUz != i) {
                this.cUz = i;
                ViewCompat.postInvalidateOnAnimation(this);
            }
        }

        boolean childrenNeedLayout() {
            int childCount = getChildCount();
            for (int i = 0; i < childCount; i++) {
                if (getChildAt(i).getWidth() <= 0) {
                    return true;
                }
            }
            return false;
        }

        void setIndicatorPositionFromTabPosition(int i, float f) {
            if (this.cUF != null && this.cUF.isRunning()) {
                this.cUF.cancel();
            }
            this.cUB = i;
            this.cUC = f;
            updateIndicatorPosition();
        }

        float getIndicatorPosition() {
            return this.cUB + this.cUC;
        }

        @Override // android.widget.LinearLayout, android.view.View
        public void onRtlPropertiesChanged(int i) {
            super.onRtlPropertiesChanged(i);
            if (Build.VERSION.SDK_INT >= 23 || this.mLayoutDirection == i) {
                return;
            }
            requestLayout();
            this.mLayoutDirection = i;
        }

        @Override // android.widget.LinearLayout, android.view.View
        protected void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            if (View.MeasureSpec.getMode(i) != 1073741824) {
                return;
            }
            boolean z = true;
            if (MTabLayout.this.mMode == 1 && MTabLayout.this.cUl == 1) {
                int childCount = getChildCount();
                int i3 = 0;
                for (int i4 = 0; i4 < childCount; i4++) {
                    View childAt = getChildAt(i4);
                    if (childAt.getVisibility() == 0) {
                        i3 = Math.max(i3, childAt.getMeasuredWidth());
                    }
                }
                if (i3 <= 0) {
                    return;
                }
                if (i3 * childCount <= getMeasuredWidth() - (MTabLayout.this.dpToPx(16) * 2)) {
                    boolean z2 = false;
                    for (int i5 = 0; i5 < childCount; i5++) {
                        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) getChildAt(i5).getLayoutParams();
                        if (layoutParams.width != i3 || layoutParams.weight != 0.0f) {
                            layoutParams.width = i3;
                            layoutParams.weight = 0.0f;
                            z2 = true;
                        }
                    }
                    z = z2;
                } else {
                    MTabLayout.this.cUl = 0;
                    MTabLayout.this.updateTabViews(false);
                }
                if (z) {
                    super.onMeasure(i, i2);
                }
            }
        }

        @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            super.onLayout(z, i, i2, i3, i4);
            if (this.cUF != null && this.cUF.isRunning()) {
                this.cUF.cancel();
                animateIndicatorToPosition(this.cUB, Math.round((1.0f - this.cUF.getAnimatedFraction()) * this.cUF.getDuration()));
                return;
            }
            updateIndicatorPosition();
        }

        private void updateIndicatorPosition() {
            int i;
            int i2;
            View childAt = getChildAt(this.cUB);
            if (childAt == null || childAt.getWidth() <= 0) {
                i = -1;
                i2 = -1;
            } else {
                i = childAt.getLeft();
                i2 = childAt.getRight();
                if (this.cUC > 0.0f && this.cUB < getChildCount() - 1) {
                    View childAt2 = getChildAt(this.cUB + 1);
                    i = (int) ((this.cUC * childAt2.getLeft()) + ((1.0f - this.cUC) * i));
                    i2 = (int) ((this.cUC * childAt2.getRight()) + ((1.0f - this.cUC) * i2));
                }
            }
            setIndicatorPosition(i, i2);
        }

        void setIndicatorPosition(int i, int i2) {
            if (i == this.cUD && i2 == this.cUE) {
                return;
            }
            this.cUD = i;
            this.cUE = i2;
            ViewCompat.postInvalidateOnAnimation(this);
        }

        void animateIndicatorToPosition(final int i, int i2) {
            int i3;
            int i4;
            final int i5;
            final int i6;
            if (this.cUF != null && this.cUF.isRunning()) {
                this.cUF.cancel();
            }
            boolean z = ViewCompat.getLayoutDirection(this) == 1;
            View childAt = getChildAt(i);
            if (childAt == null) {
                updateIndicatorPosition();
                return;
            }
            final int left = childAt.getLeft();
            final int right = childAt.getRight();
            if (Math.abs(i - this.cUB) <= 1) {
                i5 = this.cUD;
                i6 = this.cUE;
            } else {
                int dpToPx = MTabLayout.this.dpToPx(24);
                if (i < this.cUB) {
                    if (z) {
                        i3 = left - dpToPx;
                        i5 = i3;
                    } else {
                        i4 = dpToPx + right;
                        i5 = i4;
                    }
                } else if (z) {
                    i4 = dpToPx + right;
                    i5 = i4;
                } else {
                    i3 = left - dpToPx;
                    i5 = i3;
                }
                i6 = i5;
            }
            if (i5 == left && i6 == right) {
                return;
            }
            ValueAnimator valueAnimator = new ValueAnimator();
            this.cUF = valueAnimator;
            valueAnimator.setInterpolator(bgn.cSQ);
            valueAnimator.setDuration(i2);
            valueAnimator.setFloatValues(0.0f, 1.0f);
            valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.MTabLayout.e.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    float animatedFraction = valueAnimator2.getAnimatedFraction();
                    e.this.setIndicatorPosition(bgn.lerp(i5, left, animatedFraction), bgn.lerp(i6, right, animatedFraction));
                }
            });
            valueAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.toolkit.widget.MTabLayout.e.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    e.this.cUB = i;
                    e.this.cUC = 0.0f;
                }
            });
            valueAnimator.start();
        }

        @Override // android.view.View
        public void draw(Canvas canvas) {
            super.draw(canvas);
            if (this.cUD < 0 || this.cUE <= this.cUD) {
                return;
            }
            int i = MTabLayout.this.cUj;
            if (MTabLayout.this.cUk > 0 && this.cUE - this.cUD > MTabLayout.this.cUk) {
                i = ((this.cUE - this.cUD) - MTabLayout.this.cUk) / 2;
            }
            int i2 = this.cUz / 2;
            this.abj.set(this.cUD + i, getHeight() - this.cUz, this.cUE - i, getHeight());
            float f = i2;
            canvas.drawRoundRect(this.abj, f, f, this.cUA);
        }
    }

    private static ColorStateList createColorStateList(int i2, int i3) {
        return new ColorStateList(new int[][]{SELECTED_STATE_SET, EMPTY_STATE_SET}, new int[]{i3, i2});
    }

    private int getDefaultHeight() {
        int size = this.mTabs.size();
        boolean z = false;
        int i2 = 0;
        while (true) {
            if (i2 < size) {
                f fVar = this.mTabs.get(i2);
                if (fVar != null && fVar.getIcon() != null && !TextUtils.isEmpty(fVar.getText())) {
                    z = true;
                    break;
                }
                i2++;
            } else {
                break;
            }
        }
        return z ? dpToPx(72) : this.cUv;
    }

    private int getTabMinWidth() {
        if (this.cUf != -1) {
            return this.cUf;
        }
        if (this.mMode == 0) {
            return this.cUh;
        }
        return 0;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public FrameLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return generateDefaultLayoutParams();
    }

    int getTabMaxWidth() {
        return this.cUe;
    }

    public static class h implements ViewPager.OnPageChangeListener {
        private final WeakReference<MTabLayout> cUL;
        private int cUM;
        private int mScrollState;

        public h(MTabLayout mTabLayout) {
            this.cUL = new WeakReference<>(mTabLayout);
        }

        @Override // android.support.v4.view.ViewPager.OnPageChangeListener
        public void onPageScrollStateChanged(int i) {
            this.cUM = this.mScrollState;
            this.mScrollState = i;
        }

        @Override // android.support.v4.view.ViewPager.OnPageChangeListener
        public void onPageScrolled(int i, float f, int i2) {
            MTabLayout mTabLayout = this.cUL.get();
            if (mTabLayout != null) {
                mTabLayout.setScrollPosition(i, f, this.mScrollState != 2 || this.cUM == 1, (this.mScrollState == 2 && this.cUM == 0) ? false : true);
            }
        }

        @Override // android.support.v4.view.ViewPager.OnPageChangeListener
        public void onPageSelected(int i) {
            MTabLayout mTabLayout = this.cUL.get();
            if (mTabLayout == null || mTabLayout.getSelectedTabPosition() == i || i >= mTabLayout.getTabCount()) {
                return;
            }
            mTabLayout.b(mTabLayout.nY(i), this.mScrollState == 0 || (this.mScrollState == 2 && this.cUM == 0));
        }

        void reset() {
            this.mScrollState = 0;
            this.cUM = 0;
        }
    }

    public static class j implements c {
        private final ViewPager bYc;

        @Override // com.mimikko.mimikkoui.toolkit.widget.MTabLayout.c
        public void j(f fVar) {
        }

        @Override // com.mimikko.mimikkoui.toolkit.widget.MTabLayout.c
        public void k(f fVar) {
        }

        public j(ViewPager viewPager) {
            this.bYc = viewPager;
        }

        @Override // com.mimikko.mimikkoui.toolkit.widget.MTabLayout.c
        public void i(f fVar) {
            this.bYc.setCurrentItem(fVar.getPosition());
        }
    }

    private class d extends DataSetObserver {
        d() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            MTabLayout.this.populateFromPagerAdapter();
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            MTabLayout.this.populateFromPagerAdapter();
        }
    }

    private class a implements ViewPager.OnAdapterChangeListener {
        private boolean cUy;

        a() {
        }

        @Override // android.support.v4.view.ViewPager.OnAdapterChangeListener
        public void onAdapterChanged(@NonNull ViewPager viewPager, @Nullable PagerAdapter pagerAdapter, @Nullable PagerAdapter pagerAdapter2) {
            if (MTabLayout.this.bYc == viewPager) {
                MTabLayout.this.setPagerAdapter(pagerAdapter2, this.cUy);
            }
        }

        void setAutoRefresh(boolean z) {
            this.cUy = z;
        }
    }
}
