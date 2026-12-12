/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcg
 * 原始类名 : MediaScanner
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.webkit.MimeTypeMap;
import java.util.LinkedList;
import java.util.List;

/* compiled from: MediaScanner.java */
/* loaded from: classes3.dex */
public class MediaScanner implements MediaScannerConnection.MediaScannerConnectionClient {
    private MediaScannerConnection cEG;
    private bch cEH;
    private LinkedList<String[]> cEI;
    private String[] cEJ;
    private int cEK;

    public bcg(Context context) {
        this.cEI = new LinkedList<>();
        this.cEK = 0;
        this.cEG = new MediaScannerConnection(context.getApplicationContext(), this);
    }

    @Deprecated
    public bcg(Context context, bch bchVar) {
        this(context);
        this.cEH = bchVar;
    }

    public boolean isRunning() {
        return this.cEG.isConnected();
    }

    public void ht(String str) {
        f(new String[]{str});
    }

    public void bf(List<String> list) {
        f((String[]) list.toArray(new String[list.size()]));
    }

    public void f(String[] strArr) {
        if (strArr == null || strArr.length <= 0) {
            return;
        }
        this.cEI.add(strArr);
        aqE();
    }

    private void aqE() {
        if (isRunning() || this.cEI.size() <= 0) {
            return;
        }
        this.cEJ = this.cEI.remove(0);
        this.cEG.connect();
    }

    @Override // android.media.MediaScannerConnection.MediaScannerConnectionClient
    public void onMediaScannerConnected() {
        for (String str : this.cEJ) {
            this.cEG.scanFile(str, MimeTypeMap.getSingleton().getMimeTypeFromExtension(MimeTypeMap.getFileExtensionFromUrl(str)));
        }
    }

    @Override // android.media.MediaScannerConnection.OnScanCompletedListener
    public void onScanCompleted(String str, Uri uri) {
        if (this.cEH != null) {
            this.cEH.a(str, uri);
        }
        this.cEK++;
        if (this.cEK == this.cEJ.length) {
            this.cEG.disconnect();
            if (this.cEH != null) {
                this.cEH.g(this.cEJ);
            }
            this.cEK = 0;
            this.cEJ = null;
            aqE();
        }
    }
}
