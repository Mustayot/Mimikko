/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bdr
 * 原始类名 : BitmapCropTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bdr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.media.ExifInterface;
import android.os.AsyncTask;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.File;
import java.io.FileOutputStream;

/* compiled from: BitmapCropTask.java */
/* loaded from: classes3.dex */
public class BitmapCropTask extends AsyncTask<Void, Void, a> {
    private float LK;
    private final Bitmap.CompressFormat cHV;
    private final int cHW;
    private final String cHX;
    private final int cIR;
    private final int cIS;
    private final RectF cIY;
    private final RectF cIZ;
    private float cJa;
    private bdq cJb;
    private Bitmap cJc;
    private final String cJd;
    private final bdl cJe;
    private int cJf;
    private int cJg;

    /* compiled from: BitmapCropTask.java */
    static class R {
        final Exception byY;
        final String path;

        a(String str, Exception exc) {
            this.path = str;
            this.byY = exc;
        }
    }

    public bdr(@NonNull Context context, @Nullable Bitmap bitmap, @NonNull com.mimikko.mimikkoui.photo_process.durban.model.c cVar, @NonNull com.mimikko.mimikkoui.photo_process.durban.model.a aVar, @Nullable bdl bdlVar) {
        this.cJb = new LoadingDialog(context);
        this.cJc = bitmap;
        this.cIY = cVar.arS();
        this.cIZ = cVar.arT();
        this.LK = cVar.getCurrentScale();
        this.cJa = cVar.getCurrentAngle();
        this.cIR = aVar.arK();
        this.cIS = aVar.arL();
        this.cHV = aVar.arM();
        this.cHW = aVar.arN();
        this.cJd = aVar.getImagePath();
        this.cHX = aVar.arO();
        this.cJe = bdlVar;
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        if (this.cJb.isShowing()) {
            return;
        }
        this.cJb.show();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(a aVar) {
        if (this.cJb.isShowing()) {
            this.cJb.dismiss();
        }
        if (this.cJe != null) {
            if (aVar.byY == null) {
                this.cJe.i(aVar.path, this.cJf, this.cJg);
            } else {
                this.cJe.z(aVar.byY);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public a doInBackground(Void... voidArr) {
        try {
            return new R(arU(), null);
        } catch (Exception e) {
            return new R(null, e);
        }
    }

    private String arU() throws Exception {
        FileOutputStream fileOutputStream;
        bdy.hG(this.cHX);
        String absolutePath = new File(this.cHX, bdy.c(this.cHV)).getAbsolutePath();
        if (this.cIR > 0 && this.cIS > 0) {
            float width = this.cIY.width() / this.LK;
            float height = this.cIY.height() / this.LK;
            if (width > this.cIR || height > this.cIS) {
                float min = Math.min(this.cIR / width, this.cIS / height);
                Bitmap createScaledBitmap = Bitmap.createScaledBitmap(this.cJc, Math.round(this.cJc.getWidth() * min), Math.round(this.cJc.getHeight() * min), false);
                if (this.cJc != createScaledBitmap) {
                    this.cJc.recycle();
                }
                this.cJc = createScaledBitmap;
                this.LK /= min;
            }
        }
        if (this.cJa != 0.0f) {
            Matrix matrix = new Matrix();
            matrix.setRotate(this.cJa, this.cJc.getWidth() / 2, this.cJc.getHeight() / 2);
            Bitmap createBitmap = Bitmap.createBitmap(this.cJc, 0, 0, this.cJc.getWidth(), this.cJc.getHeight(), matrix, true);
            if (this.cJc != createBitmap) {
                this.cJc.recycle();
            }
            this.cJc = createBitmap;
        }
        int round = Math.round((this.cIY.left - this.cIZ.left) / this.LK);
        int round2 = Math.round((this.cIY.top - this.cIZ.top) / this.LK);
        this.cJf = Math.round(this.cIY.width() / this.LK);
        this.cJg = Math.round(this.cIY.height() / this.LK);
        if (bJ(this.cJf, this.cJg)) {
            Bitmap createBitmap2 = Bitmap.createBitmap(this.cJc, round, round2, this.cJf, this.cJg);
            FileOutputStream fileOutputStream2 = null;
            try {
                try {
                    fileOutputStream = new FileOutputStream(absolutePath);
                } catch (Throwable th) {
                    th = th;
                }
            } catch (Exception unused) {
            }
            try {
                createBitmap2.compress(this.cHV, this.cHW, fileOutputStream);
                createBitmap2.recycle();
                bdy.c(fileOutputStream);
                if (this.cHV.equals(Bitmap.CompressFormat.JPEG)) {
                    bdz.a(new ExifInterface(this.cJd), this.cJf, this.cJg, absolutePath);
                }
            } catch (Exception unused2) {
                throw new StorageError("");
            } catch (Throwable th2) {
                th = th2;
                fileOutputStream2 = fileOutputStream;
                createBitmap2.recycle();
                bdy.c(fileOutputStream2);
                throw th;
            }
        } else {
            bdy.Z(this.cJd, absolutePath);
        }
        if (this.cJc != null && !this.cJc.isRecycled()) {
            this.cJc.recycle();
        }
        return absolutePath;
    }

    private boolean bJ(int i, int i2) {
        int round = Math.round(Math.max(i, i2) / 1000.0f) + 1;
        if (this.cIR > 0 && this.cIS > 0) {
            return true;
        }
        float f = round;
        return Math.abs(this.cIY.left - this.cIZ.left) > f || Math.abs(this.cIY.top - this.cIZ.top) > f || Math.abs(this.cIY.bottom - this.cIZ.bottom) > f || Math.abs(this.cIY.right - this.cIZ.right) > f;
    }
}
