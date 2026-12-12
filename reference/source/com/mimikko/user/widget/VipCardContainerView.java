package com.mimikko.user.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import com.mimikko.user.b;

/* loaded from: classes2.dex */
public class VipCardContainerView extends FrameLayout {
    private int abi;
    private final RectF cCW;
    private boolean dvX;
    private int[] dvY;
    private int dvZ;
    private int dwa;
    private int dwb;
    private boolean dwc;
    private Drawable dwd;
    private Drawable dwe;
    private int dwf;
    private Paint mPaint;
    private Path mPath;
    private int mShadowColor;
    private Paint mShadowPaint;
    private int mShadowRadius;

    public VipCardContainerView(@NonNull Context context) {
        this(context, null);
    }

    public VipCardContainerView(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public VipCardContainerView(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cCW = new RectF();
        setLayerType(1, null);
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.FILL);
        this.dvX = true;
        this.mShadowPaint = new Paint();
        this.mShadowPaint.setAntiAlias(true);
        this.mShadowPaint.setStyle(Paint.Style.FILL);
        this.mShadowPaint.setColor(0);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.s.VipCardContainerView);
        this.dvZ = obtainStyledAttributes.getDimensionPixelOffset(b.s.VipCardContainerView_vcc_shadow_dx, 0);
        this.dwa = obtainStyledAttributes.getDimensionPixelOffset(b.s.VipCardContainerView_vcc_shadow_dy, 0);
        this.mShadowRadius = obtainStyledAttributes.getDimensionPixelOffset(b.s.VipCardContainerView_vcc_shadow_radius, 0);
        this.abi = obtainStyledAttributes.getDimensionPixelOffset(b.s.VipCardContainerView_vcc_corner_radius, 0);
        this.mShadowColor = obtainStyledAttributes.getColor(b.s.VipCardContainerView_vcc_shadow_color, 0);
        this.dwb = obtainStyledAttributes.getDimensionPixelOffset(b.s.VipCardContainerView_vcc_min_content_height, 0);
        this.dwd = obtainStyledAttributes.getDrawable(b.s.VipCardContainerView_vcc_chara_drawable);
        this.dwe = obtainStyledAttributes.getDrawable(b.s.VipCardContainerView_vcc_mask_drawable);
        this.dwf = obtainStyledAttributes.getDimensionPixelOffset(b.s.VipCardContainerView_vcc_chara_drawable_offset_end, 0);
        this.dwc = obtainStyledAttributes.getBoolean(b.s.VipCardContainerView_vcc_corner_only_has_top, false);
        setCharaDrawable(this.dwd);
        int color = obtainStyledAttributes.getColor(b.s.VipCardContainerView_vcc_start_color, 0);
        int color2 = obtainStyledAttributes.getColor(b.s.VipCardContainerView_vcc_end_color, 0);
        obtainStyledAttributes.recycle();
        setGradientColors(color, color2);
        setShadowColor(this.mShadowColor);
    }

    public void setGradientColors(@ColorInt int i, @ColorInt int i2) {
        if (i != 0 || i2 != 0) {
            this.dvY = new int[]{i, i2};
        } else {
            this.dvY = null;
        }
        this.dvX = true;
    }

    public void setShadowColor(int i) {
        if (i != 0) {
            this.mShadowColor = i;
            this.mShadowPaint.setShadowLayer(this.mShadowRadius, this.dvZ, this.dwa, i);
        }
    }

    public void setCharaDrawable(Drawable drawable) {
        this.dwd = drawable;
        if (this.dwd != null) {
            this.dwd.setBounds(0, 0, this.dwd.getIntrinsicWidth(), this.dwd.getIntrinsicHeight());
        }
    }

    public void setMaskDrawable(Drawable drawable) {
        this.dwe = drawable;
    }

    public void setCornerRadius(int i) {
        this.abi = i;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.dvX = true;
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, View.MeasureSpec.makeMeasureSpec(Math.max((this.dwd != null ? this.dwd.getIntrinsicHeight() : 0) + getPaddingBottom(), this.dwb + getPaddingBottom() + getPaddingTop()), 1073741824));
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        if (aDe()) {
            if (this.mShadowColor != 0) {
                canvas.drawRoundRect(this.cCW, this.abi, this.abi, this.mShadowPaint);
            }
            if (this.dvY != null) {
                if (this.dwc && this.mPath != null) {
                    canvas.drawPath(this.mPath, this.mPaint);
                } else {
                    canvas.drawRoundRect(this.cCW, this.abi, this.abi, this.mPaint);
                }
            }
            if (this.dwd != null) {
                canvas.save();
                canvas.translate((this.cCW.right - this.dwf) - this.dwd.getIntrinsicWidth(), 0.0f);
                this.dwd.draw(canvas);
                canvas.restore();
            }
            if (this.dwe != null) {
                canvas.save();
                canvas.translate(this.cCW.left, this.cCW.top);
                this.dwe.draw(canvas);
                canvas.restore();
            }
            super.dispatchDraw(canvas);
        }
    }

    private boolean aDe() {
        if (!this.dvX) {
            return true;
        }
        this.cCW.set(0.0f, 0.0f, getWidth(), getHeight());
        this.cCW.left += getPaddingLeft();
        this.cCW.top += getPaddingTop();
        this.cCW.right -= getPaddingRight();
        this.cCW.bottom -= getPaddingBottom();
        if (this.dwe != null) {
            this.dwe.setBounds(0, 0, (int) this.cCW.width(), (int) this.cCW.height());
        }
        if (this.dwc) {
            if (this.mPath == null) {
                this.mPath = new Path();
            } else {
                this.mPath.reset();
            }
            this.mPath.addRoundRect(this.cCW, new float[]{this.abi, this.abi, this.abi, this.abi, 0.0f, 0.0f, 0.0f, 0.0f}, Path.Direction.CW);
        }
        if (this.dvY != null) {
            this.mPaint.setShader(new LinearGradient(this.cCW.left, this.cCW.top, this.cCW.right, this.cCW.bottom, this.dvY, new float[]{0.0f, 1.0f}, Shader.TileMode.CLAMP));
        }
        return !this.cCW.isEmpty();
    }
}
