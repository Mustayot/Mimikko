/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arj
 * 原始类名 : CellAgeEstimator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.HashMap;

/* compiled from: CellAgeEstimator.java */
/* loaded from: classes3.dex */
public final class CellAgeEstimator {
    private HashMap<Long, ark> a = new HashMap<>();
    private long b = 0;

    private static long bg(int i, int i2) {
        return (i2 & 65535) | ((i & 65535) << 32);
    }

    public final long a(ark arkVar) {
        int a;
        int b;
        long bg;
        if (arkVar == null || !arkVar.o) {
            return 0L;
        }
        HashMap<Long, ark> hashMap = this.a;
        switch (arkVar.k) {
            case 1:
            case 3:
            case 4:
                a = arkVar.a();
                b = arkVar.b();
                bg = bg(a, b);
                break;
            case 2:
                a = arkVar.c();
                b = arkVar.d();
                bg = bg(a, b);
                break;
            default:
                bg = 0;
                break;
        }
        ark arkVar2 = hashMap.get(Long.valueOf(bg));
        if (arkVar2 == null) {
            arkVar.m = asf.b();
            hashMap.put(Long.valueOf(bg), arkVar);
            return 0L;
        }
        if (arkVar2.e() != arkVar.e()) {
            arkVar.m = asf.b();
            hashMap.put(Long.valueOf(bg), arkVar);
            return 0L;
        }
        arkVar.m = arkVar2.m;
        hashMap.put(Long.valueOf(bg), arkVar);
        return (asf.b() - arkVar2.m) / 1000;
    }

    public final void a() {
        this.a.clear();
        this.b = 0L;
    }

    public final void r(ArrayList<? extends Cgi> arrayList) {
        int a;
        int b;
        int i;
        int i2;
        if (arrayList != null) {
            long b2 = asf.b();
            if (this.b <= 0 || b2 - this.b >= 60000) {
                HashMap<Long, ark> hashMap = this.a;
                int size = arrayList.size();
                long j = 0;
                for (int i3 = 0; i3 < size; i3++) {
                    ark arkVar = arrayList.get(i3);
                    if (arkVar.o) {
                        switch (arkVar.k) {
                            case 1:
                            case 3:
                            case 4:
                                i = arkVar.c;
                                i2 = arkVar.d;
                                break;
                            case 2:
                                i = arkVar.h;
                                i2 = arkVar.i;
                                break;
                        }
                        j = bg(i, i2);
                        ark arkVar2 = hashMap.get(Long.valueOf(j));
                        if (arkVar2 != null) {
                            if (arkVar2.e() == arkVar.e()) {
                                arkVar.m = arkVar2.m;
                            } else {
                                arkVar.m = b2;
                                continue;
                            }
                        }
                    }
                }
                hashMap.clear();
                int size2 = arrayList.size();
                for (int i4 = 0; i4 < size2; i4++) {
                    ark arkVar3 = arrayList.get(i4);
                    if (arkVar3.o) {
                        switch (arkVar3.k) {
                            case 1:
                            case 3:
                            case 4:
                                a = arkVar3.a();
                                b = arkVar3.b();
                                break;
                            case 2:
                                a = arkVar3.c();
                                b = arkVar3.d();
                                break;
                        }
                        j = bg(a, b);
                        hashMap.put(Long.valueOf(j), arkVar3);
                        continue;
                    }
                }
                this.b = b2;
            }
        }
    }
}
