package com.mimikko.mimikkoui.launcher3.customization.apphider.dots;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.animation.DynamicAnimation;
import android.support.animation.SpringAnimation;
import android.support.v4.content.res.ResourcesCompat;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.android.launcher3.ba;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class DotsContainer extends LinearLayout {
    private static final String TAG = "DotsContainer";
    private static final int cnM = 4;
    private int cnN;
    private List<ImageView> cnO;
    private int cnP;
    private Drawable cnQ;
    private Drawable cnR;

    public DotsContainer(Context context) {
        this(context, null);
    }

    public DotsContainer(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public DotsContainer(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cnN = 4;
        this.cnO = new ArrayList(4);
        this.cnP = 0;
        a(context, attributeSet, i);
    }

    private void a(Context context, AttributeSet attributeSet, int i) {
        setOrientation(0);
        this.cnQ = ResourcesCompat.getDrawable(getResources(), ba.h.app_hider_number_dot_none, context.getTheme());
        this.cnR = ResourcesCompat.getDrawable(getResources(), ba.h.app_hider_number_dot_input, context.getTheme());
        for (int i2 = 0; i2 < this.cnN; i2++) {
            ImageView eh = eh(context);
            eh.setId(i2);
            addView(eh);
            eh.setImageDrawable(this.cnQ);
            this.cnO.add(eh);
        }
    }

    public void setDotsToInputState(int i) {
        if (i < 0 || i > getChildCount()) {
            if (i < 0) {
                this.cnP = 0;
            }
            if (i > getChildCount()) {
                this.cnP = getChildCount();
            }
            Log.e(TAG, "count is out of index");
            return;
        }
        for (int i2 = 0; i2 < getChildCount(); i2++) {
            ImageView imageView = (ImageView) getChildAt(i2);
            if (i2 < i) {
                imageView.setImageDrawable(this.cnR);
            } else {
                imageView.setImageDrawable(this.cnQ);
            }
        }
        this.cnP = i;
    }

    public void akd() {
        setDotsToInputState(this.cnP + 1);
    }

    public void ake() {
        setDotsToInputState(this.cnP - 1);
    }

    public void y(final Runnable runnable) {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            SpringAnimation springAnimation = new SpringAnimation(getChildAt(i), SpringAnimation.TRANSLATION_X, 0.0f);
            springAnimation.getSpring().setStiffness(1500.0f);
            springAnimation.getSpring().setDampingRatio(0.3f);
            springAnimation.setStartVelocity(10000.0f);
            springAnimation.setStartValue(-0.5f);
            if (i == childCount - 1) {
                springAnimation.addEndListener(new DynamicAnimation.OnAnimationEndListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.dots.DotsContainer.1
                    @Override // android.support.animation.DynamicAnimation.OnAnimationEndListener
                    public void onAnimationEnd(DynamicAnimation dynamicAnimation, boolean z, float f, float f2) {
                        if (runnable != null) {
                            runnable.run();
                        }
                    }
                });
            }
            springAnimation.start();
        }
    }

    private ImageView eh(Context context) {
        return (ImageView) LayoutInflater.from(context).inflate(ba.m.app_hider_dot, (ViewGroup) this, false);
    }
}
