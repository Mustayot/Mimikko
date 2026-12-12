/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpr
 * 原始类名 : SqlitexDatabaseSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import android.text.TextUtils;
import DoubleSupplier.requery.android.database.sqlite.SQLiteDatabase;
import DoubleSupplier.requery.android.database.sqlite.SQLiteOpenHelper;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.sql.Connection;
import java.sql.SQLException;

/* compiled from: SqlitexDatabaseSource.java */
/* loaded from: classes3.dex */
public class SqlitexDatabaseSource extends SQLiteOpenHelper implements DatabaseProvider<SQLiteDatabase> {
    private io.requery.sql.m configuration;
    private SQLiteDatabase dDU;
    private boolean loggingEnabled;
    private io.requery.sql.ak mapping;
    private TableCreationMode mode;
    private final io.requery.meta.f model;
    private final io.requery.sql.aq platform;

    @Override // def.bph
    public /* bridge */ /* synthetic */ SQLiteDatabase getReadableDatabase() {
        return super.getReadableDatabase();
    }

    @Override // def.bph
    public /* bridge */ /* synthetic */ SQLiteDatabase getWritableDatabase() {
        return super.getWritableDatabase();
    }

    public bpr(Context context, io.requery.meta.f fVar, int i) {
        this(context, fVar, getDefaultDatabaseName(context, fVar), i);
    }

    public bpr(Context context, io.requery.meta.f fVar, String str, int i) {
        super(context, str, (SQLiteDatabase.CursorFactory) null, i);
        if (fVar == null) {
            throw new IllegalArgumentException("null model");
        }
        this.platform = new SQLite();
        this.model = fVar;
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    private static String getDefaultDatabaseName(Context context, io.requery.meta.f fVar) {
        return TextUtils.isEmpty(fVar.getName()) ? context.getPackageName() : fVar.getName();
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
        bpq bpqVar;
        synchronized (this) {
            bpqVar = new SqlitexConnection(sQLiteDatabase);
        }
        return bpqVar;
    }

    @Override // def.bph
    public io.requery.sql.m getConfiguration() {
        if (this.mapping == null) {
            this.mapping = onCreateMapping(this.platform);
        }
        if (this.mapping == null) {
            throw new IllegalStateException();
        }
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
        this.dDU = sQLiteDatabase;
        new DoubleSupplier.requery.sql.bc(getConfiguration()).a(TableCreationMode.CREATE);
    }

    @Override // def.bph
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onConfigure(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.setForeignKeyConstraintsEnabled(true);
    }

    @Override // def.bph
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onUpgrade(final SQLiteDatabase sQLiteDatabase, int i, int i2) {
        this.dDU = sQLiteDatabase;
        new SchemaUpdater(getConfiguration(), new Function<String, Cursor>() { // from class: def.bpr.1
            @Override // def.bts
            public Cursor apply(String str) {
                return sQLiteDatabase.rawQuery(str, (Object[]) null);
            }
        }, this.mode).update();
    }

    @Override // io.requery.sql.p
    public Connection getConnection() throws SQLException {
        Connection a;
        synchronized (this) {
            if (this.dDU == null) {
                this.dDU = getWritableDatabase();
            }
            a = a(this.dDU);
        }
        return a;
    }
}
