/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgd
 * 原始类名 : CropDrawable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;

/* compiled from: CropDrawable.java */
/* loaded from: classes3.dex */
public class CropDrawable extends DrawableWrapper {
    private final Point cSI;
    private float mScale;

    @Override // def.bge, android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
    }

    @Override // def.bge, android.graphics.drawable.Drawable
    public void setHotspotBounds(int i, int i2, int i3, int i4) {
    }

    public bgd(@NonNull Drawable drawable) {
        super(drawable);
        this.mScale = 0.0f;
        this.cSI = new Point();
    }

    public bgd(@NonNull Drawable drawable, float f) {
        super(drawable);
        this.mScale = 0.0f;
        this.cSI = new Point();
        setScale(f);
    }

    @Override // def.bge
    public void setWrappedDrawable(Drawable drawable) {
        super.setWrappedDrawable(drawable);
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        Rect bounds = drawable.getBounds();
        if (intrinsicWidth <= 0 || intrinsicHeight <= 0 || bounds.width() > 0 || bounds.height() > 0) {
            return;
        }
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
    }

    public void bL(int i, int i2) {
        this.mDrawable.setBounds(0, 0, i, i2);
    }

    public void setOffset(int i, int i2) {
        this.cSI.set(i, i2);
    }

    public void setScale(float f) {
        this.mScale = f;
    }

    @Override // def.bge, android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.mDrawable.getBounds().width();
    }

    @Override // def.bge, android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.mDrawable.getBounds().height();
    }

    @Override // def.bge, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        int width = this.mDrawable.getBounds().width();
        int height = this.mDrawable.getBounds().height();
        if (width > 0 || height > 0) {
            int width2 = getBounds().width();
            int height2 = getBounds().height();
            if (width2 <= 0 || height2 <= 0) {
                return;
            }
            float f = this.mScale;
            if (f <= 0.0f) {
                f = this.cSI.x == 0 ? (width * 1.0f) / width2 : (height * 1.0f) / height2;
            }
            canvas.save();
            canvas.translate(-this.cSI.x, -this.cSI.y);
            float f2 = 1.0f / f;
            canvas.scale(f2, f2);
            this.mDrawable.draw(canvas);
            canvas.restore();
        }
    }
}
