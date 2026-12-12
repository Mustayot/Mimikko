/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bso
 * 原始类名 : PlatformFromConnection
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bso.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.sql.Connection;
import java.sql.SQLException;

/* compiled from: PlatformFromConnection.java */
/* loaded from: classes3.dex */
class PlatformFromConnection implements Function<Connection, io.requery.sql.aq> {
    bso() {
    }

    @Override // def.bts
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public io.requery.sql.aq apply(Connection connection) {
        try {
            String databaseProductName = connection.getMetaData().getDatabaseProductName();
            if (databaseProductName.contains("PostgreSQL")) {
                return new PostgresSQL();
            }
            if (databaseProductName.contains("SQLite")) {
                return new SQLite();
            }
            if (databaseProductName.contains("MySQL")) {
                return new MySQL();
            }
            if (databaseProductName.contains("H2")) {
                return new H2();
            }
            if (databaseProductName.contains("HSQL Database Engine")) {
                return new HSQL();
            }
            if (databaseProductName.contains("Apache Derby")) {
                return new Derby();
            }
            if (databaseProductName.contains("Oracle")) {
                return new Oracle();
            }
            if (databaseProductName.contains("Microsoft SQL Server")) {
                return new SQLServer();
            }
            return new Generic();
        } catch (SQLException e) {
            throw new DoubleSupplier.requery.w(e);
        }
    }
}
