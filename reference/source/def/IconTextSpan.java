/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atx
 * 原始类名 : IconTextSpan
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ReplacementSpan;
import android.util.TypedValue;

/* compiled from: IconTextSpan.java */
/* loaded from: classes3.dex */
public class IconTextSpan extends ReplacementSpan {
    private Paint RT;
    private int aaB;
    private float bLG;
    private float bLH;
    private float bLI;
    private float bLJ;
    private Paint bLL;
    private Context mContext;
    private float mRadius;
    private String mText;
    private int mTextColor;
    private float bLK = 0.0f;
    private RectF mTempRectF = new RectF();

    public atx(Context context, @ColorInt int i, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        b(context, i, str);
        this.bLH = eD(str);
        XP();
    }

    private void XP() {
        this.bLL = new Paint();
        this.bLL.setColor(this.aaB);
        this.bLL.setStyle(Paint.Style.STROKE);
        this.bLL.setAntiAlias(true);
        this.bLL.setStrokeWidth(bgt.dip2px(this.mContext, 1.0f));
        this.RT = new TextPaint();
        this.RT.setColor(this.mTextColor);
        this.RT.setTextSize(this.bLJ);
        this.RT.setAntiAlias(true);
        this.RT.setTextAlign(Paint.Align.CENTER);
    }

    private void b(Context context, int i, String str) {
        this.mContext = context.getApplicationContext();
        this.aaB = i;
        this.mText = str;
        this.bLG = bgt.dip2px(this.mContext, 13.0f);
        this.bLI = bgt.dip2px(this.mContext, 4.0f);
        this.mRadius = bgt.dip2px(this.mContext, 4.0f);
        this.bLJ = bgt.dip2px(this.mContext, 10.0f);
        this.mTextColor = this.aaB;
    }

    private float eD(String str) {
        if (str.length() > 1) {
            Rect rect = new Rect();
            Paint paint = new Paint();
            paint.setTextSize(this.bLJ);
            paint.getTextBounds(str, 0, str.length(), rect);
            float width = rect.width() + (bgt.dip2px(this.mContext, 4.0f) * 2.0f);
            return width > this.bLK ? width : this.bLK;
        }
        return this.bLG;
    }

    public void jo(int i) {
        this.bLI = TypedValue.applyDimension(1, i, this.mContext.getResources().getDisplayMetrics());
    }

    public float getMinWidth() {
        return this.bLK;
    }

    public void aB(float f) {
        this.bLK = f;
        this.bLH = eD(this.mText);
    }

    @Override // android.text.style.ReplacementSpan
    public int getSize(@NonNull Paint paint, CharSequence charSequence, int i, int i2, Paint.FontMetricsInt fontMetricsInt) {
        return (int) (this.bLH + this.bLI);
    }

    @Override // android.text.style.ReplacementSpan
    public void draw(@NonNull Canvas canvas, CharSequence charSequence, int i, int i2, float f, int i3, int i4, int i5, Paint paint) {
        Paint.FontMetrics fontMetrics = paint.getFontMetrics();
        float f2 = i4 + (((fontMetrics.descent - fontMetrics.ascent) - this.bLG) / 2.0f) + fontMetrics.ascent;
        float strokeWidth = this.bLL.getStrokeWidth() / 2.0f;
        this.mTempRectF.set(f, f2, this.bLH + f, this.bLG + f2);
        this.mTempRectF.offset(strokeWidth, strokeWidth);
        canvas.drawRoundRect(this.mTempRectF, this.mRadius, this.mRadius, this.bLL);
        Paint.FontMetrics fontMetrics2 = this.RT.getFontMetrics();
        canvas.drawText(this.mText, f + (this.bLH / 2.0f), (f2 + ((this.bLG - (fontMetrics2.bottom - fontMetrics2.top)) / 2.0f)) - fontMetrics2.top, this.RT);
    }
}
