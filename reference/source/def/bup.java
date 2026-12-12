/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bup
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bup.smali
 * ========================================================================= */
package def;

import java.util.HashMap;

/* loaded from: classes3.dex */
public class bup extends buq {
    static HashMap a = new HashMap();

    private bup() {
    }

    private bup(String str) {
        this.c = str;
    }

    static void a() {
        a.clear();
    }

    public static bup mN(String str) {
        bup bupVar = (bup) a.get(str);
        if (bupVar != null) {
            return bupVar;
        }
        bup bupVar2 = new bup(str);
        a.put(str, bupVar2);
        return bupVar2;
    }

    public bup aLE() {
        return new bup();
    }
}
