/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bds
 * 原始类名 : BitmapLoadTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bds.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.os.AsyncTask;
import android.support.annotation.NonNull;

/* compiled from: BitmapLoadTask.java */
/* loaded from: classes3.dex */
public class BitmapLoadTask extends AsyncTask<String, Void, a> {
    private final bdq cJb;
    private final int cJh;
    private final int cJi;
    private final bdm cJj;

    /* compiled from: BitmapLoadTask.java */
    static class R {
        final com.mimikko.mimikkoui.photo_process.durban.model.b cJk;
        final Bitmap fC;

        a(Bitmap bitmap, com.mimikko.mimikkoui.photo_process.durban.model.b bVar) {
            this.fC = bitmap;
            this.cJk = bVar;
        }
    }

    public bds(Context context, int i, int i2, bdm bdmVar) {
        this.cJb = new LoadingDialog(context);
        this.cJh = i;
        this.cJi = i2;
        this.cJj = bdmVar;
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
    public void onPostExecute(@NonNull a aVar) {
        if (this.cJb.isShowing()) {
            this.cJb.dismiss();
        }
        if (aVar.fC == null) {
            this.cJj.arD();
        } else {
            this.cJj.a(aVar.fC, aVar.cJk);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: j, reason: merged with bridge method [inline-methods] */
    public a doInBackground(String... strArr) {
        boolean z = false;
        String str = strArr[0];
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(str, options);
        Bitmap bitmap = null;
        if (options.outWidth == -1 || options.outHeight == -1) {
            return new R(null, null);
        }
        options.inSampleSize = bdt.a(options, this.cJh, this.cJi);
        options.inJustDecodeBounds = false;
        while (!z) {
            try {
                bitmap = BitmapFactory.decodeFile(str, options);
                z = true;
            } catch (Throwable unused) {
                options.inSampleSize *= 2;
            }
        }
        int hF = bdt.hF(str);
        int np = bdt.np(hF);
        int nq = bdt.nq(hF);
        com.mimikko.mimikkoui.photo_process.durban.model.b bVar = new com.mimikko.mimikkoui.photo_process.durban.model.b(hF, np, nq);
        Matrix matrix = new Matrix();
        if (np != 0) {
            matrix.preRotate(np);
        }
        if (nq != 1) {
            matrix.postScale(nq, 1.0f);
        }
        if (!matrix.isIdentity()) {
            return new R(bdt.a(bitmap, matrix), bVar);
        }
        return new R(bitmap, bVar);
    }
}
