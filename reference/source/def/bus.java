/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bus
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bus.smali
 * ========================================================================= */
package def;

import java.util.HashMap;

/* loaded from: classes3.dex */
public class bus extends buq {
    static HashMap a = new HashMap();

    private bus() {
    }

    private bus(String str) {
        this.c = str;
    }

    static void a() {
        a.clear();
    }

    public static bus mP(String str) {
        bus busVar = (bus) a.get(str);
        if (busVar != null) {
            return busVar;
        }
        bus busVar2 = new bus(str);
        a.put(str, busVar2);
        return busVar2;
    }

    public bus aLH() {
        return new bus();
    }
}
