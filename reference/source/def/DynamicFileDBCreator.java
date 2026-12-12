/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqk
 * 原始类名 : DynamicFileDBCreator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.sqlite.SQLiteDatabase;

/* compiled from: DynamicFileDBCreator.java */
/* loaded from: classes3.dex */
public final class DynamicFileDBCreator implements DBCreator {
    private static aqk bCP;

    private aqk() {
    }

    public static synchronized aqk VN() {
        aqk aqkVar;
        synchronized (aqk.class) {
            if (bCP == null) {
                bCP = new DynamicFileDBCreator();
            }
            aqkVar = bCP;
        }
        return aqkVar;
    }

    @Override // def.apm
    public final String a() {
        return "dafile.db";
    }

    @Override // def.apm
    public final void a(SQLiteDatabase sQLiteDatabase) {
        try {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS file (_id integer primary key autoincrement, sname  varchar(20), fname varchar(100),md varchar(20),version varchar(20),dversion varchar(20),status varchar(20),reservedfield varchar(20));");
        } catch (Throwable th) {
            atb.b(th, "DynamicFileDBCreator", "onCreate");
        }
    }
}
