/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcc
 * 原始类名 : VideoChoice
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: VideoChoice.java */
/* loaded from: classes3.dex */
public final class VideoChoice implements Choice<bbv, bbw> {
    private Object o;

    public bcc(Object obj) {
        this.o = obj;
    }

    @Override // def.bca
    /* renamed from: aqo, reason: merged with bridge method [inline-methods] */
    public bbv aql() {
        return new VideoMultipleWrapper(this.o);
    }

    @Override // def.bca
    /* renamed from: aqp, reason: merged with bridge method [inline-methods] */
    public bbw aqk() {
        return new VideoSingleWrapper(this.o);
    }
}
