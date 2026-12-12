/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.byt
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：ArrayIterators.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/byt.smali
 * ========================================================================= */
package def;

/* compiled from: ArrayIterators.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000F\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0019\n\u0002\u0018\u0002\n\u0002\u0010\u0013\n\u0002\u0018\u0002\n\u0002\u0010\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0015\n\u0002\u0018\u0002\n\u0002\u0010\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0017\n\u0000\u001a\u000e\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u000e\u0010\u0000\u001a\u00020\u00042\u0006\u0010\u0002\u001a\u00020\u0005\u001a\u000e\u0010\u0000\u001a\u00020\u00062\u0006\u0010\u0002\u001a\u00020\u0007\u001a\u000e\u0010\u0000\u001a\u00020\b2\u0006\u0010\u0002\u001a\u00020\t\u001a\u000e\u0010\u0000\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u000b\u001a\u000e\u0010\u0000\u001a\u00020\f2\u0006\u0010\u0002\u001a\u00020\r\u001a\u000e\u0010\u0000\u001a\u00020\u000e2\u0006\u0010\u0002\u001a\u00020\u000f\u001a\u000e\u0010\u0000\u001a\u00020\u00102\u0006\u0010\u0002\u001a\u00020\u0011¨\u0006\u0012"}, aMD = {"iterator", "Lkotlin/collections/BooleanIterator;", "array", "", "Lkotlin/collections/ByteIterator;", "", "Lkotlin/collections/CharIterator;", "", "Lkotlin/collections/DoubleIterator;", "", "Lkotlin/collections/FloatIterator;", "", "Lkotlin/collections/IntIterator;", "", "Lkotlin/collections/LongIterator;", "", "Lkotlin/collections/ShortIterator;", "", "kotlin-runtime"}, k = 2)
/* loaded from: classes3.dex */
public final class byt {
    @cka
    public static final kotlin.collections.r be(@cka byte[] bArr) {
        bzs.j(bArr, "array");
        return new bym(bArr);
    }

    @cka
    public static final kotlin.collections.s S(@cka char[] cArr) {
        bzs.j(cArr, "array");
        return new byn(cArr);
    }

    @cka
    public static final kotlin.collections.be W(@cka short[] sArr) {
        bzs.j(sArr, "array");
        return new byv(sArr);
    }

    @cka
    public static final kotlin.collections.al ao(@cka int[] iArr) {
        bzs.j(iArr, "array");
        return new byq(iArr);
    }

    @cka
    public static final kotlin.collections.am ab(@cka long[] jArr) {
        bzs.j(jArr, "array");
        return new byu(jArr);
    }

    @cka
    public static final kotlin.collections.af ae(@cka float[] fArr) {
        bzs.j(fArr, "array");
        return new byp(fArr);
    }

    @cka
    public static final kotlin.collections.aa X(@cka double[] dArr) {
        bzs.j(dArr, "array");
        return new byo(dArr);
    }

    @cka
    public static final kotlin.collections.q L(@cka boolean[] zArr) {
        bzs.j(zArr, "array");
        return new byl(zArr);
    }
}
