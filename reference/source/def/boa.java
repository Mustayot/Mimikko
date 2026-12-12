/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boa
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CellUtils.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boa.smali
 * ========================================================================= */
package def;

/* compiled from: CellUtils.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\bÀ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0006¨\u0006\b"}, aMD = {"Lcom/uchia/patternview/extensions/CellUtils;", "", "()V", "checkRange", "", "row", "", "column", "patternview_release"}, k = 1)
/* loaded from: classes3.dex */
public final class boa {
    public static final boa dBm = new boa();

    private boa() {
    }

    public final void ci(int i, int i2) {
        if (i < 0) {
            StringBuilder sb = new StringBuilder();
            sb.append("row must be in range 0-");
            sb.append(i - 1);
            throw new IllegalArgumentException(sb.toString());
        }
        if (i2 >= 0) {
            return;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append("column must be in range 0-");
        sb2.append(i - 1);
        throw new IllegalArgumentException(sb2.toString());
    }
}
