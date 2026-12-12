package com.mimikko.mimikkoui.city_picker;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.Toolbar;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.mimikkoui.city_picker.b;
import def.bhm;

/* loaded from: classes.dex */
public class CityPickerToolbar extends Toolbar {
    protected ImageView bRZ;
    private Drawable mStatusBarBackground;
    protected TextView mTitleTextView;

    public CityPickerToolbar(Context context) {
        this(context, null);
    }

    public CityPickerToolbar(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CityPickerToolbar(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        cB(context);
        setBackgroundResource(b.e.cp_common_bg);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        if (!bhm.h((Activity) getContext(), true)) {
            this.mStatusBarBackground = new ColorDrawable(ContextCompat.getColor(getContext(), b.e.city_picker_toolbar_white_icon_status_bar_color_mask));
        } else {
            this.mStatusBarBackground = null;
        }
        setWillNotDraw(this.mStatusBarBackground == null);
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(b.j.city_picker_toolbar, this);
        this.bRZ = (ImageView) inflate.findViewById(b.h.tv_toolbar_back);
        this.mTitleTextView = (TextView) inflate.findViewById(b.h.tv_toolbar_title);
    }

    @Override // android.support.v7.widget.Toolbar
    public void setTitle(CharSequence charSequence) {
        if (this.mTitleTextView != null) {
            this.mTitleTextView.setText(charSequence);
        } else {
            super.setTitle(charSequence);
        }
    }

    @Override // android.support.v7.widget.Toolbar
    public void setNavigationIcon(@Nullable Drawable drawable) {
        if (this.bRZ != null) {
            this.bRZ.setImageDrawable(drawable);
            setNavigationIconVisible(drawable != null);
        } else {
            super.setNavigationIcon(drawable);
        }
    }

    @Override // android.support.v7.widget.Toolbar
    public void setNavigationOnClickListener(View.OnClickListener onClickListener) {
        if (this.bRZ != null) {
            this.bRZ.setOnClickListener(onClickListener);
        } else {
            super.setNavigationOnClickListener(onClickListener);
        }
    }

    public void setNavigationIconVisible(boolean z) {
        if (this.bRZ != null) {
            this.bRZ.setVisibility(z ? 0 : 8);
        }
    }

    public ImageView getHomeImageView() {
        return this.bRZ;
    }

    public TextView getTitleTextView() {
        return this.mTitleTextView;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.mStatusBarBackground != null) {
            this.mStatusBarBackground.setBounds(0, 0, getWidth(), getPaddingTop());
            this.mStatusBarBackground.draw(canvas);
        }
    }
}
