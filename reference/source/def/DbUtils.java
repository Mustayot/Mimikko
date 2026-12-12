/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chv
 * 原始类名 : DbUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* compiled from: DbUtils.java */
/* loaded from: classes3.dex */
public class DbUtils {
    public static void b(cid cidVar) {
        cidVar.execSQL("VACUUM");
    }

    public static int a(Context context, cid cidVar, String str) throws IOException {
        return a(context, cidVar, str, true);
    }

    public static int a(Context context, cid cidVar, String str, boolean z) throws IOException {
        int b;
        String[] split = new String(ay(context, str), "UTF-8").split(";(\\s)*[\n\r]");
        if (z) {
            b = a(cidVar, split);
        } else {
            b = b(cidVar, split);
        }
        chu.pu("Executed " + b + " statements from SQL script '" + str + "'");
        return b;
    }

    public static int a(cid cidVar, String[] strArr) {
        cidVar.beginTransaction();
        try {
            int b = b(cidVar, strArr);
            cidVar.setTransactionSuccessful();
            return b;
        } finally {
            cidVar.endTransaction();
        }
    }

    public static int b(cid cidVar, String[] strArr) {
        int i = 0;
        for (String str : strArr) {
            String trim = str.trim();
            if (trim.length() > 0) {
                cidVar.execSQL(trim);
                i++;
            }
        }
        return i;
    }

    public static int f(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[4096];
        int i = 0;
        while (true) {
            int read = inputStream.read(bArr);
            if (read == -1) {
                return i;
            }
            outputStream.write(bArr, 0, read);
            i += read;
        }
    }

    public static byte[] L(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        f(inputStream, byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
    }

    public static byte[] ay(Context context, String str) throws IOException {
        InputStream open = context.getResources().getAssets().open(str);
        try {
            return L(open);
        } finally {
            open.close();
        }
    }

    public static void d(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor query = sQLiteDatabase.query(str, null, null, null, null, null, null);
        try {
            chu.d(DatabaseUtils.dumpCursorToString(query));
        } finally {
            query.close();
        }
    }
}
