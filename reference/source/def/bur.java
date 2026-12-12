/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bur
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bur.smali
 * ========================================================================= */
package def;

import java.util.HashMap;

/* loaded from: classes3.dex */
public class bur extends buq {
    static HashMap a = new HashMap();

    private bur() {
    }

    private bur(String str) {
        this.c = str;
    }

    static void a() {
        a.clear();
    }

    public static bur mO(String str) {
        bur burVar = (bur) a.get(str);
        if (burVar != null) {
            return burVar;
        }
        bur burVar2 = new bur(str);
        a.put(str, burVar2);
        return burVar2;
    }

    public bur aLG() {
        return new bur();
    }
}
