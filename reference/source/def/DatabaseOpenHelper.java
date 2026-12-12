/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cie
 * 原始类名 : DatabaseOpenHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cie.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import net.sqlcipher.database.SQLiteDatabase;

/* compiled from: DatabaseOpenHelper.java */
/* loaded from: classes3.dex */
public abstract class DatabaseOpenHelper extends SQLiteOpenHelper {
    private final Context context;
    private a ecZ;
    private boolean eda;
    private final String name;
    private final int version;

    public void a(cid cidVar) {
    }

    public void a(cid cidVar, int i, int i2) {
    }

    public void c(cid cidVar) {
    }

    public cie(Context context, String str, int i) {
        this(context, str, null, i);
    }

    public cie(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
        super(context, str, cursorFactory, i);
        this.eda = true;
        this.context = context;
        this.name = str;
        this.version = i;
    }

    public void gQ(boolean z) {
        this.eda = z;
    }

    public cid aYj() {
        return r(getWritableDatabase());
    }

    public cid aYk() {
        return r(getReadableDatabase());
    }

    protected cid r(SQLiteDatabase sQLiteDatabase) {
        return new StandardDatabase(sQLiteDatabase);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        a(r(sQLiteDatabase));
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        a(r(sQLiteDatabase), i, i2);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onOpen(SQLiteDatabase sQLiteDatabase) {
        c(r(sQLiteDatabase));
    }

    private a aYl() {
        if (this.ecZ == null) {
            this.ecZ = new R(this.context, this.name, this.version, this.eda);
        }
        return this.ecZ;
    }

    public cid pz(String str) {
        a aYl = aYl();
        return aYl.e(aYl.getWritableDatabase(str));
    }

    public cid V(char[] cArr) {
        a aYl = aYl();
        return aYl.e(aYl.getWritableDatabase(cArr));
    }

    public cid pA(String str) {
        a aYl = aYl();
        return aYl.e(aYl.getReadableDatabase(str));
    }

    public cid W(char[] cArr) {
        a aYl = aYl();
        return aYl.e(aYl.getReadableDatabase(cArr));
    }

    /* compiled from: DatabaseOpenHelper.java */
    private class R extends net.sqlcipher.database.SQLiteOpenHelper {
        public a(Context context, String str, int i, boolean z) {
            super(context, str, (SQLiteDatabase.CursorFactory) null, i);
            if (z) {
                net.sqlcipher.database.SQLiteDatabase.loadLibs(context);
            }
        }

        public void b(net.sqlcipher.database.SQLiteDatabase sQLiteDatabase) {
            cie.this.a(e(sQLiteDatabase));
        }

        public void a(net.sqlcipher.database.SQLiteDatabase sQLiteDatabase, int i, int i2) {
            cie.this.a(e(sQLiteDatabase), i, i2);
        }

        public void d(net.sqlcipher.database.SQLiteDatabase sQLiteDatabase) {
            cie.this.c(e(sQLiteDatabase));
        }

        protected cid e(net.sqlcipher.database.SQLiteDatabase sQLiteDatabase) {
            return new EncryptedDatabase(sQLiteDatabase);
        }
    }
}
