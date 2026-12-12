/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chw
 * 原始类名 : InternalQueryDaoAccess
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import java.util.List;

/* compiled from: InternalQueryDaoAccess.java */
/* loaded from: classes3.dex */
public final class InternalQueryDaoAccess<T> {
    private final chq<T, ?> ecv;

    public chw(chq<T, ?> chqVar) {
        this.ecv = chqVar;
    }

    public T a(Cursor cursor, int i, boolean z) {
        return this.ecv.a(cursor, i, z);
    }

    public List<T> l(Cursor cursor) {
        return this.ecv.l(cursor);
    }

    public T j(Cursor cursor) {
        return this.ecv.j(cursor);
    }

    public cio aXn() {
        return this.ecv.aXn();
    }

    public static <T2> cio a(chq<T2, ?> chqVar) {
        return chqVar.aXn();
    }
}
