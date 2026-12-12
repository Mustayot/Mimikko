/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.byp
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：ArrayIterators.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/byp.smali
 * ========================================================================= */
package def;

import java.util.NoSuchElementException;

/* compiled from: ArrayIterators.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0000\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\bH\u0096\u0002J\b\u0010\t\u001a\u00020\nH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000b"}, aMD = {"Lkotlin/jvm/internal/ArrayFloatIterator;", "Lkotlin/collections/FloatIterator;", "array", "", "([F)V", "index", "", "hasNext", "", "nextFloat", "", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
final class byp extends kotlin.collections.af {
    private final float[] dPm;
    private int index;

    public byp(@cka float[] fArr) {
        bzs.j(fArr, "array");
        this.dPm = fArr;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.dPm.length;
    }

    @Override // kotlin.collections.af
    public float nextFloat() {
        try {
            float[] fArr = this.dPm;
            int i = this.index;
            this.index = i + 1;
            return fArr[i];
        } catch (ArrayIndexOutOfBoundsException e) {
            this.index--;
            throw new NoSuchElementException(e.getMessage());
        }
    }
}
