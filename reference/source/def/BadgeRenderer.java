/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gt
 * 原始类名 : BadgeRenderer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.Shader;
import android.support.annotation.Nullable;
import android.util.SparseArray;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.IconPalette;
import com.android.launcher3.graphics.ShadowGenerator;

/* compiled from: BadgeRenderer.java */
/* loaded from: classes3.dex */
public class BadgeRenderer {
    private static final boolean RF = true;
    private static final float RG = 0.38f;
    private static final float RH = 0.12f;
    private static final float RI = 0.26f;
    private static final float RJ = 0.02f;
    private static final float RK = 0.05f;
    private static final float RL = 0.06f;
    private static final float RM = 0.6f;
    private final int RN;
    private final int RO;
    private final int RP;
    private final int RQ;
    private final a RR;
    private final a RS;
    private final Paint RT = new Paint(1);
    private final Paint RU = new Paint(3);
    private final SparseArray<Bitmap> RV;
    private final Context mContext;
    private final int mOffset;
    private final int mSize;

    public gt(Context context, int i) {
        this.mContext = context;
        Resources resources = context.getResources();
        float f = i;
        this.mSize = (int) (RG * f);
        this.RN = (int) (RH * f);
        this.mOffset = (int) (RJ * f);
        this.RP = (int) (RK * f);
        this.RQ = (int) (RL * f);
        this.RT.setTextSize(f * RI);
        this.RT.setTextAlign(Paint.Align.CENTER);
        this.RR = new R(resources.getDimensionPixelSize(ba.g.badge_small_padding));
        this.RS = new R(resources.getDimensionPixelSize(ba.g.badge_large_padding));
        Rect rect = new Rect();
        this.RT.getTextBounds("0", 0, 1, rect);
        this.RO = rect.height();
        this.RV = new SparseArray<>(3);
    }

    public void a(Canvas canvas, IconPalette iconPalette, @Nullable gs gsVar, Rect rect, float f, Point point) {
        this.RT.setColor(iconPalette.textColor);
        a aVar = (gsVar == null || !gsVar.oJ()) ? this.RS : this.RR;
        if (gsVar != null) {
            gsVar.a(this.mContext, iconPalette.backgroundColor, this.mSize, aVar.mPadding);
        }
        int length = (gsVar == null ? "0" : String.valueOf(gsVar.oH())).length();
        int i = this.mSize;
        Bitmap bitmap = this.RV.get(length);
        if (bitmap == null) {
            bitmap = new ShadowGenerator.Builder(-1).setupBlurForSize(this.mSize).createPill(i, this.mSize);
            this.RV.put(length, bitmap);
        }
        canvas.save();
        float f2 = com.android.launcher3.folder.f.aat == 1 ? 0.6f : 1.0f;
        float f3 = f * 0.6f;
        canvas.translate((rect.right - ((i / 2) * f2)) + Math.min(this.mOffset, point.x), (rect.top + ((this.mSize / 2) * f2)) - Math.min(this.mOffset, point.y));
        canvas.scale(f3, f3);
        this.RU.setColorFilter(iconPalette.backgroundColorMatrixFilter);
        int height = bitmap.getHeight();
        this.RU.setColorFilter(iconPalette.saturatedBackgroundColorMatrixFilter);
        float f4 = (-height) / 2;
        canvas.drawBitmap(bitmap, f4, f4, this.RU);
        canvas.restore();
    }

    /* compiled from: BadgeRenderer.java */
    private class R {
        private final Bitmap RW;
        private final int mPadding;
        private final Paint mPaint = new Paint(7);

        public a(int i) {
            this.mPadding = i;
            this.RW = Bitmap.createBitmap(gt.this.mSize, gt.this.mSize, Bitmap.Config.ALPHA_8);
            Canvas canvas = new Canvas();
            canvas.setBitmap(this.RW);
            canvas.drawCircle(gt.this.mSize / 2, gt.this.mSize / 2, (gt.this.mSize / 2) - i, this.mPaint);
        }

        public void a(Shader shader, Canvas canvas) {
            this.mPaint.setShader(shader);
            canvas.drawBitmap(this.RW, (-gt.this.mSize) / 2, (-gt.this.mSize) / 2, this.mPaint);
            this.mPaint.setShader(null);
        }
    }
}
