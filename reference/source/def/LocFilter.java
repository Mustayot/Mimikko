/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arf
 * 原始类名 : LocFilter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import com.autonavi.aps.amapapi.model.AMapLocationServer;

/* compiled from: LocFilter.java */
/* loaded from: classes3.dex */
public final class LocFilter {
    private static arf bEz;
    private AMapLocationServer bEA = null;
    private long c = 0;
    private long d = 0;
    private boolean e = true;
    private int f = 0;

    private arf() {
    }

    public static synchronized arf Wg() {
        arf arfVar;
        synchronized (arf.class) {
            if (bEz == null) {
                bEz = new LocFilter();
            }
            arfVar = bEz;
        }
        return arfVar;
    }

    private AMapLocationServer c(AMapLocationServer aMapLocationServer) {
        int i;
        if (asf.e(aMapLocationServer)) {
            if (!this.e || !arz.b(aMapLocationServer.getTime())) {
                i = this.f;
            } else if (aMapLocationServer.fS() == 5 || aMapLocationServer.fS() == 6) {
                i = 2;
            }
            aMapLocationServer.F(i);
        }
        return aMapLocationServer;
    }

    public static AMapLocationServer d(AMapLocationServer aMapLocationServer) {
        return aMapLocationServer;
    }

    public final void a(boolean z) {
        this.e = z;
    }

    public final synchronized AMapLocationServer b(AMapLocationServer aMapLocationServer) {
        if (asf.e(this.bEA) && asf.e(aMapLocationServer)) {
            if (aMapLocationServer.getTime() == this.bEA.getTime() && aMapLocationServer.getAccuracy() < 300.0f) {
                return aMapLocationServer;
            }
            if (aMapLocationServer.getProvider().equals("gps")) {
                this.c = asf.b();
                this.bEA = aMapLocationServer;
                return this.bEA;
            }
            if (aMapLocationServer.b() != this.bEA.b()) {
                this.c = asf.b();
                this.bEA = aMapLocationServer;
                return this.bEA;
            }
            if (!aMapLocationServer.gf().equals(this.bEA.gf()) && !TextUtils.isEmpty(aMapLocationServer.gf())) {
                this.c = asf.b();
                this.bEA = aMapLocationServer;
                return this.bEA;
            }
            this.f = aMapLocationServer.fS();
            float a = asf.a(aMapLocationServer, this.bEA);
            float accuracy = this.bEA.getAccuracy();
            float accuracy2 = aMapLocationServer.getAccuracy();
            float f = accuracy2 - accuracy;
            long b = asf.b();
            long j = b - this.c;
            if ((accuracy < 101.0f && accuracy2 > 299.0f) || (accuracy > 299.0f && accuracy2 > 299.0f)) {
                if (this.d == 0) {
                    this.d = b;
                } else if (b - this.d > 30000) {
                    this.c = b;
                    this.bEA = aMapLocationServer;
                    this.d = 0L;
                    return this.bEA;
                }
                this.bEA = c(this.bEA);
                return this.bEA;
            }
            if (accuracy2 < 100.0f && accuracy > 299.0f) {
                this.c = b;
                this.bEA = aMapLocationServer;
                this.d = 0L;
                return this.bEA;
            }
            if (accuracy2 <= 299.0f) {
                this.d = 0L;
            }
            if (a < 10.0f && a > 0.1d && accuracy2 > 5.0f) {
                if (f >= -300.0f) {
                    this.bEA = c(this.bEA);
                    return this.bEA;
                }
                if (accuracy / accuracy2 < 2.0f) {
                    this.bEA = c(this.bEA);
                    return this.bEA;
                }
                this.c = b;
                this.bEA = aMapLocationServer;
                return this.bEA;
            }
            if (f < 300.0f) {
                this.c = asf.b();
                this.bEA = aMapLocationServer;
                return this.bEA;
            }
            if (j < 30000) {
                this.bEA = c(this.bEA);
                return this.bEA;
            }
            this.c = asf.b();
            this.bEA = aMapLocationServer;
            return this.bEA;
        }
        this.c = asf.b();
        this.bEA = aMapLocationServer;
        return this.bEA;
    }

    public final synchronized void b() {
        this.bEA = null;
        this.c = 0L;
        this.d = 0L;
    }
}
