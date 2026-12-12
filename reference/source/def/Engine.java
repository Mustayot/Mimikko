/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.yz
 * 原始类名 : Engine
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/yz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* compiled from: Engine.java */
/* loaded from: classes.dex */
final class Engine {
    static final a aSQ = new R();

    private yz() {
    }

    static String a(String str, cel celVar, List<zg> list, String str2, zi ziVar) {
        if (str == null || str.length() == 0) {
            return str;
        }
        if (celVar == null || ziVar == null) {
            StringBuffer stringBuffer = new StringBuffer();
            for (int i = 0; i < str.length(); i++) {
                stringBuffer.append(zb.d(str.charAt(i)));
                if (i != str.length() - 1) {
                    stringBuffer.append(str2);
                }
            }
            return stringBuffer.toString();
        }
        List<ceg> e = ziVar.e(celVar.ac(str));
        Collections.sort(e, aSQ);
        StringBuffer stringBuffer2 = new StringBuffer();
        int i2 = 0;
        int i3 = 0;
        while (i2 < str.length()) {
            if (i3 < e.size() && i2 == e.get(i3).getStart()) {
                String[] a2 = a(e.get(i3).aUL(), list);
                for (int i4 = 0; i4 < a2.length; i4++) {
                    stringBuffer2.append(a2[i4].toUpperCase());
                    if (i4 != a2.length - 1) {
                        stringBuffer2.append(str2);
                    }
                }
                i2 += e.get(i3).size();
                i3++;
            } else {
                stringBuffer2.append(zb.d(str.charAt(i2)));
                i2++;
            }
            if (i2 != str.length()) {
                stringBuffer2.append(str2);
            }
        }
        return stringBuffer2.toString();
    }

    static String[] a(String str, List<zg> list) {
        if (list != null) {
            for (zg zgVar : list) {
                if (zgVar != null && zgVar.GY() != null && zgVar.GY().contains(str)) {
                    return zgVar.cf(str);
                }
            }
        }
        throw new IllegalArgumentException("No pinyin dict contains word: " + str);
    }

    /* compiled from: Engine.java */
    static final class R implements Comparator<ceg> {
        a() {
        }

        @Override // java.util.Comparator
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(ceg cegVar, ceg cegVar2) {
            if (cegVar.getStart() == cegVar2.getStart()) {
                if (cegVar.size() < cegVar2.size()) {
                    return 1;
                }
                return cegVar.size() == cegVar2.size() ? 0 : -1;
            }
            if (cegVar.getStart() < cegVar2.getStart()) {
                return -1;
            }
            return cegVar.getStart() == cegVar2.getStart() ? 0 : 1;
        }
    }
}
