package com.tencent.bugly.beta.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.TextView;
import com.tencent.bugly.proguard.an;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class d implements ViewTreeObserver.OnPreDrawListener {
    final int a;
    final Object[] b;
    long c;
    StringBuilder d;

    public d(int i, Object... objArr) {
        StringBuilder sb = new StringBuilder();
        sb.append("loading");
        this.d = sb;
        this.a = i;
        this.b = objArr;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public boolean onPreDraw() {
        int i;
        int i2;
        try {
            switch (this.a) {
                case 1:
                    h hVar = (h) this.b[0];
                    TextView textView = (TextView) this.b[1];
                    Bitmap bitmap = (Bitmap) this.b[2];
                    int intValue = ((Integer) this.b[3]).intValue();
                    int measuredWidth = textView.getMeasuredWidth();
                    double d = measuredWidth;
                    Double.isNaN(d);
                    int i3 = (int) (d * 0.42857142857142855d);
                    textView.setHeight(i3);
                    if (hVar.u == null) {
                        if (intValue == 2) {
                            hVar.u = com.tencent.bugly.beta.global.a.a(bitmap, measuredWidth, i3, com.tencent.bugly.beta.global.a.a(com.tencent.bugly.beta.global.e.E.s, 6.0f));
                        } else {
                            hVar.u = com.tencent.bugly.beta.global.a.a(bitmap, measuredWidth, i3, com.tencent.bugly.beta.global.a.a(com.tencent.bugly.beta.global.e.E.s, 0.0f));
                        }
                        if (hVar.u != null) {
                            textView.setText("");
                            textView.setBackgroundDrawable(hVar.u);
                            textView.getViewTreeObserver().removeOnPreDrawListener(this);
                            break;
                        }
                    }
                    long currentTimeMillis = System.currentTimeMillis();
                    if (currentTimeMillis - this.c > 300) {
                        this.c = currentTimeMillis;
                        if (this.d.length() > 9) {
                            StringBuilder sb = new StringBuilder();
                            sb.append("loading");
                            this.d = sb;
                        } else {
                            this.d.append(".");
                        }
                        textView.setText(this.d.toString());
                        break;
                    }
                    break;
                case 2:
                    if (((Integer) this.b[2]).intValue() > 0) {
                        int intValue2 = ((Integer) this.b[0]).intValue();
                        TextView textView2 = (TextView) this.b[1];
                        int measuredWidth2 = textView2.getMeasuredWidth();
                        int measuredHeight = textView2.getMeasuredHeight();
                        int i4 = (int) (com.tencent.bugly.beta.global.e.E.B.widthPixels * com.tencent.bugly.beta.global.e.E.B.heightPixels * 0.4f);
                        if (measuredWidth2 != 0 && measuredHeight != 0 && measuredWidth2 * measuredHeight <= i4) {
                            this.b[2] = 0;
                            Paint paint = new Paint();
                            paint.setStyle(Paint.Style.FILL);
                            paint.setAntiAlias(true);
                            if (intValue2 == 2) {
                                i = 8;
                                i2 = 7;
                            } else {
                                i = 0;
                                i2 = 0;
                            }
                            paint.setColor(-3355444);
                            Bitmap createBitmap = Bitmap.createBitmap(measuredWidth2, measuredHeight, Bitmap.Config.ARGB_8888);
                            Canvas canvas = new Canvas(createBitmap);
                            float f = measuredWidth2;
                            float f2 = measuredHeight;
                            RectF rectF = new RectF(0.0f, 0.0f, f, f2);
                            float f3 = i;
                            canvas.drawRoundRect(rectF, f3, f3, paint);
                            paint.setColor(-1);
                            float f4 = i2;
                            canvas.drawRoundRect(new RectF(2.0f, 2.0f, f - 2.0f, f2 - 2.0f), f4, f4, paint);
                            paint.setColor(-3355444);
                            Bitmap createBitmap2 = Bitmap.createBitmap(measuredWidth2, measuredHeight, Bitmap.Config.ARGB_8888);
                            new Canvas(createBitmap2).drawRoundRect(rectF, f3, f3, paint);
                            BitmapDrawable bitmapDrawable = new BitmapDrawable(createBitmap);
                            BitmapDrawable bitmapDrawable2 = new BitmapDrawable(createBitmap2);
                            textView2.setBackgroundDrawable(bitmapDrawable);
                            textView2.setOnTouchListener(new com.tencent.bugly.beta.global.c(1, bitmapDrawable2, bitmapDrawable));
                            break;
                        }
                    }
                    break;
                case 3:
                    ViewGroup viewGroup = (ViewGroup) this.b[0];
                    if (viewGroup.getMeasuredHeight() > com.tencent.bugly.beta.global.a.a((Context) this.b[1], 158.0f)) {
                        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
                        layoutParams.height = com.tencent.bugly.beta.global.a.a((Context) this.b[1], 200.0f);
                        viewGroup.setLayoutParams(layoutParams);
                        break;
                    }
                    break;
            }
            return true;
        } catch (Exception e) {
            if (!an.b(e)) {
                e.printStackTrace();
            }
            return false;
        }
    }
}
