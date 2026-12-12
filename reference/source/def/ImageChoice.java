/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcb
 * 原始类名 : ImageChoice
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: ImageChoice.java */
/* loaded from: classes3.dex */
public final class ImageChoice implements Choice<bbs, bbt> {
    private Object o;

    public bcb(Object obj) {
        this.o = obj;
    }

    @Override // def.bca
    /* renamed from: aqm, reason: merged with bridge method [inline-methods] */
    public bbs aql() {
        return new ImageMultipleWrapper(this.o);
    }

    @Override // def.bca
    /* renamed from: aqn, reason: merged with bridge method [inline-methods] */
    public bbt aqk() {
        return new ImageSingleWrapper(this.o);
    }
}
