package com.mimikko.mimikkoui.schedule_library.utils.db;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Build;
import android.support.annotation.Nullable;
import def.bgl;
import def.bpi;
import def.bsr;
import def.bts;
import io.requery.meta.f;
import io.requery.sql.TableCreationMode;
import java.lang.reflect.Field;

/* loaded from: classes2.dex */
public class CustomDatabaseSource extends bpi {
    private static final String TAG = "CustomDatabaseSource";
    private TableCreationMode mode;

    public CustomDatabaseSource(Context context, f fVar, int i) {
        super(context, fVar, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public CustomDatabaseSource(Context context, f fVar, @Nullable String str, int i) {
        super(context, fVar, str, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public CustomDatabaseSource(Context context, f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i) {
        super(context, fVar, str, cursorFactory, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public CustomDatabaseSource(Context context, f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i, bsr bsrVar) {
        super(context, fVar, str, cursorFactory, i, bsrVar);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    @Override // def.bpi, def.bph
    public void setTableCreationMode(TableCreationMode tableCreationMode) {
        super.setTableCreationMode(tableCreationMode);
        this.mode = tableCreationMode;
    }

    @Override // def.bpi, def.bph
    public void onUpgrade(final SQLiteDatabase sQLiteDatabase, int i, int i2) {
        try {
            Field declaredField = bpi.class.getDeclaredField("db");
            declaredField.setAccessible(true);
            declaredField.set(this, sQLiteDatabase);
        } catch (IllegalAccessException | NoSuchFieldException e) {
            e.printStackTrace();
        }
        new CustomSchemaUpdater(getConfiguration(), new bts<String, Cursor>() { // from class: com.mimikko.mimikkoui.schedule_library.utils.db.CustomDatabaseSource.1
            @Override // def.bts
            public Cursor apply(String str) {
                return sQLiteDatabase.rawQuery(str, null);
            }
        }, this.mode).update();
    }

    @Override // def.bpi, def.bph
    public void onConfigure(SQLiteDatabase sQLiteDatabase) {
        super.onConfigure(sQLiteDatabase);
        sQLiteDatabase.setForeignKeyConstraintsEnabled(false);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onOpen(SQLiteDatabase sQLiteDatabase) {
        super.onOpen(sQLiteDatabase);
        if (Build.VERSION.SDK_INT > 27) {
            try {
                sQLiteDatabase.disableWriteAheadLogging();
            } catch (IllegalStateException e) {
                bgl.e(TAG, "DatabaseHelper disableWriteAheadLogging e = " + e);
            }
        }
    }
}
