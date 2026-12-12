/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbz
 * 原始类名 : AlbumChoice
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: AlbumChoice.java */
/* loaded from: classes3.dex */
public final class AlbumChoice implements Choice<bbh, bbi> {
    private Object o;

    public bbz(Object obj) {
        this.o = obj;
    }

    @Override // def.bca
    /* renamed from: aqi, reason: merged with bridge method [inline-methods] */
    public bbh aql() {
        return new AlbumMultipleWrapper(this.o);
    }

    @Override // def.bca
    /* renamed from: aqj, reason: merged with bridge method [inline-methods] */
    public bbi aqk() {
        return new AlbumSingleWrapper(this.o);
    }
}
