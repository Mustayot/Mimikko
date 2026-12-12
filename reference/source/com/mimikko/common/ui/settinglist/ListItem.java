package com.mimikko.common.ui.settinglist;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.annotation.AttrRes;
import android.support.annotation.ColorInt;
import android.support.annotation.ColorRes;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.content.res.AppCompatResources;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.mimikko.common.c;
import def.bhs;

/* loaded from: classes.dex */
public class ListItem extends RelativeLayout {
    private TextView bLD;
    private TextView bLE;
    private ImageView bLF;
    private ImageView iconView;

    public ListItem(@NonNull Context context) {
        super(context);
        init(context, null);
    }

    public ListItem(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context, attributeSet);
    }

    public ListItem(@NonNull Context context, @Nullable AttributeSet attributeSet, @AttrRes int i) {
        super(context, attributeSet, i);
        init(context, attributeSet);
    }

    protected void init(Context context, AttributeSet attributeSet) {
        int i;
        int i2;
        int i3;
        LayoutInflater.from(context).inflate(c.l.item_setting_list, (ViewGroup) this, true);
        this.iconView = (ImageView) findViewById(c.i.icon);
        this.bLD = (TextView) findViewById(c.i.label);
        this.bLE = (TextView) findViewById(c.i.content);
        this.bLF = (ImageView) findViewById(c.i.arrow);
        String str = "";
        String str2 = "";
        Boolean bool = false;
        Boolean bool2 = true;
        if (attributeSet != null) {
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.o.ListItem);
            str = obtainStyledAttributes.getString(c.o.ListItem_label);
            int resourceId = obtainStyledAttributes.getResourceId(c.o.ListItem_icon, -1);
            r7 = resourceId != -1 ? AppCompatResources.getDrawable(context, resourceId) : null;
            str2 = obtainStyledAttributes.getString(c.o.ListItem_contentText);
            bool = Boolean.valueOf(obtainStyledAttributes.getBoolean(c.o.ListItem_hintArrow, false));
            bool2 = Boolean.valueOf(obtainStyledAttributes.getBoolean(c.o.ListItem_iconVisibility, true));
            i = obtainStyledAttributes.getColor(c.o.ListItem_iconColor, -1);
            i2 = obtainStyledAttributes.getColor(c.o.ListItem_labelColor, -1);
            i3 = obtainStyledAttributes.getColor(c.o.ListItem_contentColor, -1);
            obtainStyledAttributes.recycle();
        } else {
            i = -1;
            i2 = -1;
            i3 = -1;
        }
        this.iconView.setImageDrawable(r7);
        this.iconView.setVisibility(bool2.booleanValue() ? 0 : 8);
        if (i != -1) {
            bhs.a(this.iconView, i);
        }
        this.bLD.setText(str);
        if (i2 != -1) {
            this.bLD.setTextColor(i2);
        }
        this.bLE.setText(str2);
        if (i3 != -1) {
            this.bLE.setTextColor(i3);
        }
        this.bLF.setVisibility(isClickable() ? 0 : 4);
        this.bLF.setVisibility(bool.booleanValue() ? 8 : 0);
    }

    public Drawable getIcon() {
        if (this.iconView != null) {
            return this.iconView.getDrawable();
        }
        return null;
    }

    public void setIcon(Drawable drawable) {
        if (this.iconView != null) {
            this.iconView.setImageDrawable(drawable);
        }
    }

    public void setIcon(@DrawableRes int i) {
        if (this.iconView != null) {
            this.iconView.setImageResource(i);
        }
    }

    public void setLabelColorByInt(@ColorInt int i) {
        if (this.bLD != null) {
            this.bLD.setTextColor(i);
        }
    }

    public void setLabelColorByRes(@ColorRes int i) {
        if (this.bLD != null) {
            this.bLD.setTextColor(ContextCompat.getColor(getContext(), i));
        }
    }

    public void setContentColorByInt(@ColorInt int i) {
        if (this.bLE != null) {
            this.bLE.setTextColor(i);
        }
    }

    public void setContentColorByRes(@ColorRes int i) {
        if (this.bLE != null) {
            this.bLE.setTextColor(ContextCompat.getColor(getContext(), i));
        }
    }

    public void setIconVisbility(boolean z) {
        if (this.iconView != null) {
            this.iconView.setVisibility(z ? 0 : 8);
        }
    }

    public void setIconViewColor(int i) {
        if (this.iconView != null) {
            this.iconView.setColorFilter(i);
        }
    }

    public String getLabel() {
        return this.bLD != null ? this.bLD.getText().toString() : "";
    }

    public void setLabel(String str) {
        if (this.bLD != null) {
            this.bLD.setText(str);
        }
    }

    public void setLabelTextColor(int i) {
        if (this.bLD != null) {
            this.bLD.setTextColor(i);
        }
    }

    public String getContent() {
        return this.bLE != null ? this.bLE.getText().toString() : "";
    }

    public void setContent(String str) {
        if (this.bLE != null) {
            this.bLE.setText(str);
        }
    }

    public void setContentTextColor(int i) {
        if (this.bLE != null) {
            this.bLE.setTextColor(i);
        }
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        super.setBackground(drawable);
    }

    public void setArrowIconColor(int i) {
        if (this.bLF != null) {
            this.bLF.setColorFilter(i);
        }
    }

    @Override // android.view.View
    public void setClickable(boolean z) {
        super.setClickable(z);
        if (this.bLF != null) {
            this.bLF.setVisibility(z ? 0 : 4);
        }
    }

    public void setArrowImageGone(boolean z) {
        if (this.bLF != null) {
            this.bLF.setVisibility(z ? 8 : 0);
        }
    }

    public ImageView getIconImageView() {
        return this.iconView;
    }

    public ImageView getArrowImageView() {
        return this.bLF;
    }

    public TextView getContentTextView() {
        return this.bLE;
    }

    public TextView getLabelTextView() {
        return this.bLD;
    }
}
