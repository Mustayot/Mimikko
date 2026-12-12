/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abo
 * 原始类名 : SyncSampleIntersectFinderImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.logging.Logger;

/* compiled from: SyncSampleIntersectFinderImpl.java */
/* loaded from: classes3.dex */
public class SyncSampleIntersectFinderImpl implements FragmentIntersectionFinder {
    private static Logger aKc = Logger.getLogger(abo.class.getName());
    private final int bbp;
    private abb bbq;
    private abf bbr;

    public abo(abb abbVar, abf abfVar, int i) {
        this.bbq = abbVar;
        this.bbr = abfVar;
        this.bbp = i;
    }

    static String c(abf abfVar) {
        we Dh = abfVar.Dk().Dh();
        String type = Dh.getType();
        return (type.equals(wl.aNU) || type.equals(wg.aNU) || type.equals(wl.aNU)) ? ((ud) ahf.b((sv) Dh, "sinf/frma")).CV() : type;
    }

    @Override // def.abk
    public long[] b(abf abfVar) {
        if ("vide".equals(abfVar.getHandler())) {
            if (abfVar.JK() != null && abfVar.JK().length > 0) {
                List<long[]> g = g(this.bbq, abfVar);
                return a(abfVar.JK(), g(abfVar, this.bbq), abfVar.Ka().CE(), (long[][]) g.toArray(new long[g.size()][]));
            }
            throw new RuntimeException("Video Tracks need sync samples. Only tracks other than video may have no sync samples.");
        }
        long j = 1;
        int i = 0;
        if ("soun".equals(abfVar.getHandler())) {
            if (this.bbr == null) {
                for (abf abfVar2 : this.bbq.JX()) {
                    if (abfVar2.JK() != null && "vide".equals(abfVar2.getHandler()) && abfVar2.JK().length > 0) {
                        this.bbr = abfVar2;
                    }
                }
            }
            if (this.bbr != null) {
                long[] b = b(this.bbr);
                int size = this.bbr.JY().size();
                long[] jArr = new long[b.length];
                long j2 = 192000;
                Iterator<abf> it = this.bbq.JX().iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    abf next = it.next();
                    if (c(abfVar).equals(c(next))) {
                        wg wgVar = (wg) next.Dk().Dh();
                        if (wgVar.Ei() < 192000) {
                            long Ei = wgVar.Ei();
                            double d = size;
                            Double.isNaN(r8);
                            Double.isNaN(d);
                            double d2 = r8 / d;
                            long j3 = next.JZ()[0];
                            int i2 = 0;
                            while (i2 < jArr.length) {
                                double d3 = b[i2] - j;
                                Double.isNaN(d3);
                                double d4 = j3;
                                Double.isNaN(d4);
                                jArr[i2] = (long) Math.ceil(d3 * d2 * d4);
                                i2++;
                                j = 1;
                            }
                            j2 = Ei;
                        }
                    }
                }
                wg wgVar2 = (wg) abfVar.Dk().Dh();
                long j4 = abfVar.JZ()[0];
                double Ei2 = wgVar2.Ei();
                double d5 = j2;
                Double.isNaN(Ei2);
                Double.isNaN(d5);
                double d6 = Ei2 / d5;
                if (d6 != Math.rint(d6)) {
                    throw new RuntimeException("Sample rates must be a multiple of the lowest sample rate to create a correct file!");
                }
                while (i < jArr.length) {
                    double d7 = jArr[i];
                    Double.isNaN(d7);
                    double d8 = j4;
                    Double.isNaN(d8);
                    jArr[i] = (long) (((d7 * d6) / d8) + 1.0d);
                    i++;
                }
                return jArr;
            }
            throw new RuntimeException("There was absolutely no Track with sync samples. I can't work with that!");
        }
        for (abf abfVar3 : this.bbq.JX()) {
            if (abfVar3.JK() != null && abfVar3.JK().length > 0) {
                long[] b2 = b(abfVar3);
                int size2 = abfVar3.JY().size();
                long[] jArr2 = new long[b2.length];
                double d9 = size2;
                Double.isNaN(r7);
                Double.isNaN(d9);
                double d10 = r7 / d9;
                while (i < jArr2.length) {
                    double d11 = b2[i] - 1;
                    Double.isNaN(d11);
                    jArr2[i] = ((long) Math.ceil(d11 * d10)) + 1;
                    i++;
                }
                return jArr2;
            }
        }
        throw new RuntimeException("There was absolutely no Track with sync samples. I can't work with that!");
    }

    public static List<long[]> g(abb abbVar, abf abfVar) {
        long[] JK;
        LinkedList linkedList = new LinkedList();
        for (abf abfVar2 : abbVar.JX()) {
            if (abfVar2.getHandler().equals(abfVar.getHandler()) && (JK = abfVar2.JK()) != null && JK.length > 0) {
                linkedList.add(g(abfVar2, abbVar));
            }
        }
        return linkedList;
    }

    public long[] a(long[] jArr, long[] jArr2, long j, long[]... jArr3) {
        LinkedList linkedList;
        LinkedList linkedList2 = new LinkedList();
        LinkedList linkedList3 = new LinkedList();
        for (int i = 0; i < jArr2.length; i++) {
            boolean z = true;
            for (long[] jArr4 : jArr3) {
                z &= Arrays.binarySearch(jArr4, jArr2[i]) >= 0;
            }
            if (z) {
                linkedList2.add(Long.valueOf(jArr[i]));
                linkedList3.add(Long.valueOf(jArr2[i]));
            }
        }
        double size = linkedList2.size();
        double length = jArr.length;
        Double.isNaN(length);
        if (size < length * 0.25d) {
            String str = String.valueOf("") + String.format("%5d - Common:  [", Integer.valueOf(linkedList2.size()));
            Iterator it = linkedList2.iterator();
            while (it.hasNext()) {
                str = String.valueOf(str) + String.format("%10d,", Long.valueOf(((Long) it.next()).longValue()));
            }
            aKc.warning(String.valueOf(str) + "]");
            String str2 = String.valueOf("") + String.format("%5d - In    :  [", Integer.valueOf(jArr.length));
            for (long j2 : jArr) {
                str2 = String.valueOf(str2) + String.format("%10d,", Long.valueOf(j2));
            }
            aKc.warning(String.valueOf(str2) + "]");
            aKc.warning("There are less than 25% of common sync samples in the given track.");
            throw new RuntimeException("There are less than 25% of common sync samples in the given track.");
        }
        double size2 = linkedList2.size();
        double length2 = jArr.length;
        Double.isNaN(length2);
        if (size2 < length2 * 0.5d) {
            aKc.fine("There are less than 50% of common sync samples in the given track. This is implausible but I'm ok to continue.");
        } else if (linkedList2.size() < jArr.length) {
            aKc.finest("Common SyncSample positions vs. this tracks SyncSample positions: " + linkedList2.size() + " vs. " + jArr.length);
        }
        LinkedList linkedList4 = new LinkedList();
        if (this.bbp > 0) {
            Iterator it2 = linkedList2.iterator();
            Iterator it3 = linkedList3.iterator();
            long j3 = -1;
            long j4 = -1;
            while (it2.hasNext() && it3.hasNext()) {
                long longValue = ((Long) it2.next()).longValue();
                long longValue2 = ((Long) it3.next()).longValue();
                if (j4 == j3 || (longValue2 - j4) / j >= this.bbp) {
                    linkedList4.add(Long.valueOf(longValue));
                    j4 = longValue2;
                }
                j3 = -1;
            }
            linkedList = linkedList4;
        } else {
            linkedList = linkedList2;
        }
        long[] jArr5 = new long[linkedList.size()];
        for (int i2 = 0; i2 < jArr5.length; i2++) {
            jArr5[i2] = ((Long) linkedList.get(i2)).longValue();
        }
        return jArr5;
    }

    private static long[] g(abf abfVar, abb abbVar) {
        long[] JK = abfVar.JK();
        long[] jArr = new long[JK.length];
        long h = h(abbVar, abfVar);
        int i = 0;
        long j = 0;
        int i2 = 1;
        while (true) {
            long j2 = i2;
            if (j2 > JK[JK.length - 1]) {
                return jArr;
            }
            if (j2 == JK[i]) {
                jArr[i] = j * h;
                i++;
            }
            j += abfVar.JZ()[i2 - 1];
            i2++;
        }
    }

    private static long h(abb abbVar, abf abfVar) {
        long j = 1;
        for (abf abfVar2 : abbVar.JX()) {
            if (abfVar2.getHandler().equals(abfVar.getHandler()) && abfVar2.Ka().CE() != abfVar.Ka().CE()) {
                j = ahd.p(j, abfVar2.Ka().CE());
            }
        }
        return j;
    }
}
