/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agc
 * 原始类名 : BTree
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: BTree.java */
/* loaded from: classes3.dex */
public class BTree {
    private agc bms;
    private agc bmt;
    private Object value;

    public void g(String str, Object obj) {
        agc agcVar;
        if (str.length() == 0) {
            this.value = obj;
            return;
        }
        if (str.charAt(0) == '0') {
            if (this.bms == null) {
                this.bms = new BTree();
            }
            agcVar = this.bms;
        } else {
            if (this.bmt == null) {
                this.bmt = new BTree();
            }
            agcVar = this.bmt;
        }
        agcVar.g(str.substring(1), obj);
    }

    public agc hh(int i) {
        if (i == 0) {
            return this.bms;
        }
        return this.bmt;
    }

    public Object getValue() {
        return this.value;
    }
}
