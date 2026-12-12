/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcj
 * 原始类名 : MediaReadTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.os.AsyncTask;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.AlbumFolder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: MediaReadTask.java */
/* loaded from: classes3.dex */
public class MediaReadTask extends AsyncTask<ArrayList<AlbumFile>, Void, ArrayList<AlbumFolder>> {
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cDY;
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cEj;
    private boolean cEl;
    private int cFb;
    private a cFc;
    private List<AlbumFile> cFd;
    private List<AlbumFile> cFe;
    private com.mimikko.mimikkoui.photo_process.album.e<String> cFf;
    private Dialog cFg;
    private Context mContext;

    /* compiled from: MediaReadTask.java */
    public interface R {
        void A(ArrayList<AlbumFolder> arrayList);
    }

    public bcj(Context context, int i, a aVar, List<AlbumFile> list, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3, boolean z) {
        this.mContext = context;
        this.cFb = i;
        this.cFc = aVar;
        this.cFd = list;
        this.cEj = eVar;
        this.cFf = eVar2;
        this.cDY = eVar3;
        this.cEl = z;
        this.cFg = new LoadingDialog(context);
    }

    public bcj(Context context, int i, a aVar, List<AlbumFile> list, List<AlbumFile> list2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3, boolean z) {
        this.mContext = context;
        this.cFb = i;
        this.cFc = aVar;
        this.cFd = list;
        this.cFe = list2;
        this.cEj = eVar;
        this.cFf = eVar2;
        this.cDY = eVar3;
        this.cEl = z;
        this.cFg = new LoadingDialog(context);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        Activity activity = (Activity) this.mContext;
        if (activity == null || activity.isFinishing() || this.cFg.isShowing()) {
            return;
        }
        this.cFg.show();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* renamed from: z, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(ArrayList<AlbumFolder> arrayList) {
        Activity activity = (Activity) this.mContext;
        if (activity != null && !activity.isFinishing() && this.cFg.isShowing()) {
            this.cFg.dismiss();
        }
        this.cFc.A(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    @SafeVarargs
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public final ArrayList<AlbumFolder> doInBackground(ArrayList<AlbumFile>... arrayListArr) {
        ArrayList<AlbumFolder> aqJ;
        bcl bclVar = new MimikkoMediaReader(this.mContext, this.cFe, this.cEj, this.cFf, this.cDY, this.cEl);
        switch (this.cFb) {
            case 0:
                aqJ = bclVar.aqJ();
                break;
            case 1:
                aqJ = bclVar.aqK();
                break;
            default:
                aqJ = bclVar.aqL();
                break;
        }
        ArrayList<AlbumFile> arrayList = arrayListArr[0];
        if (arrayList != null && arrayList.size() > 0) {
            ArrayList<AlbumFile> aqd = aqJ.get(0).aqd();
            Iterator<AlbumFile> it = arrayList.iterator();
            while (it.hasNext()) {
                AlbumFile next = it.next();
                for (int i = 0; i < aqd.size(); i++) {
                    AlbumFile albumFile = aqd.get(i);
                    if (next.equals(albumFile)) {
                        albumFile.setChecked(true);
                        this.cFd.add(albumFile);
                    }
                }
            }
        }
        return aqJ;
    }

    @Override // android.os.AsyncTask
    protected void onCancelled() {
        super.onCancelled();
        Activity activity = (Activity) this.mContext;
        if (activity == null || activity.isFinishing() || !this.cFg.isShowing()) {
            return;
        }
        this.cFg.dismiss();
    }
}
