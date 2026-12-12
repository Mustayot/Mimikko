/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.btb
 * 原始类名 : JavaDateType
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/btb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Date;

/* compiled from: JavaDateType.java */
/* loaded from: classes3.dex */
public class JavaDateType extends DoubleSupplier.requery.sql.d<Date> {
    public btb() {
        super(Date.class, 91);
    }

    @Override // io.requery.sql.d
    /* renamed from: v, reason: merged with bridge method [inline-methods] */
    public Date b(ResultSet resultSet, int i) throws SQLException {
        return resultSet.getDate(i);
    }

    @Override // io.requery.sql.c, io.requery.sql.z
    public void a(PreparedStatement preparedStatement, int i, Date date) throws SQLException {
        int aJz = aJz();
        if (date == null) {
            preparedStatement.setNull(i, aJz);
        } else {
            preparedStatement.setDate(i, new java.sql.Date(date.getTime()));
        }
    }

    @Override // io.requery.sql.d, io.requery.sql.c, io.requery.sql.z
    /* renamed from: aJE */
    public Keyword aJC() {
        return Keyword.DATE;
    }
}
