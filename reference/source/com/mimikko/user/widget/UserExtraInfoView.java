package com.mimikko.user.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.mimikko.user.b;
import def.bgo;

/* loaded from: classes2.dex */
public class UserExtraInfoView extends FrameLayout {
    private TextView dvU;
    private TextView dvV;
    private TextView dvW;

    public UserExtraInfoView(@NonNull Context context) {
        this(context, null);
    }

    public UserExtraInfoView(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public UserExtraInfoView(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        LayoutInflater.from(context).inflate(b.l.layout_user_extra_info, this);
        this.dvU = (TextView) findViewById(b.i.tv_primary);
        this.dvV = (TextView) findViewById(b.i.tv_secondary);
        this.dvW = (TextView) findViewById(b.i.tv_tertiary);
    }

    public void setPrimaryText(CharSequence charSequence) {
        this.dvU.setText(charSequence);
    }

    public void setPrimaryText(@StringRes int i) {
        this.dvU.setText(i);
    }

    public void setSecondaryText(CharSequence charSequence) {
        this.dvV.setText(charSequence);
    }

    public void setSecondaryText(@StringRes int i) {
        this.dvV.setText(i);
    }

    public void setTertiaryText(CharSequence charSequence) {
        if (this.dvW.getVisibility() != 0) {
            this.dvW.setVisibility(0);
        }
        this.dvW.setText(charSequence);
    }

    public void setTertiaryText(@StringRes int i) {
        setTertiaryText(this.dvW.getResources().getString(i));
    }

    public void setTertiaryCompoundDrawable(@DrawableRes int i) {
        this.dvW.setCompoundDrawablesWithIntrinsicBounds((Drawable) null, (Drawable) null, i != 0 ? bgo.getDrawable(getContext(), i) : null, (Drawable) null);
    }

    public TextView getTertiaryView() {
        return this.dvW;
    }

    public TextView getSecondaryView() {
        return this.dvV;
    }

    public TextView getPrimaryView() {
        return this.dvU;
    }
}
