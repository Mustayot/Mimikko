/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpy
 * 原始类名 : EnumOrdinalConverter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.Enum;

/* compiled from: EnumOrdinalConverter.java */
/* loaded from: classes3.dex */
public class EnumOrdinalConverter<E extends Enum> implements DoubleSupplier.requery.d<E, Integer> {
    private final Class<E> aRG;

    @Override // io.requery.d
    public Integer getPersistedSize() {
        return null;
    }

    public bpy(Class<E> cls) {
        this.aRG = cls;
    }

    @Override // io.requery.d
    public Class<E> getMappedType() {
        return this.aRG;
    }

    @Override // io.requery.d
    public Class<Integer> getPersistedType() {
        return Integer.class;
    }

    @Override // io.requery.d
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public Integer convertToPersisted(E e) {
        if (e == null) {
            return null;
        }
        return Integer.valueOf(e.ordinal());
    }

    @Override // io.requery.d
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public E convertToMapped(Class<? extends E> cls, Integer num) {
        if (num == null) {
            return null;
        }
        return getMappedType().getEnumConstants()[num.intValue()];
    }
}
