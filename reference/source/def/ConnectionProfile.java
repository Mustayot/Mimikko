/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aoe
 * 原始类名 : ConnectionProfile
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aoe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.net.ProtocolException;

/* compiled from: ConnectionProfile.java */
/* loaded from: classes3.dex */
public class ConnectionProfile {
    static final int bxJ = -1;
    final long bxK;
    final long bxL;
    final long bxM;
    private final boolean bxN;
    private final boolean bxO;
    final long contentLength;

    private aoe() {
        this.bxK = 0L;
        this.bxL = 0L;
        this.bxM = 0L;
        this.contentLength = 0L;
        this.bxN = false;
        this.bxO = true;
    }

    private aoe(long j, long j2, long j3, long j4) {
        this(j, j2, j3, j4, false);
    }

    private aoe(long j, long j2, long j3, long j4, boolean z) {
        if ((j != 0 || j3 != 0) && z) {
            throw new IllegalArgumentException();
        }
        this.bxK = j;
        this.bxL = j2;
        this.bxM = j3;
        this.contentLength = j4;
        this.bxN = z;
        this.bxO = false;
    }

    public void d(anv anvVar) throws ProtocolException {
        String h;
        if (this.bxN) {
            return;
        }
        if (this.bxO && apd.Vw().bBE) {
            anvVar.du("HEAD");
        }
        if (this.bxM == -1) {
            h = apf.h("bytes=%d-", Long.valueOf(this.bxL));
        } else {
            h = apf.h("bytes=%d-%d", Long.valueOf(this.bxL), Long.valueOf(this.bxM));
        }
        anvVar.addHeader(HttpHeaders.RANGE, h);
    }

    public String toString() {
        return apf.h("range[%d, %d) current offset[%d]", Long.valueOf(this.bxK), Long.valueOf(this.bxM), Long.valueOf(this.bxL));
    }

    /* compiled from: ConnectionProfile.java */
    public static class R {
        public static aoe TM() {
            return new ConnectionProfile();
        }

        public static aoe TN() {
            return new ConnectionProfile(0L, 0L, 0L, 0L, true);
        }

        public static aoe bI(long j) {
            return new ConnectionProfile(0L, 0L, -1L, j);
        }

        public static aoe d(long j, long j2, long j3) {
            return new ConnectionProfile(j, j2, -1L, j3);
        }

        public static aoe a(long j, long j2, long j3, long j4) {
            return new ConnectionProfile(j, j2, j3, j4);
        }
    }
}
