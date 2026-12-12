/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anr
 * 原始类名 : PauseAllMarker
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.os.RemoteException;
import java.io.File;
import java.io.IOException;

/* compiled from: PauseAllMarker.java */
/* loaded from: classes3.dex */
public class PauseAllMarker implements Handler.Callback {
    private static final String bwE = ".filedownloader_pause_all_marker.b";
    private static File bwF;
    private static final Long bwG = 1000L;
    private static final int bwH = 0;
    private HandlerThread bwI;
    private Handler bwJ;
    private final aos bwK;

    public anr(aos aosVar) {
        this.bwK = aosVar;
    }

    public static void Ts() {
        File Tt = Tt();
        if (!Tt.getParentFile().exists()) {
            Tt.getParentFile().mkdirs();
        }
        if (Tt.exists()) {
            apc.d(anr.class, "marker file " + Tt.getAbsolutePath() + " exists", new Object[0]);
            return;
        }
        try {
            apc.c(anr.class, "create marker file" + Tt.getAbsolutePath() + " " + Tt.createNewFile(), new Object[0]);
        } catch (IOException e) {
            apc.a(anr.class, "create marker file failed", e);
        }
    }

    private static File Tt() {
        if (bwF == null) {
            bwF = new File(apb.getAppContext().getCacheDir() + File.separator + bwE);
        }
        return bwF;
    }

    private static boolean isMarked() {
        return Tt().exists();
    }

    public static void Tu() {
        File Tt = Tt();
        if (Tt.exists()) {
            apc.c(anr.class, "delete marker file " + Tt.delete(), new Object[0]);
        }
    }

    public void Tv() {
        this.bwI = new HandlerThread("PauseAllChecker");
        this.bwI.start();
        this.bwJ = new Handler(this.bwI.getLooper(), this);
        this.bwJ.sendEmptyMessageDelayed(0, bwG.longValue());
    }

    public void Tw() {
        this.bwJ.removeMessages(0);
        this.bwI.quit();
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        try {
            if (isMarked()) {
                try {
                    this.bwK.SS();
                } catch (RemoteException e) {
                    apc.a(this, e, "pause all failed", new Object[0]);
                }
            }
            this.bwJ.sendEmptyMessageDelayed(0, bwG.longValue());
            return true;
        } finally {
            Tu();
        }
    }
}
