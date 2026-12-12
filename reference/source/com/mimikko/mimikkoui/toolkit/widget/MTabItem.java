package com.mimikko.mimikkoui.toolkit.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import def.bfp;

/* loaded from: classes2.dex */
public final class MTabItem extends View {
    final int cTP;
    final Drawable mIcon;
    final CharSequence mText;

    public MTabItem(Context context) {
        this(context, null);
    }

    public MTabItem(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bfp.m.TabItem);
        this.mText = obtainStyledAttributes.getText(bfp.m.TabItem_android_text);
        this.mIcon = obtainStyledAttributes.getDrawable(bfp.m.TabItem_android_icon);
        this.cTP = obtainStyledAttributes.getResourceId(bfp.m.TabItem_android_layout, 0);
        obtainStyledAttributes.recycle();
    }
}
