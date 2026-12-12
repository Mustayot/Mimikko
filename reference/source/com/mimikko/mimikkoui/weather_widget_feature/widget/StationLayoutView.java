package com.mimikko.mimikkoui.weather_widget_feature.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import def.bgl;
import def.bgt;

/* loaded from: classes2.dex */
public class StationLayoutView extends FrameLayout {
    private static final String TAG = "StationLayoutView";
    private View dbA;
    private View dbB;
    private View dbC;
    private View dbD;
    private View dbE;
    private View dbF;
    private int dbG;
    private int dbH;
    private float dbx;
    private float dby;
    private View dbz;

    public StationLayoutView(Context context) {
        this(context, null);
    }

    public StationLayoutView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public StationLayoutView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.dbx = 1.1338583f;
        this.dby = 0.31893688f;
        this.dbG = bgt.dip2px(getContext(), 10.0f);
        this.dbH = bgt.dip2px(getContext(), 8.0f);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.dbz = findViewById(b.i.widget_servant_photo);
        this.dbA = findViewById(b.i.widget_station_board);
        this.dbB = findViewById(b.i.bg_station_1);
        this.dbC = findViewById(b.i.bg_station_2);
        this.dbD = findViewById(b.i.iv_weather_voice_switch);
        this.dbE = findViewById(b.i.iv_weather_servant_birthday_star);
        this.dbF = findViewById(b.i.iv_weather_birthday_wishes);
        this.dbz.setPadding(this.dbB.getPaddingLeft(), this.dbB.getPaddingTop(), this.dbB.getPaddingRight(), this.dbB.getPaddingBottom());
        this.dbA.setPadding(this.dbC.getPaddingLeft(), this.dbC.getPaddingTop(), this.dbC.getPaddingRight(), this.dbC.getPaddingBottom());
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        bgl.d(TAG, " in onMeasure parentWidth : " + size + " parentHeight:" + size2);
        int paddingLeft = (size - getPaddingLeft()) - getPaddingRight();
        int paddingTop = (size2 - getPaddingTop()) - getPaddingBottom();
        int i3 = (int) (((float) paddingTop) * this.dbx);
        int i4 = (int) (((float) paddingLeft) * this.dby);
        if (i3 > i4) {
            paddingTop = (int) (i4 / this.dbx);
            i3 = i4;
        }
        int makeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i3, 1073741824);
        int makeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(paddingLeft - i3, 1073741824);
        int makeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(paddingTop, 1073741824);
        int makeMeasureSpec4 = View.MeasureSpec.makeMeasureSpec(i3 + this.dbG, 1073741824);
        int makeMeasureSpec5 = View.MeasureSpec.makeMeasureSpec(paddingTop + this.dbG, 1073741824);
        this.dbz.measure(makeMeasureSpec, makeMeasureSpec3);
        this.dbA.measure(makeMeasureSpec2, makeMeasureSpec3);
        this.dbB.measure(makeMeasureSpec, makeMeasureSpec3);
        this.dbC.measure(makeMeasureSpec2, makeMeasureSpec3);
        this.dbE.measure(makeMeasureSpec4, makeMeasureSpec5);
        ViewGroup.LayoutParams layoutParams = this.dbD.getLayoutParams();
        this.dbD.measure(View.MeasureSpec.makeMeasureSpec(layoutParams.width, 1073741824), View.MeasureSpec.makeMeasureSpec(layoutParams.height, 1073741824));
        ViewGroup.LayoutParams layoutParams2 = this.dbF.getLayoutParams();
        this.dbF.measure(View.MeasureSpec.makeMeasureSpec(layoutParams2.width, 1073741824), View.MeasureSpec.makeMeasureSpec(layoutParams2.height, 1073741824));
        setMeasuredDimension(size, size2);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int paddingLeft = getPaddingLeft();
        int height = (getHeight() - this.dbz.getMeasuredHeight()) / 2;
        int measuredWidth = this.dbz.getMeasuredWidth() + paddingLeft;
        int measuredHeight = this.dbz.getMeasuredHeight() + height;
        this.dbz.layout(paddingLeft, height, measuredWidth, measuredHeight);
        this.dbA.layout(measuredWidth, height, this.dbA.getMeasuredWidth() + measuredWidth, measuredHeight);
        this.dbB.layout(paddingLeft, height, measuredWidth, measuredHeight);
        this.dbC.layout(measuredWidth, height, this.dbC.getMeasuredWidth() + measuredWidth, measuredHeight);
        this.dbD.layout(paddingLeft, (measuredHeight - this.dbD.getMeasuredHeight()) + getPaddingBottom(), this.dbD.getMeasuredWidth() + paddingLeft, getPaddingBottom() + measuredHeight);
        int right = this.dbD.getRight() + this.dbH;
        this.dbF.layout(right, (measuredHeight - this.dbF.getMeasuredHeight()) + getPaddingBottom(), this.dbF.getMeasuredWidth() + right, measuredHeight + getPaddingBottom());
        this.dbE.layout(paddingLeft, height, this.dbE.getMeasuredWidth() + paddingLeft, this.dbE.getMeasuredHeight() + height);
    }
}
