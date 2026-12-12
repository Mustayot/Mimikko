/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cld
 * 原始类名 : AndroidLoggerFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cld.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* compiled from: AndroidLoggerFactory.java */
/* loaded from: classes3.dex */
class AndroidLoggerFactory implements ILoggerFactory {
    static final String efV = "null";
    static final int efW = 23;
    private final ConcurrentMap<String, ckk> efX = new ConcurrentHashMap();

    cld() {
    }

    @Override // def.cki
    public ckk pG(String str) {
        String pQ = pQ(str);
        ckk ckkVar = this.efX.get(pQ);
        if (ckkVar != null) {
            return ckkVar;
        }
        clc clcVar = new AndroidLoggerAdapter(pQ);
        ckk putIfAbsent = this.efX.putIfAbsent(pQ, clcVar);
        return putIfAbsent == null ? clcVar : putIfAbsent;
    }

    static String pQ(String str) {
        if (str == null) {
            return efV;
        }
        int length = str.length();
        if (length <= 23) {
            return str;
        }
        StringBuilder sb = new StringBuilder(26);
        int i = 0;
        int i2 = 0;
        do {
            int indexOf = str.indexOf(46, i);
            if (indexOf == -1) {
                int i3 = length - i;
                if (i2 == 0 || i2 + i3 > 23) {
                    return pR(str);
                }
                sb.append((CharSequence) str, i, length);
                return sb.toString();
            }
            sb.append(str.charAt(i));
            if (indexOf - i > 1) {
                sb.append('*');
            }
            sb.append('.');
            i = indexOf + 1;
            i2 = sb.length();
        } while (i2 <= 23);
        return pR(str);
    }

    private static String pR(String str) {
        int length = str.length();
        int lastIndexOf = str.lastIndexOf(46);
        if (lastIndexOf != -1) {
            int i = lastIndexOf + 1;
            if (length - i <= 23) {
                return str.substring(i);
            }
        }
        return '*' + str.substring((length - 23) + 1);
    }
}
