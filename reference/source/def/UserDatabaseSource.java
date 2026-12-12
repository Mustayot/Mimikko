/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blx
 * 原始类名 : UserDatabaseSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.support.annotation.Nullable;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.lang.reflect.Field;

/* compiled from: UserDatabaseSource.java */
/* loaded from: classes3.dex */
public class UserDatabaseSource extends DatabaseSource {
    private TableCreationMode mode;

    public blx(Context context, io.requery.meta.f fVar, int i) {
        super(context, fVar, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public blx(Context context, io.requery.meta.f fVar, @Nullable String str, int i) {
        super(context, fVar, str, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public blx(Context context, io.requery.meta.f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i) {
        super(context, fVar, str, cursorFactory, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public blx(Context context, io.requery.meta.f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i, bsr bsrVar) {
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
        new CustomSchemaUpdater(getConfiguration(), new Function<String, Cursor>() { // from class: def.blx.1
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
}
