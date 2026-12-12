package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.k;

/* loaded from: classes2.dex */
public class RadioContainer extends ViewGroup {
    public static final int cmw = 1;
    public static final int cmx = 2;
    public static final int cmy = 3;
    private ImageView cmA;
    private k cmB;
    private int cmC;
    private a cmD;
    private Drawable cmE;
    private Drawable cmF;
    private BubbleTextView cmz;

    public interface a {
        void a(boolean z, Object obj);

        boolean ajq();
    }

    public RadioContainer(Context context) {
        this(context, null);
    }

    public RadioContainer(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public RadioContainer(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        a(context, attributeSet, i);
    }

    protected void a(Context context, AttributeSet attributeSet, int i) {
        this.cmB = Launcher.S(context).gT();
        setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$RadioContainer$TaxMPlfBYyGk6gJcuDIl-XKzW8Q
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RadioContainer.this.bk(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bk(View view) {
        if (ajE()) {
            return;
        }
        ajC();
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.cmz = (BubbleTextView) findViewById(ba.j.radio_icon);
        this.cmz.getLayoutParams().height = this.cmB.vW;
        this.cmA = (ImageView) findViewById(ba.j.radio_dot);
        this.cmA.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$RadioContainer$vgK4yswKlBW3M7PWIH_me_rZ3no
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RadioContainer.this.bj(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bj(View view) {
        ajC();
    }

    private void ajC() {
        if (this.cmD == null) {
            return;
        }
        boolean ajD = ajD();
        if (ajD) {
            this.cmD.a(!ajD, this.cmz.getTag());
            setRadioState(2);
        } else if (this.cmD.ajq()) {
            this.cmD.a(!ajD, this.cmz.getTag());
            setRadioState(3);
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.cmz.measure(i, i2);
        this.cmA.measure(i, i2);
        setMeasuredDimension(View.MeasureSpec.makeMeasureSpec(this.cmz.getMeasuredWidth() + getPaddingLeft() + getPaddingRight(), 1073741824), View.MeasureSpec.makeMeasureSpec(getPaddingTop() + getPaddingBottom() + this.cmz.getMeasuredHeight(), 1073741824));
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        this.cmz.layout(getPaddingLeft(), getPaddingTop(), getPaddingLeft() + getMeasuredWidth(), getPaddingTop() + getMeasuredHeight());
        int paddingLeft = ((getPaddingLeft() + ((getMeasuredWidth() - this.cmB.wa) / 2)) + this.cmB.wa) - this.cmB.wc;
        int paddingTop = getPaddingTop() + this.cmz.getPaddingTop();
        this.cmA.layout(paddingLeft, paddingTop, this.cmB.wc + paddingLeft, this.cmB.wc + paddingTop);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return !ajE() || super.onInterceptTouchEvent(motionEvent);
    }

    protected boolean ajD() {
        return this.cmC == 3;
    }

    protected boolean ajE() {
        return this.cmC == 1;
    }

    public void setRadioState(int i) {
        if (i == 1) {
            this.cmA.setVisibility(4);
        } else if (i == 3) {
            this.cmA.setVisibility(0);
            this.cmA.setBackground(this.cmF);
        } else {
            this.cmA.setVisibility(0);
            this.cmA.setBackground(this.cmE);
        }
        this.cmC = i;
    }

    public BubbleTextView getIcon() {
        return this.cmz;
    }

    public ImageView getRadioIcon() {
        return this.cmA;
    }

    public void setCallback(a aVar) {
        this.cmD = aVar;
    }

    public void setUnSelectedBackground(Drawable drawable) {
        this.cmE = drawable;
    }

    public void setSelelctedBackground(Drawable drawable) {
        this.cmF = drawable;
    }

    public int getIconPaddingTop() {
        return this.cmz.getPaddingTop() + getPaddingTop();
    }
}
