/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkt
 * 原始类名 : CustomDatabaseSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkt.smali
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

/* compiled from: CustomDatabaseSource.java */
/* loaded from: classes3.dex */
public class CustomDatabaseSource extends DatabaseSource {
    private TableCreationMode mode;

    public bkt(Context context, io.requery.meta.f fVar, int i) {
        super(context, fVar, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public bkt(Context context, io.requery.meta.f fVar, @Nullable String str, int i) {
        super(context, fVar, str, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public bkt(Context context, io.requery.meta.f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i) {
        super(context, fVar, str, cursorFactory, i);
        this.mode = TableCreationMode.CREATE_NOT_EXISTS;
    }

    public bkt(Context context, io.requery.meta.f fVar, @Nullable String str, @Nullable SQLiteDatabase.CursorFactory cursorFactory, int i, bsr bsrVar) {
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
        new CustomSchemaUpdater(getConfiguration(), new Function() { // from class: def.-$$Lambda$bkt$tho-fVmCUWajwWG_FBlY2dBSgj0
            @Override // def.bts
            public final Object apply(Object obj) {
                Cursor c;
                c = bkt.c(sQLiteDatabase, (String) obj);
                return c;
            }
        }, this.mode).update();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Cursor c(SQLiteDatabase sQLiteDatabase, String str) {
        return sQLiteDatabase.rawQuery(str, null);
    }

    @Override // def.bpi, def.bph
    public void onConfigure(SQLiteDatabase sQLiteDatabase) {
        super.onConfigure(sQLiteDatabase);
        sQLiteDatabase.setForeignKeyConstraintsEnabled(false);
    }
}
