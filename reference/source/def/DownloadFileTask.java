/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blb
 * 原始类名 : DownloadFileTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.Log;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;

/* compiled from: DownloadFileTask.java */
/* loaded from: classes3.dex */
public class DownloadFileTask extends com.mimikko.servant.service.filesystem.task.a {
    public static final String TAG = "DownloadFileTask";
    amm dju;
    amt djv;

    public blb(@NonNull Context context, FileTaskInfo fileTaskInfo) {
        super(context, fileTaskInfo);
        this.djv = new FileDownloadLargeFileListener() { // from class: def.blb.1
            @Override // def.amt
            protected void a(amm ammVar, long j, long j2) {
                bgl.d(blb.TAG, " pending... soFarBytes " + j + " totalBytes " + j2);
            }

            @Override // def.amx
            protected void b(amm ammVar) {
                bgl.d(blb.TAG, " FileDownloadLargeFileListener started ... ");
            }

            @Override // def.amt
            protected void a(amm ammVar, String str, boolean z, long j, long j2) {
                bgl.d(blb.TAG, " connected... soFarBytes " + j + " totalBytes " + j2);
                blb.this.y(j, j2);
            }

            @Override // def.amt
            protected void b(amm ammVar, long j, long j2) {
                bgl.d(blb.TAG, " progress... soFarBytes " + j + " totalBytes " + j2);
                blb.this.y(j, j2);
            }

            @Override // def.amt
            protected void c(amm ammVar, long j, long j2) {
                bgl.d(blb.TAG, " paused... soFarBytes " + j + " totalBytes " + j2);
                blb.this.onPause();
            }

            @Override // def.amx
            protected void d(amm ammVar) {
                bgl.d(blb.TAG, " completed... ");
                blb.this.ga(ammVar.getTargetFilePath());
            }

            @Override // def.amx
            protected void a(amm ammVar, Throwable th) {
                bgl.d(blb.TAG, " error... ");
                blb.this.onError(new Throwable(th));
            }

            @Override // def.amx
            protected void e(amm ammVar) {
                bgl.d(blb.TAG, " warn... ");
            }
        };
        this.dju = anh.Tc().dt(fileTaskInfo.getUrl());
        this.dju.mo302do(fileTaskInfo.ayB());
        this.dju.a(this.djv);
        bgl.d(TAG, " in taskInfo " + fileTaskInfo.toString());
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void ayx() {
        super.ayx();
        onStart();
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void onStart() {
        if (this.dju.Ry()) {
            this.dju.Rx();
        } else {
            this.dju.start();
        }
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void onPause() {
        this.dju.pause();
        super.onPause();
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void onCancel() {
        this.dju.cancel();
        super.onCancel();
    }

    public void ga(String str) {
        Log.d(TAG, " onComplete path + " + str);
        onComplete();
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void onComplete() {
        if (!TextUtils.isEmpty(ayz().getMd5())) {
            String ayB = ayz().ayB();
            String in = bhb.in(ayB);
            bgl.d(TAG, "onDownload check md5 file target.md5=" + ayz().getMd5() + ", file.md5=" + in);
            if (!TextUtils.equals(in, ayz().getMd5())) {
                bgw.deleteFile(ayB);
                onError(new RuntimeException("file md5 is not match url=" + ayz().getUrl() + ", target.md5=" + ayz().getMd5() + ", file.md5=" + in));
                return;
            }
        }
        super.onComplete();
    }
}
