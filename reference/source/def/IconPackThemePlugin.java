/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfj
 * 原始类名 : IconPackThemePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.ArrayMap;
import android.util.SparseArray;
import android.util.SparseIntArray;
import java.io.InputStream;

/* compiled from: IconPackThemePlugin.java */
/* loaded from: classes3.dex */
public class IconPackThemePlugin extends AbsThemePlugin {
    private static final String TAG = "IconPackXTheme";
    private Bitmap cRA;
    private Bitmap cRB;
    SparseArray<String> cRC;
    int cRt;
    int cRu;
    int cRv;
    int cRw;
    ArrayMap<ComponentName, SparseIntArray> cRx;
    ArrayMap<ComponentName, Integer> cRy;
    private Bitmap cRz;
    String mPackageName;
    Resources mResources;
    float mIconScale = 1.0f;
    private ComponentName cRD = ComponentName.unflattenFromString("com.android.calendar/com.android.calendar.AllInOneActivity");

    @Override // def.bew
    public Bitmap atn() {
        return null;
    }

    @Override // def.bew
    public InputStream ato() {
        return null;
    }

    @Override // def.beq, def.bew
    public boolean a(@NonNull Context context, bfa bfaVar) {
        super.a(context, bfaVar);
        if (!bfi.a(context.getApplicationContext(), bfaVar.packageName, this)) {
            bfn.e(TAG, "onCreate parseIconPack error pkg=" + bfaVar.packageName);
            return false;
        }
        bfaVar.versionCode = this.cRt;
        bfn.d(TAG, "onCreate... info=" + bfaVar);
        return true;
    }

    @Override // def.bew
    public void onDestroy() {
        a(this.cRz, this.cRB, this.cRA);
        this.cRz = null;
        this.cRB = null;
        this.cRA = null;
    }

    @Override // def.bew
    public Resources atm() {
        return this.mResources;
    }

    @Override // def.bew
    public Bitmap a(@Nullable ComponentName componentName, int i) {
        int i2;
        SparseIntArray sparseIntArray = this.cRx.get(componentName);
        if (sparseIntArray == null || (i2 = sparseIntArray.get(i - 1)) == 0) {
            return null;
        }
        return bfd.b(this.mResources, i2);
    }

    @Override // def.bew
    public Bitmap nH(int i) {
        return a(this.cRD, i);
    }

    @Override // def.beq, def.bew
    public boolean atl() {
        return !this.cRx.isEmpty();
    }

    @Override // def.bew
    public Bitmap f(@NonNull ComponentName componentName) {
        Integer num = this.cRy.get(componentName);
        if (num == null || num.intValue() == 0) {
            return null;
        }
        return bfd.b(this.mResources, num.intValue());
    }

    @Override // def.bew
    public Bitmap a(@NonNull Bitmap bitmap, @Nullable ComponentName componentName) {
        Bitmap atw = atw();
        Bitmap atv = atv();
        Bitmap atx = atx();
        float f = this.mIconScale;
        if (atw != null) {
            Bitmap a = a(bitmap, atw, f);
            bitmap.recycle();
            bitmap = a;
        }
        if (atv != null) {
            Bitmap b = b(bitmap, atv);
            bitmap.recycle();
            bitmap = b;
        }
        if (atx == null) {
            return bitmap;
        }
        Bitmap a2 = a(atx, bitmap, 1.0f);
        bitmap.recycle();
        return a2;
    }

    private Bitmap atv() {
        if (!bfd.E(this.cRB) && this.cRw != 0) {
            this.cRB = bfd.b(atm(), this.cRw);
        }
        return this.cRB;
    }

    private Bitmap atw() {
        if (!bfd.E(this.cRz) && this.cRu != 0) {
            this.cRz = bfd.b(atm(), this.cRu);
        }
        return this.cRz;
    }

    private Bitmap atx() {
        if (!bfd.E(this.cRA) && this.cRv != 0) {
            this.cRA = bfd.b(atm(), this.cRv);
        }
        return this.cRA;
    }

    private static Bitmap b(@NonNull Bitmap bitmap, @NonNull Bitmap bitmap2) {
        int min = Math.min(bitmap.getWidth(), bitmap2.getWidth());
        int min2 = Math.min(bitmap.getHeight(), bitmap2.getHeight());
        Paint paint = new Paint(2);
        paint.setAntiAlias(true);
        Bitmap createBitmap = Bitmap.createBitmap(min, min2, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Rect rect = new Rect(0, 0, min, min2);
        Rect rect2 = new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight());
        canvas.drawBitmap(bitmap, rect2, rect, paint);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        rect2.set(0, 0, bitmap2.getWidth(), bitmap2.getHeight());
        canvas.drawBitmap(bitmap2, rect2, rect, paint);
        canvas.setBitmap(null);
        return createBitmap;
    }

    private static Bitmap a(@NonNull Bitmap bitmap, Bitmap bitmap2, float f) {
        int width = bitmap2.getWidth();
        int height = bitmap2.getHeight();
        Paint paint = new Paint(2);
        paint.setAntiAlias(true);
        Bitmap createBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.drawBitmap(bitmap2, 0.0f, 0.0f, paint);
        int i = (int) (width * f);
        int i2 = (int) (height * f);
        int i3 = (width - i) / 2;
        int i4 = (height - i2) / 2;
        canvas.drawBitmap(bitmap, new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), new Rect(i3, i4, i + i3, i2 + i4), paint);
        canvas.setBitmap(null);
        return createBitmap;
    }
}
