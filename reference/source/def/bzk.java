/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bzk
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：PrimitiveSpreadBuilders.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bzk.smali
 * ========================================================================= */
package def;

/* compiled from: PrimitiveSpreadBuilders.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0006\u0010\u000b\u001a\u00020\u0002J\f\u0010\f\u001a\u00020\u0004*\u00020\u0002H\u0014R\u000e\u0010\u0006\u001a\u00020\u0002X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\r"}, aMD = {"Lkotlin/jvm/internal/FloatSpreadBuilder;", "Lkotlin/jvm/internal/PrimitiveSpreadBuilder;", "", "size", "", "(I)V", "values", "add", "", "value", "", "toArray", "getSize", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public final class bzk extends cai<float[]> {
    private final float[] values;

    public bzk(int i) {
        super(i);
        this.values = new float[i];
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.cai
    /* renamed from: af, reason: merged with bridge method [inline-methods] */
    public int L(@cka float[] fArr) {
        bzs.j(fArr, "$receiver");
        return fArr.length;
    }

    public final void g(float f) {
        float[] fArr = this.values;
        int position = getPosition();
        setPosition(position + 1);
        fArr[position] = f;
    }

    @cka
    public final float[] aPb() {
        return o(this.values, new float[size()]);
    }
}
