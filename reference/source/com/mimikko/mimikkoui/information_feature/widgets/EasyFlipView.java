package com.mimikko.mimikkoui.information_feature.widgets;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorSet;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.information_feature.c;

/* loaded from: classes2.dex */
public class EasyFlipView extends FrameLayout {
    public static final String TAG = "EasyFlipView";
    public static final int cjV = 400;
    private static final int cjW = c.b.animation_horizontal_flip_out;
    private static final int cjX = c.b.animation_horizontal_flip_in;
    private static final int cjY = c.b.animation_vertical_flip_out;
    private static final int cjZ = c.b.animation_vertical_flip_in;
    private AnimatorSet cka;
    private AnimatorSet ckb;
    private AnimatorSet ckc;
    private AnimatorSet ckd;
    private boolean cke;
    private View ckf;
    private View ckg;
    private boolean ckh;
    private boolean cki;
    private float ckj;
    private float ckk;
    private FlipState ckl;
    private b ckm;
    private Context context;
    private int flipDuration;
    private int flipType;

    public enum FlipState {
        FRONT_SIDE,
        BACK_SIDE
    }

    public static class a {
        public static int HORIZONTAL = 0;
        public static int VERTICAL = 1;
    }

    public interface b {
        void a(EasyFlipView easyFlipView, FlipState flipState);
    }

    public EasyFlipView(Context context) {
        super(context);
        this.cke = false;
        this.flipType = a.VERTICAL;
        this.ckl = FlipState.FRONT_SIDE;
        this.ckm = null;
        this.context = context;
        init(context, null);
    }

    public EasyFlipView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cke = false;
        this.flipType = a.VERTICAL;
        this.ckl = FlipState.FRONT_SIDE;
        this.ckm = null;
        this.context = context;
        init(context, attributeSet);
    }

    private void init(Context context, AttributeSet attributeSet) {
        this.ckh = true;
        this.flipDuration = 400;
        this.cki = true;
        this.flipType = a.VERTICAL;
        if (attributeSet != null) {
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.q.easy_flip_view, 0, 0);
            try {
                this.ckh = obtainStyledAttributes.getBoolean(c.q.easy_flip_view_flipOnTouch, true);
                this.flipDuration = obtainStyledAttributes.getInt(c.q.easy_flip_view_flipDuration, 400);
                this.cki = obtainStyledAttributes.getBoolean(c.q.easy_flip_view_flipEnabled, true);
                this.flipType = obtainStyledAttributes.getInt(c.q.easy_flip_view_flipType, a.HORIZONTAL);
            } finally {
                obtainStyledAttributes.recycle();
            }
        }
        aij();
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        if (getChildCount() > 2) {
            throw new IllegalStateException("EasyFlipView can host only two direct children!");
        }
        aii();
        aik();
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        if (getChildCount() == 2) {
            throw new IllegalStateException("EasyFlipView can host only two direct children!");
        }
        super.addView(view, i, layoutParams);
        aii();
        aik();
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(View view) {
        super.removeView(view);
        aii();
    }

    @Override // android.view.ViewGroup
    public void removeAllViewsInLayout() {
        super.removeAllViewsInLayout();
        this.ckl = FlipState.FRONT_SIDE;
        aii();
    }

    private void aii() {
        this.ckg = null;
        this.ckf = null;
        int childCount = getChildCount();
        if (childCount < 1) {
            return;
        }
        if (childCount < 2) {
            this.ckl = FlipState.FRONT_SIDE;
            this.ckf = getChildAt(0);
        } else if (childCount == 2) {
            this.ckf = getChildAt(1);
            this.ckg = getChildAt(0);
        }
        if (aim()) {
            return;
        }
        this.ckf.setVisibility(0);
        if (this.ckg != null) {
            this.ckg.setVisibility(8);
        }
    }

    private void aij() {
        if (this.flipType == a.HORIZONTAL) {
            this.cka = (AnimatorSet) AnimatorInflater.loadAnimator(this.context, cjW);
            this.ckb = (AnimatorSet) AnimatorInflater.loadAnimator(this.context, cjX);
            if (this.cka == null || this.ckb == null) {
                throw new RuntimeException("No Animations Found! Please set Flip in and Flip out animation Ids.");
            }
            this.cka.removeAllListeners();
            this.cka.addListener(new Animator.AnimatorListener() { // from class: com.mimikko.mimikkoui.information_feature.widgets.EasyFlipView.1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (EasyFlipView.this.ckl == FlipState.FRONT_SIDE) {
                        EasyFlipView.this.ckg.setVisibility(8);
                        EasyFlipView.this.ckf.setVisibility(0);
                        if (EasyFlipView.this.ckm != null) {
                            EasyFlipView.this.ckm.a(EasyFlipView.this, FlipState.FRONT_SIDE);
                            return;
                        }
                        return;
                    }
                    EasyFlipView.this.ckg.setVisibility(0);
                    EasyFlipView.this.ckf.setVisibility(8);
                    if (EasyFlipView.this.ckm != null) {
                        EasyFlipView.this.ckm.a(EasyFlipView.this, FlipState.BACK_SIDE);
                    }
                }
            });
            setFlipDuration(this.flipDuration);
            return;
        }
        this.ckc = (AnimatorSet) AnimatorInflater.loadAnimator(this.context, cjY);
        this.ckd = (AnimatorSet) AnimatorInflater.loadAnimator(this.context, cjZ);
        if (this.ckc == null || this.ckd == null) {
            throw new RuntimeException("No Animations Found! Please set Flip in and Flip out animation Ids.");
        }
        this.ckc.removeAllListeners();
        this.ckc.addListener(new Animator.AnimatorListener() { // from class: com.mimikko.mimikkoui.information_feature.widgets.EasyFlipView.2
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (EasyFlipView.this.ckl == FlipState.FRONT_SIDE) {
                    EasyFlipView.this.ckg.setVisibility(8);
                    EasyFlipView.this.ckf.setVisibility(0);
                    if (EasyFlipView.this.ckm != null) {
                        EasyFlipView.this.ckm.a(EasyFlipView.this, FlipState.FRONT_SIDE);
                        return;
                    }
                    return;
                }
                EasyFlipView.this.ckg.setVisibility(0);
                EasyFlipView.this.ckf.setVisibility(8);
                if (EasyFlipView.this.ckm != null) {
                    EasyFlipView.this.ckm.a(EasyFlipView.this, FlipState.BACK_SIDE);
                }
            }
        });
        setFlipDuration(this.flipDuration);
    }

    private void aik() {
        float f = getResources().getDisplayMetrics().density * 8000;
        if (this.ckf != null) {
            this.ckf.setCameraDistance(f);
        }
        if (this.ckg != null) {
            this.ckg.setCameraDistance(f);
        }
    }

    public void ail() {
        if (!this.cki || getChildCount() < 2) {
            return;
        }
        if (this.flipType == a.HORIZONTAL) {
            if (this.cka.isRunning() || this.ckb.isRunning()) {
                return;
            }
            this.ckg.setVisibility(0);
            this.ckf.setVisibility(0);
            if (this.ckl == FlipState.FRONT_SIDE) {
                this.cka.setTarget(this.ckf);
                this.ckb.setTarget(this.ckg);
                this.cka.start();
                this.ckb.start();
                this.cke = true;
                this.ckl = FlipState.BACK_SIDE;
                return;
            }
            this.cka.setTarget(this.ckg);
            this.ckb.setTarget(this.ckf);
            this.cka.start();
            this.ckb.start();
            this.cke = false;
            this.ckl = FlipState.FRONT_SIDE;
            return;
        }
        if (this.ckc.isRunning() || this.ckd.isRunning()) {
            return;
        }
        this.ckg.setVisibility(0);
        this.ckf.setVisibility(0);
        if (this.ckl == FlipState.FRONT_SIDE) {
            this.ckc.setTarget(this.ckf);
            this.ckd.setTarget(this.ckg);
            this.ckc.start();
            this.ckd.start();
            this.cke = true;
            this.ckl = FlipState.BACK_SIDE;
            return;
        }
        this.ckc.setTarget(this.ckg);
        this.ckd.setTarget(this.ckf);
        this.ckc.start();
        this.ckd.start();
        this.cke = false;
        this.ckl = FlipState.FRONT_SIDE;
    }

    public void dx(boolean z) {
        if (getChildCount() < 2) {
            return;
        }
        if (this.flipType == a.HORIZONTAL) {
            if (!z) {
                this.ckb.setDuration(0L);
                this.cka.setDuration(0L);
                boolean z2 = this.cki;
                this.cki = true;
                ail();
                this.ckb.setDuration(this.flipDuration);
                this.cka.setDuration(this.flipDuration);
                this.cki = z2;
                return;
            }
            ail();
            return;
        }
        if (!z) {
            this.ckd.setDuration(0L);
            this.ckc.setDuration(0L);
            boolean z3 = this.cki;
            this.cki = true;
            ail();
            this.ckd.setDuration(this.flipDuration);
            this.ckc.setDuration(this.flipDuration);
            this.cki = z3;
            return;
        }
        ail();
    }

    public boolean aim() {
        return this.ckh;
    }

    public void setFlipOnTouch(boolean z) {
        this.ckh = z;
    }

    public int getFlipDuration() {
        return this.flipDuration;
    }

    public void setFlipDuration(int i) {
        this.flipDuration = i;
        if (this.flipType == a.HORIZONTAL) {
            long j = i;
            this.cka.getChildAnimations().get(0).setDuration(j);
            long j2 = i / 2;
            this.cka.getChildAnimations().get(1).setStartDelay(j2);
            this.ckb.getChildAnimations().get(1).setDuration(j);
            this.ckb.getChildAnimations().get(2).setStartDelay(j2);
            return;
        }
        long j3 = i;
        this.ckc.getChildAnimations().get(0).setDuration(j3);
        long j4 = i / 2;
        this.ckc.getChildAnimations().get(1).setStartDelay(j4);
        this.ckd.getChildAnimations().get(1).setDuration(j3);
        this.ckd.getChildAnimations().get(2).setStartDelay(j4);
    }

    public boolean ain() {
        return this.cki;
    }

    public void setFlipEnabled(boolean z) {
        this.cki = z;
    }

    public FlipState getCurrentFlipState() {
        return this.ckl;
    }

    public boolean aio() {
        return this.ckl == FlipState.FRONT_SIDE;
    }

    public boolean aip() {
        return this.ckl == FlipState.BACK_SIDE;
    }

    public b getOnFlipListener() {
        return this.ckm;
    }

    public void setOnFlipListener(b bVar) {
        this.ckm = bVar;
    }

    public boolean aiq() {
        return this.flipType == a.HORIZONTAL;
    }

    public boolean air() {
        return this.flipType == a.VERTICAL;
    }

    public void setToHorizontalType() {
        this.flipType = a.HORIZONTAL;
    }

    public void setToVerticalType() {
        this.flipType = a.VERTICAL;
    }
}
