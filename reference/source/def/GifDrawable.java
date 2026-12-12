/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pi
 * 原始类名 : GifDrawable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.view.Gravity;
import def.GifFrameLoader;
import java.nio.ByteBuffer;

/* compiled from: GifDrawable.java */
/* loaded from: classes.dex */
public class GifDrawable extends Drawable implements Animatable, pm.b {
    private static final int GRAVITY = 119;
    public static final int aGd = -1;
    public static final int aGe = 0;
    private boolean aAx;
    private final a aGf;
    private boolean aGg;
    private boolean aGh;
    private boolean aGi;
    private int aGj;
    private boolean aGk;
    private Rect aGl;
    private int awE;
    private Paint paint;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -2;
    }

    @Deprecated
    public pi(Context context, li liVar, ml mlVar, com.bumptech.glide.load.j<Bitmap> jVar, int i, int i2, Bitmap bitmap) {
        this(context, liVar, jVar, i, i2, bitmap);
    }

    public pi(Context context, li liVar, com.bumptech.glide.load.j<Bitmap> jVar, int i, int i2, Bitmap bitmap) {
        this(new R(new GifFrameLoader(com.bumptech.glide.d.aZ(context), liVar, i, i2, jVar, bitmap)));
    }

    pi(a aVar) {
        this.aGi = true;
        this.aGj = -1;
        this.aGf = (a) rx.checkNotNull(aVar);
    }

    @VisibleForTesting
    pi(pm pmVar, Paint paint) {
        this(new R(pmVar));
        this.paint = paint;
    }

    public int getSize() {
        return this.aGf.aGm.getSize();
    }

    public Bitmap zx() {
        return this.aGf.aGm.zx();
    }

    public void a(com.bumptech.glide.load.j<Bitmap> jVar, Bitmap bitmap) {
        this.aGf.aGm.a(jVar, bitmap);
    }

    public com.bumptech.glide.load.j<Bitmap> zy() {
        return this.aGf.aGm.zy();
    }

    public ByteBuffer getBuffer() {
        return this.aGf.aGm.getBuffer();
    }

    public int getFrameCount() {
        return this.aGf.aGm.getFrameCount();
    }

    public int zz() {
        return this.aGf.aGm.getCurrentIndex();
    }

    private void zA() {
        this.awE = 0;
    }

    public void zB() {
        rx.b(!this.aGg, "You cannot restart a currently running animation.");
        this.aGf.aGm.zL();
        start();
    }

    @Override // android.graphics.drawable.Animatable
    public void start() {
        this.aGh = true;
        zA();
        if (this.aGi) {
            zC();
        }
    }

    @Override // android.graphics.drawable.Animatable
    public void stop() {
        this.aGh = false;
        zD();
    }

    private void zC() {
        rx.b(!this.aAx, "You cannot start a recycled Drawable. Ensure thatyou clear any references to the Drawable when clearing the corresponding request.");
        if (this.aGf.aGm.getFrameCount() == 1) {
            invalidateSelf();
        } else {
            if (this.aGg) {
                return;
            }
            this.aGg = true;
            this.aGf.aGm.a(this);
            invalidateSelf();
        }
    }

    private void zD() {
        this.aGg = false;
        this.aGf.aGm.b(this);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z, boolean z2) {
        rx.b(!this.aAx, "Cannot change the visibility of a recycled resource. Ensure that you unset the Drawable from your View before changing the View's visibility.");
        this.aGi = z;
        if (!z) {
            zD();
        } else if (this.aGh) {
            zC();
        }
        return super.setVisible(z, z2);
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.aGf.aGm.getWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.aGf.aGm.getHeight();
    }

    @Override // android.graphics.drawable.Animatable
    public boolean isRunning() {
        return this.aGg;
    }

    void bi(boolean z) {
        this.aGg = z;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        this.aGk = true;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(@NonNull Canvas canvas) {
        if (this.aAx) {
            return;
        }
        if (this.aGk) {
            Gravity.apply(119, getIntrinsicWidth(), getIntrinsicHeight(), getBounds(), zE());
            this.aGk = false;
        }
        canvas.drawBitmap(this.aGf.aGm.zI(), (Rect) null, zE(), getPaint());
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        getPaint().setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        getPaint().setColorFilter(colorFilter);
    }

    private Rect zE() {
        if (this.aGl == null) {
            this.aGl = new Rect();
        }
        return this.aGl;
    }

    private Paint getPaint() {
        if (this.paint == null) {
            this.paint = new Paint(2);
        }
        return this.paint;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private Drawable.Callback zF() {
        Drawable.Callback callback = getCallback();
        while (callback instanceof Drawable) {
            callback = ((Drawable) callback).getCallback();
        }
        return callback;
    }

    @Override // def.pm.b
    public void zG() {
        if (zF() == null) {
            stop();
            invalidateSelf();
            return;
        }
        invalidateSelf();
        if (zz() == getFrameCount() - 1) {
            this.awE++;
        }
        if (this.aGj == -1 || this.awE < this.aGj) {
            return;
        }
        stop();
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable.ConstantState getConstantState() {
        return this.aGf;
    }

    public void recycle() {
        this.aAx = true;
        this.aGf.aGm.clear();
    }

    boolean isRecycled() {
        return this.aAx;
    }

    public void cM(int i) {
        if (i <= 0 && i != -1 && i != 0) {
            throw new IllegalArgumentException("Loop count must be greater than 0, or equal to GlideDrawable.LOOP_FOREVER, or equal to GlideDrawable.LOOP_INTRINSIC");
        }
        if (i == 0) {
            int wA = this.aGf.aGm.wA();
            if (wA == 0) {
                wA = -1;
            }
            this.aGj = wA;
            return;
        }
        this.aGj = i;
    }

    /* compiled from: GifDrawable.java */
    static final class R extends Drawable.ConstantState {

        @VisibleForTesting
        final pm aGm;

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return 0;
        }

        a(pm pmVar) {
            this.aGm = pmVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        @NonNull
        public Drawable newDrawable(Resources resources) {
            return newDrawable();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        @NonNull
        public Drawable newDrawable() {
            return new GifDrawable(this);
        }
    }
}
