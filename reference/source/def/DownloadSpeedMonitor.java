/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amo
 * 原始类名 : DownloadSpeedMonitor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.SystemClock;
import def.IDownloadSpeed;

/* compiled from: DownloadSpeedMonitor.java */
/* loaded from: classes3.dex */
public class DownloadSpeedMonitor implements IDownloadSpeed.a, ani.b {
    private long buL;
    private long buM;
    private long buN;
    private int buO;
    private long buP;
    private int buQ = 1000;
    private long mStartTime;

    @Override // def.ani.b
    public void bE(long j) {
        this.mStartTime = SystemClock.uptimeMillis();
        this.buN = j;
    }

    @Override // def.ani.b
    public void bF(long j) {
        if (this.mStartTime <= 0) {
            return;
        }
        long j2 = j - this.buN;
        this.buL = 0L;
        long uptimeMillis = SystemClock.uptimeMillis() - this.mStartTime;
        if (uptimeMillis <= 0) {
            this.buO = (int) j2;
        } else {
            this.buO = (int) (j2 / uptimeMillis);
        }
    }

    @Override // def.ani.b
    public void bG(long j) {
        if (this.buQ <= 0) {
            return;
        }
        boolean z = true;
        if (this.buL != 0) {
            long uptimeMillis = SystemClock.uptimeMillis() - this.buL;
            if (uptimeMillis >= this.buQ || (this.buO == 0 && uptimeMillis > 0)) {
                this.buO = (int) ((j - this.buM) / uptimeMillis);
                this.buO = Math.max(0, this.buO);
            } else {
                z = false;
            }
        }
        if (z) {
            this.buM = j;
            this.buL = SystemClock.uptimeMillis();
        }
    }

    @Override // def.ani.b
    public void reset() {
        this.buO = 0;
        this.buL = 0L;
    }

    @Override // def.ani.a
    public int RM() {
        return this.buO;
    }

    @Override // def.ani.a
    public void hO(int i) {
        this.buQ = i;
    }
}
