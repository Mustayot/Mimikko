/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buo
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buo.smali
 * ========================================================================= */
package def;

import java.util.HashMap;

/* loaded from: classes3.dex */
public class buo extends buq {
    static HashMap b = new HashMap();
    static buo dMB;

    private buo() {
    }

    private buo(String str) {
        this.c = str;
    }

    static void a() {
        b.clear();
        dMB = null;
    }

    public static buo aLC() {
        if (dMB == null) {
            dMB = mM("DST_BASE");
        }
        return dMB;
    }

    public static buo mM(String str) {
        buo buoVar = (buo) b.get(str);
        if (buoVar != null) {
            return buoVar;
        }
        buo buoVar2 = new buo(str);
        b.put(str, buoVar2);
        return buoVar2;
    }

    public buo aLD() {
        return new buo();
    }
}
