/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpi
 * 原始类名 : DatabaseSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.os.Build;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.SQLNonTransientConnectionException;

/* compiled from: DatabaseSource.java */
/* loaded from: classes3.dex */
public class DatabaseSource extends SQLiteOpenHelper implements DatabaseProvider<SQLiteDatabase> {
    private io.requery.sql.m configuration;
    private boolean configured;
    private SQLiteDatabase db;
    private boolean loggingEnabled;
    private io.requery.sql.ak mapping;
    private TableCreationMode mode;
    private final io.requery.meta.f model;
    private final io.requery.sql.aq platform;

    @Override // android.database.sqlite.SQLiteOpenHelper, def.bph
    public /* bridge */ /* synthetic */ Object getReadableDatabase() {
        return super.getReadableDatabase();
    }

    @Override // android.database.sqlite.SQLiteOpenHelper, def.bph
    public /* bridge */ /* synthetic */ Object getWritableDatabase() {
        return super.getWritableDatabase();
    }

    public bpi(Context context, io.requery.meta.f fVar, int i) {
        this(context, fVar, getDefaultDatabaseName(context, fVar), null, i);
    }

    public bpi(Context context, io.requery.meta.f fVar, @Nullable String str, int i) {
        this(context, fVar, str, null, i);
    }

    public bpi(Context context, io.requery.meta.f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i) {
        this(context, fVar, str, cursorFactory, i, new SQLite());
    }

    public bpi(Context context, io.requery.meta.f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i, bsr bsrVar) {
        super(context, str, cursorFactory, i);
        if (fVar == null) {
            throw new IllegalArgumentException("null model");
        }
        this.platform = bsrVar;
        this.model = fVar;
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    @Override // def.bph
    public void setLoggingEnabled(boolean z) {
        this.loggingEnabled = z;
    }

    public void setTableCreationMode(TableCreationMode tableCreationMode) {
        this.mode = tableCreationMode;
    }

    private static String getDefaultDatabaseName(Context context, io.requery.meta.f fVar) {
        return TextUtils.isEmpty(fVar.getName()) ? context.getPackageName() : fVar.getName();
    }

    protected io.requery.sql.ak onCreateMapping(io.requery.sql.aq aqVar) {
        return new DefaultMapping(aqVar);
    }

    protected void onConfigure(io.requery.sql.n nVar) {
        if (this.loggingEnabled) {
            nVar.c(new LoggingListener());
        }
    }

    private Connection getConnection(SQLiteDatabase sQLiteDatabase) throws SQLException {
        bpm bpmVar;
        synchronized (this) {
            if (!sQLiteDatabase.isOpen()) {
                throw new SQLNonTransientConnectionException();
            }
            bpmVar = new SqliteConnection(sQLiteDatabase);
        }
        return bpmVar;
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

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // def.bph
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        this.db = sQLiteDatabase;
        new DoubleSupplier.requery.sql.bc(getConfiguration()).a(TableCreationMode.CREATE);
    }

    @Override // def.bph
    @TargetApi(16)
    public void onConfigure(SQLiteDatabase sQLiteDatabase) {
        super.onConfigure(sQLiteDatabase);
        if (sQLiteDatabase.isReadOnly()) {
            return;
        }
        sQLiteDatabase.setForeignKeyConstraintsEnabled(true);
    }

    @Override // def.bph
    public void onUpgrade(final SQLiteDatabase sQLiteDatabase, int i, int i2) {
        this.db = sQLiteDatabase;
        new SchemaUpdater(getConfiguration(), new Function<String, Cursor>() { // from class: def.bpi.1
            @Override // def.bts
            public Cursor apply(String str) {
                return sQLiteDatabase.rawQuery(str, null);
            }
        }, this.mode).update();
    }

    @Override // io.requery.sql.p
    public Connection getConnection() throws SQLException {
        Connection connection;
        synchronized (this) {
            if (this.db == null) {
                this.db = getWritableDatabase();
            }
            if (!this.configured && Build.VERSION.SDK_INT < 16) {
                this.db.execSQL("PRAGMA foreign_keys = ON");
                if (this.db.getPageSize() == 1024) {
                    this.db.setPageSize(4096L);
                }
                this.configured = true;
            }
            connection = getConnection(this.db);
        }
        return connection;
    }
}
