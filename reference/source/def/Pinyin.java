/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.zb
 * 原始类名 : Pinyin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/zb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: Pinyin.java */
/* loaded from: classes.dex */
public final class Pinyin {
    static cel aSS;
    static zi aST;
    static List<zg> aSU;

    private zb() {
    }

    public static void a(a aVar) {
        if (aVar == null) {
            aSU = null;
            aSS = null;
            aST = null;
        } else if (aVar.valid()) {
            aSU = Collections.unmodifiableList(aVar.GX());
            aSS = zj.K(aVar.GX());
            aST = aVar.GW();
        }
    }

    public static void a(zg zgVar) {
        if (zgVar == null || zgVar.GY() == null || zgVar.GY().size() == 0) {
            return;
        }
        a(new R(aSU).b(zgVar));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static a GV() {
        return new R(null);
    }

    public static String C(String str, String str2) {
        return yz.a(str, aSS, aSU, str2, aST);
    }

    public static String d(char c) {
        if (e(c)) {
            return c == 12295 ? "LING" : zf.aTd[f(c)];
        }
        return String.valueOf(c);
    }

    public static boolean e(char c) {
        return (19968 <= c && c <= 40869 && f(c) > 0) || 12295 == c;
    }

    private static int f(char c) {
        int i = c - 19968;
        if (i >= 0 && i < 7000) {
            return a(zc.aSV, zc.aSW, i);
        }
        if (7000 <= i && i < 14000) {
            return a(zd.aSV, zd.aSW, i - 7000);
        }
        return a(ze.aSV, ze.aSW, i - 14000);
    }

    private static short a(byte[] bArr, byte[] bArr2, int i) {
        int i2 = i % 8;
        short s = (short) (bArr2[i] & com.liulishuo.filedownloader.model.b.bAr);
        return (bArr[i / 8] & zf.aTb[i2]) != 0 ? (short) (s | 256) : s;
    }

    /* compiled from: Pinyin.java */
    public static final class R {
        zi aST;
        List<zg> aSU;

        private a(List<zg> list) {
            if (list != null) {
                this.aSU = new ArrayList(list);
            }
            this.aST = new ForwardLongestSelector();
        }

        public a b(zg zgVar) {
            if (zgVar != null) {
                if (this.aSU == null) {
                    this.aSU = new ArrayList();
                    this.aSU.add(zgVar);
                } else if (!this.aSU.contains(zgVar)) {
                    this.aSU.add(zgVar);
                }
            }
            return this;
        }

        boolean valid() {
            return (GX() == null || GW() == null) ? false : true;
        }

        zi GW() {
            return this.aST;
        }

        List<zg> GX() {
            return this.aSU;
        }
    }
}
