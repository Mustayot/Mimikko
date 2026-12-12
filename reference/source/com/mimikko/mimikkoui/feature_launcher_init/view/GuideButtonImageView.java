package com.mimikko.mimikkoui.feature_launcher_init.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.content.res.AppCompatResources;
import android.support.v7.widget.AppCompatImageView;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import def.awf;

/* loaded from: classes.dex */
public class GuideButtonImageView extends FrameLayout {
    AppCompatImageView bZx;
    AppCompatImageView bZy;
    AppCompatImageView bZz;

    public GuideButtonImageView(@NonNull Context context) {
        this(context, null);
    }

    public GuideButtonImageView(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public GuideButtonImageView(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Qz();
        TypedArray obtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, awf.o.GuideButtonImageView);
        if (obtainStyledAttributes != null) {
            int resourceId = obtainStyledAttributes.getResourceId(awf.o.GuideButtonImageView_leftImage, awf.h.ic_btn_back);
            int resourceId2 = obtainStyledAttributes.getResourceId(awf.o.GuideButtonImageView_rightImage, awf.h.ic_btn_next);
            int resourceId3 = obtainStyledAttributes.getResourceId(awf.o.GuideButtonImageView_centerTextImage, -1);
            boolean z = obtainStyledAttributes.getBoolean(awf.o.GuideButtonImageView_isShowBack, false);
            Drawable drawable = resourceId != -1 ? AppCompatResources.getDrawable(context, resourceId) : null;
            Drawable drawable2 = resourceId2 != -1 ? AppCompatResources.getDrawable(context, resourceId2) : null;
            Drawable drawable3 = resourceId3 != -1 ? AppCompatResources.getDrawable(context, resourceId3) : null;
            setLeftDrawable(drawable);
            setRightDrawable(drawable2);
            setCenterTextDrawable(drawable3);
            setShowBack(z);
            obtainStyledAttributes.recycle();
        }
    }

    private void Qz() {
        View inflate = LayoutInflater.from(getContext()).inflate(awf.l.layout_btn_image, (ViewGroup) this, true);
        this.bZx = (AppCompatImageView) inflate.findViewById(awf.i.iv_right);
        this.bZy = (AppCompatImageView) inflate.findViewById(awf.i.iv_left);
        this.bZz = (AppCompatImageView) inflate.findViewById(awf.i.iv_center);
    }

    public void setRightDrawable(Drawable drawable) {
        if (this.bZx == null || drawable == null) {
            return;
        }
        this.bZx.setImageDrawable(drawable);
    }

    public void setLeftDrawable(Drawable drawable) {
        if (this.bZy == null || drawable == null) {
            return;
        }
        this.bZy.setImageDrawable(drawable);
    }

    public void setCenterTextDrawable(Drawable drawable) {
        if (this.bZz == null || drawable == null) {
            return;
        }
        this.bZz.setImageDrawable(drawable);
    }

    public void setShowBack(boolean z) {
        if (this.bZy == null || this.bZx == null) {
            return;
        }
        this.bZy.setVisibility(z ? 0 : 8);
        this.bZx.setVisibility(z ? 8 : 0);
    }
}
