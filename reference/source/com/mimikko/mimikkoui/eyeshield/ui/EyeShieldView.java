package com.mimikko.mimikkoui.eyeshield.ui;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import android.view.WindowManager;
import com.mimikko.mimikkoui.eyeshield.c;
import def.bgp;
import def.bhk;
import def.bhm;

/* loaded from: classes.dex */
public class EyeShieldView extends View {
    private static final String TAG = "EyeShieldView";
    private static final float bVK = 102.0f;
    private static final float bVL = 204.0f;
    private int bVM;
    private int bVN;
    private int bVO;
    private WindowManager.LayoutParams bVP;
    private int bVQ;
    private int bVR;
    private boolean bVS;
    private int bVT;
    private boolean bVU;
    private WindowManager bVu;
    private int mColor;
    private Paint mPaint;

    public EyeShieldView(Context context) {
        this(context, null);
    }

    public EyeShieldView(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public EyeShieldView(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.bVM = -16777216;
        this.mPaint = new Paint(1);
        this.mPaint.setAntiAlias(true);
        this.bVS = bgp.fW(context);
        this.bVU = c.abP().dG(context);
        this.bVu = c.abP().dA(getContext());
        this.bVT = bhm.fn(context);
        Point gk = bhk.gk(context);
        this.bVQ = gk.x;
        this.bVR = this.bVU ? gk.y : gk.y + this.bVT;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.mPaint == null) {
            return;
        }
        this.mPaint.setColor(this.mColor);
        this.mPaint.setAlpha(this.bVO);
        canvas.drawPaint(this.mPaint);
        this.mPaint.setColor(this.bVM);
        this.mPaint.setAlpha(this.bVN);
        canvas.drawPaint(this.mPaint);
    }

    @Override // android.view.View
    protected void onConfigurationChanged(Configuration configuration) {
        boolean a = bgp.a(configuration);
        if (this.bVS != a) {
            this.bVS = a;
            this.bVP.width = this.bVS ? this.bVQ : this.bVR;
            this.bVP.height = this.bVS ? this.bVR : this.bVQ;
            int i = 0;
            this.bVP.x = (this.bVS || this.bVU) ? 0 : -this.bVT;
            WindowManager.LayoutParams layoutParams = this.bVP;
            if (this.bVS && !this.bVU) {
                i = -this.bVT;
            }
            layoutParams.y = i;
            this.bVu.updateViewLayout(this, this.bVP);
        }
    }

    public void setColor(int i) {
        this.mColor = i;
        invalidate();
    }

    public void setColorAlpha(float f) {
        this.bVO = (int) (f * bVK);
        invalidate();
    }

    public void setMaskAlpha(float f) {
        this.bVN = (int) (f * bVL);
        invalidate();
    }

    public void setWindowLayoutParams(WindowManager.LayoutParams layoutParams) {
        this.bVP = layoutParams;
    }
}
