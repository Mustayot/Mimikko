/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bco
 * 原始类名 : ThumbnailBuildTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bco.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Dialog;
import android.content.Context;
import android.os.AsyncTask;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: ThumbnailBuildTask.java */
/* loaded from: classes3.dex */
public class ThumbnailBuildTask extends AsyncTask<Void, Void, ArrayList<AlbumFile>> {
    private ArrayList<AlbumFile> cDV;
    private a cFm;
    private bcp cFn;
    private Dialog mDialog;

    /* compiled from: ThumbnailBuildTask.java */
    public interface R {
        void onThumbnailCallback(ArrayList<AlbumFile> arrayList);
    }

    public bco(Context context, ArrayList<AlbumFile> arrayList, a aVar) {
        this.cDV = arrayList;
        this.cFm = aVar;
        this.mDialog = new LoadingDialog(context);
        this.cFn = new ThumbnailBuilder(context);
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
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public ArrayList<AlbumFile> doInBackground(Void... voidArr) {
        Iterator<AlbumFile> it = this.cDV.iterator();
        while (it.hasNext()) {
            AlbumFile next = it.next();
            int aqc = next.aqc();
            String str = null;
            if (aqc == 1) {
                str = this.cFn.hy(next.getPath());
            } else if (aqc == 2) {
                str = this.cFn.hz(next.getPath());
            }
            next.ho(str);
        }
        return this.cDV;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: z, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(ArrayList<AlbumFile> arrayList) {
        if (this.mDialog.isShowing()) {
            this.mDialog.dismiss();
        }
        this.cFm.onThumbnailCallback(arrayList);
    }
}
