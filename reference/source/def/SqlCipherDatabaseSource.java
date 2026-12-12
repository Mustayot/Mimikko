/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boz
 * 原始类名 : SqlCipherDatabaseSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.sql.Connection;
import java.sql.SQLException;
import net.sqlcipher.database.SQLiteDatabase;
import net.sqlcipher.database.SQLiteOpenHelper;

/* compiled from: SqlCipherDatabaseSource.java */
/* loaded from: classes3.dex */
public class SqlCipherDatabaseSource extends SQLiteOpenHelper implements DatabaseProvider<SQLiteDatabase> {
    private io.requery.sql.m configuration;
    private SQLiteDatabase dDj;
    private boolean loggingEnabled;
    private final io.requery.sql.ak mapping;
    private TableCreationMode mode;
    private final io.requery.meta.f model;
    private final String password;
    private final io.requery.sql.aq platform;

    @Override // def.bph
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onConfigure(SQLiteDatabase sQLiteDatabase) {
    }

    public boz(Context context, io.requery.meta.f fVar, String str, String str2, int i) {
        super(context, str, (SQLiteDatabase.CursorFactory) null, i);
        if (fVar == null) {
            throw new IllegalArgumentException("null model");
        }
        this.platform = new SQLite();
        this.mapping = onCreateMapping(this.platform);
        this.model = fVar;
        this.password = str2;
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
        SQLiteDatabase.loadLibs(context);
    }

    @Override // def.bph
    public void setLoggingEnabled(boolean z) {
        this.loggingEnabled = z;
    }

    @Override // def.bph
    public void setTableCreationMode(TableCreationMode tableCreationMode) {
        this.mode = tableCreationMode;
    }

    protected io.requery.sql.ak onCreateMapping(io.requery.sql.aq aqVar) {
        return new DefaultMapping(aqVar);
    }

    protected void onConfigure(io.requery.sql.n nVar) {
        if (this.loggingEnabled) {
            nVar.c(new LoggingListener());
        }
    }

    private Connection a(SQLiteDatabase sQLiteDatabase) throws SQLException {
        boy boyVar;
        synchronized (this) {
            boyVar = new SqlCipherConnection(sQLiteDatabase);
        }
        return boyVar;
    }

    @Override // def.bph
    public io.requery.sql.m getConfiguration() {
        if (this.configuration == null) {
            io.requery.sql.n qM = new DoubleSupplier.requery.sql.n(this, this.model).a(this.mapping).a(this.platform).qM(1000);
            onConfigure(qM);
            this.configuration = qM.aJY();
        }
        return this.configuration;
    }

    @Override // def.bph
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        this.dDj = sQLiteDatabase;
        new DoubleSupplier.requery.sql.bc(getConfiguration()).a(TableCreationMode.CREATE);
    }

    public void d(SQLiteDatabase sQLiteDatabase) {
        super.onOpen(sQLiteDatabase);
        if (sQLiteDatabase.isReadOnly()) {
            return;
        }
        sQLiteDatabase.execSQL("PRAGMA foreign_keys = ON");
    }

    @Override // def.bph
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onUpgrade(final SQLiteDatabase sQLiteDatabase, int i, int i2) {
        this.dDj = sQLiteDatabase;
        new SchemaUpdater(getConfiguration(), new Function<String, Cursor>() { // from class: def.boz.1
            @Override // def.bts
            public Cursor apply(String str) {
                return sQLiteDatabase.rawQuery(str, (String[]) null);
            }
        }, this.mode).update();
    }

    @Override // io.requery.sql.p
    public Connection getConnection() throws SQLException {
        Connection a;
        synchronized (this) {
            if (this.dDj == null) {
                this.dDj = getWritableDatabase(this.password);
            }
            a = a(this.dDj);
        }
        return a;
    }

    @Override // def.bph
    /* renamed from: aGh, reason: merged with bridge method [inline-methods] */
    public SQLiteDatabase getReadableDatabase() {
        return getReadableDatabase(this.password);
    }

    @Override // def.bph
    /* renamed from: aGi, reason: merged with bridge method [inline-methods] */
    public SQLiteDatabase getWritableDatabase() {
        return getWritableDatabase(this.password);
    }
}
