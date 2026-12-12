/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcn
 * 原始类名 : PathConvertTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Dialog;
import android.content.Context;
import android.os.AsyncTask;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;

/* compiled from: PathConvertTask.java */
/* loaded from: classes3.dex */
public class PathConvertTask extends AsyncTask<String, Void, AlbumFile> {
    private a cFk;
    private bcm cFl;
    private Dialog mDialog;

    /* compiled from: PathConvertTask.java */
    public interface R {
        void d(AlbumFile albumFile);
    }

    public bcn(Context context, a aVar, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3) {
        this.mDialog = new LoadingDialog(context);
        this.cFk = aVar;
        this.cFl = new PathConversion(eVar, eVar2, eVar3);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        if (this.mDialog.isShowing()) {
            return;
        }
        this.mDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: h, reason: merged with bridge method [inline-methods] */
    public AlbumFile doInBackground(String... strArr) {
        return this.cFl.hx(strArr[0]);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(AlbumFile albumFile) {
        if (this.mDialog.isShowing()) {
            this.mDialog.dismiss();
        }
        this.cFk.d(albumFile);
    }
}
