/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.btq
 * 原始类名 : VarCharType
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/btq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: VarCharType.java */
/* loaded from: classes3.dex */
public class VarCharType extends DoubleSupplier.requery.sql.d<String> {
    @Override // io.requery.sql.c, io.requery.sql.z
    public boolean aJA() {
        return true;
    }

    public btq() {
        super(String.class, 12);
    }

    @Override // io.requery.sql.d
    /* renamed from: w, reason: merged with bridge method [inline-methods] */
    public String b(ResultSet resultSet, int i) throws SQLException {
        return resultSet.getString(i);
    }

    @Override // io.requery.sql.d, io.requery.sql.c, io.requery.sql.z
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public String a(ResultSet resultSet, int i) throws SQLException {
        return resultSet.getString(i);
    }

    @Override // io.requery.sql.d, io.requery.sql.c, io.requery.sql.z
    /* renamed from: aJE */
    public Keyword aJC() {
        return Keyword.VARCHAR;
    }

    @Override // io.requery.sql.c, io.requery.sql.z
    public Integer aJB() {
        return 255;
    }
}
