/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cih
 * 原始类名 : EncryptedDatabaseStatement
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cih.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import net.sqlcipher.database.SQLiteStatement;

/* compiled from: EncryptedDatabaseStatement.java */
/* loaded from: classes3.dex */
public class EncryptedDatabaseStatement implements DatabaseStatement {
    private final SQLiteStatement edd;

    public cih(SQLiteStatement sQLiteStatement) {
        this.edd = sQLiteStatement;
    }

    @Override // def.cif
    public void execute() {
        this.edd.execute();
    }

    @Override // def.cif
    public long simpleQueryForLong() {
        return this.edd.simpleQueryForLong();
    }

    @Override // def.cif
    public void bindNull(int i) {
        this.edd.bindNull(i);
    }

    @Override // def.cif
    public long executeInsert() {
        return this.edd.executeInsert();
    }

    @Override // def.cif
    public void bindString(int i, String str) {
        this.edd.bindString(i, str);
    }

    @Override // def.cif
    public void bindBlob(int i, byte[] bArr) {
        this.edd.bindBlob(i, bArr);
    }

    @Override // def.cif
    public void bindLong(int i, long j) {
        this.edd.bindLong(i, j);
    }

    @Override // def.cif
    public void clearBindings() {
        this.edd.clearBindings();
    }

    @Override // def.cif
    public void bindDouble(int i, double d) {
        this.edd.bindDouble(i, d);
    }

    @Override // def.cif
    public void close() {
        this.edd.close();
    }

    @Override // def.cif
    public Object aYm() {
        return this.edd;
    }
}
