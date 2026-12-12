package com.android.launcher3;

import android.R;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.DrawableFactory;
import com.android.launcher3.t;
import def.bgo;

/* loaded from: classes.dex */
public class PendingAppWidgetHostView extends LauncherAppWidgetHostView implements View.OnClickListener, t.e {
    private static final float Hm = 0.4f;
    private static final float Hn = 0.7f;
    private View Ho;
    private View.OnClickListener Hp;
    private final af Hq;
    private final int Hr;
    private final boolean Hs;
    private Drawable Ht;
    private Drawable Hu;
    private boolean Hv;
    private Layout Hw;
    private Bitmap mIcon;
    private final TextPaint mPaint;
    private final Rect mRect;
    private Launcher pD;

    @Override // android.appwidget.AppWidgetHostView
    public void updateAppWidgetSize(Bundle bundle, int i, int i2, int i3, int i4) {
    }

    public PendingAppWidgetHostView(Context context, af afVar, t tVar, boolean z) {
        super(new ContextThemeWrapper(context, ba.r.WidgetContainerTheme));
        this.mRect = new Rect();
        this.pD = Launcher.S(context);
        this.Hq = afVar;
        this.Hr = afVar.Cn;
        this.Hs = z;
        this.mPaint = new TextPaint();
        this.mPaint.setColor(com.android.launcher3.util.ac.h(getContext(), R.attr.textColorPrimary));
        this.mPaint.setTextSize(TypedValue.applyDimension(0, this.pD.gT().vz, getResources().getDisplayMetrics()));
        setBackgroundResource(ba.h.pending_widget_bg);
        setWillNotDraw(false);
        setElevation(getResources().getDimension(ba.g.pending_widget_elevation));
        updateAppWidget(null);
        setOnClickListener(this.pD);
        if (afVar.Cq == null) {
            afVar.Cq = new com.android.launcher3.model.l(afVar.Cm.getPackageName());
            afVar.Cq.yl = afVar.yl;
            tVar.a(this, afVar.Cq);
            return;
        }
        a(afVar.Cq);
    }

    @Override // android.appwidget.AppWidgetHostView
    protected View getDefaultView() {
        if (this.Ho == null) {
            this.Ho = this.mInflater.inflate(ba.m.appwidget_not_ready, (ViewGroup) this, false);
            this.Ho.setOnClickListener(this);
            mj();
        }
        return this.Ho;
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.Hp = onClickListener;
    }

    @Override // com.android.launcher3.LauncherAppWidgetHostView
    public boolean ab(int i) {
        return this.Hr != this.Hq.Cn;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.Hv = true;
    }

    @Override // com.android.launcher3.t.e
    public void a(ab abVar) {
        Bitmap bitmap = abVar.zi;
        if (this.mIcon == bitmap) {
            return;
        }
        this.mIcon = bitmap;
        if (this.Ht != null) {
            this.Ht.setCallback(null);
            this.Ht = null;
        }
        if (this.mIcon != null) {
            DrawableFactory drawableFactory = DrawableFactory.get(getContext());
            if (this.Hs) {
                n newIcon = drawableFactory.newIcon(this.mIcon, this.Hq);
                newIcon.setIsDisabled(true);
                this.Ht = newIcon;
                this.Hu = null;
            } else if (mk()) {
                this.Ht = drawableFactory.newIcon(this.mIcon, this.Hq);
                this.Hu = bgo.getDrawable(getContext(), ba.h.ic_setting);
                mi();
            } else {
                this.Ht = DrawableFactory.get(getContext()).newPendingIcon(this.mIcon, getContext());
                this.Ht.setCallback(this);
                this.Hu = null;
                mj();
            }
            this.Hv = true;
        }
        invalidate();
    }

    private void mi() {
        float[] fArr = new float[3];
        Color.colorToHSV(bf.b(this.mIcon, 20), fArr);
        fArr[1] = Math.min(fArr[1], 0.7f);
        fArr[2] = 1.0f;
        this.Hu.setColorFilter(Color.HSVToColor(fArr), PorterDuff.Mode.SRC_IN);
    }

    @Override // android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return drawable == this.Ht || super.verifyDrawable(drawable);
    }

    public void mj() {
        if (this.Ht != null) {
            this.Ht.setLevel(Math.max(this.Hq.Co, 0));
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.Hp != null) {
            this.Hp.onClick(this);
        }
    }

    public boolean mk() {
        return !this.Hq.ac(2) && (this.Hq.ac(4) || this.Hq.ac(1));
    }

    private void ml() {
        int i;
        k gT = this.pD.gT();
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int dimensionPixelSize = getResources().getDimensionPixelSize(ba.g.pending_widget_min_padding);
        int width = (getWidth() - paddingLeft) - paddingRight;
        int i2 = dimensionPixelSize * 2;
        int i3 = width - i2;
        int height = ((getHeight() - paddingTop) - paddingBottom) - i2;
        if (this.Hu == null) {
            int min = Math.min(gT.vy, Math.min(i3, height));
            this.mRect.set(0, 0, min, min);
            this.mRect.offsetTo((getWidth() - this.mRect.width()) / 2, (getHeight() - this.mRect.height()) / 2);
            this.Ht.setBounds(this.mRect);
            return;
        }
        float max = Math.max(0, Math.min(i3, height));
        float f = max * 1.8f;
        float max2 = Math.max(i3, height);
        if (f > max2) {
            max = max2 / 1.8f;
        }
        int min2 = (int) Math.min(max, gT.vy);
        int height2 = (getHeight() - min2) / 2;
        this.Hw = null;
        if (i3 > 0) {
            i = paddingTop;
            this.Hw = new StaticLayout(getResources().getText(ba.q.gadget_setup_text), this.mPaint, i3, Layout.Alignment.ALIGN_CENTER, 1.0f, 0.0f, true);
            int height3 = this.Hw.getHeight();
            if (height3 + (min2 * 1.8f) + gT.vA < height) {
                height2 = (((getHeight() - height3) - gT.vA) - min2) / 2;
            } else {
                this.Hw = null;
            }
        } else {
            i = paddingTop;
        }
        this.mRect.set(0, 0, min2, min2);
        this.mRect.offset((getWidth() - min2) / 2, height2);
        this.Ht.setBounds(this.mRect);
        int i4 = paddingLeft + dimensionPixelSize;
        this.mRect.left = i4;
        int i5 = (int) (min2 * 0.4f);
        this.mRect.right = this.mRect.left + i5;
        this.mRect.top = i + dimensionPixelSize;
        this.mRect.bottom = this.mRect.top + i5;
        this.Hu.setBounds(this.mRect);
        if (this.Hw != null) {
            this.mRect.left = i4;
            this.mRect.top = this.Ht.getBounds().bottom + gT.vA;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.Ht == null) {
            return;
        }
        if (this.Hv) {
            ml();
            this.Hv = false;
        }
        this.Ht.draw(canvas);
        if (this.Hu != null) {
            this.Hu.draw(canvas);
        }
        if (this.Hw != null) {
            canvas.save();
            canvas.translate(this.mRect.left, this.mRect.top);
            this.Hw.draw(canvas);
            canvas.restore();
        }
    }
}
