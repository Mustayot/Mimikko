/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apn
 * 原始类名 : DBOperation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Environment;
import android.text.TextUtils;
import def.DB;
import java.lang.annotation.Annotation;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: DBOperation.java */
/* loaded from: classes3.dex */
public final class DBOperation {
    private static Map<Class<? extends DBCreator>, apm> d = new HashMap();
    private apm bCA;
    private aps bCy;
    private SQLiteDatabase bCz;

    public apn(Context context, apm apmVar) {
        try {
            this.bCy = new DB(context.getApplicationContext(), apmVar.a(), null, 1, apmVar);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.bCA = apmVar;
    }

    public apn(Context context, apm apmVar, String str) {
        try {
            this.bCy = new DB((TextUtils.isEmpty(str) || !"mounted".equals(Environment.getExternalStorageState())) ? context : new DB.a(context.getApplicationContext(), str), apmVar.a(), null, 1, apmVar);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.bCA = apmVar;
    }

    public static synchronized apm V(Class<? extends DBCreator> cls) throws IllegalAccessException, InstantiationException {
        apm apmVar;
        synchronized (apn.class) {
            if (d.get(cls) == null) {
                d.put(cls, cls.newInstance());
            }
            apmVar = d.get(cls);
        }
        return apmVar;
    }

    private <T> apo W(Class<T> cls) {
        Annotation annotation = cls.getAnnotation(apo.class);
        if (annotation != null) {
            return (apo) annotation;
        }
        return null;
    }

    private ContentValues a(Object obj, apo apoVar) {
        ContentValues contentValues = new ContentValues();
        for (Field field : c(obj.getClass(), apoVar.b())) {
            field.setAccessible(true);
            Annotation annotation = field.getAnnotation(app.class);
            if (annotation != null) {
                app appVar = (app) annotation;
                switch (appVar.b()) {
                    case 1:
                        contentValues.put(appVar.a(), Short.valueOf(field.getShort(obj)));
                        break;
                    case 2:
                        contentValues.put(appVar.a(), Integer.valueOf(field.getInt(obj)));
                        break;
                    case 3:
                        contentValues.put(appVar.a(), Float.valueOf(field.getFloat(obj)));
                        break;
                    case 4:
                        contentValues.put(appVar.a(), Double.valueOf(field.getDouble(obj)));
                        break;
                    case 5:
                        contentValues.put(appVar.a(), Long.valueOf(field.getLong(obj)));
                        break;
                    case 6:
                        contentValues.put(appVar.a(), (String) field.get(obj));
                        break;
                    case 7:
                        try {
                            contentValues.put(appVar.a(), (byte[]) field.get(obj));
                            break;
                        } catch (IllegalAccessException e) {
                            e.printStackTrace();
                            break;
                        }
                }
            }
        }
        return contentValues;
    }

    private SQLiteDatabase a() {
        try {
            if (this.bCz == null || this.bCz.isReadOnly()) {
                if (this.bCz != null) {
                    this.bCz.close();
                }
                this.bCz = this.bCy.getWritableDatabase();
            }
        } catch (Throwable th) {
            atb.b(th, "DBOperation", "getWriteDatabase");
        }
        return this.bCz;
    }

    private <T> T a(Cursor cursor, Class<T> cls, apo apoVar) throws IllegalAccessException, InstantiationException, NoSuchMethodException, InvocationTargetException {
        Object valueOf;
        Field[] c = c(cls, apoVar.b());
        Constructor<T> declaredConstructor = cls.getDeclaredConstructor(new Class[0]);
        declaredConstructor.setAccessible(true);
        T newInstance = declaredConstructor.newInstance(new Object[0]);
        for (Field field : c) {
            field.setAccessible(true);
            Annotation annotation = field.getAnnotation(app.class);
            if (annotation != null) {
                app appVar = (app) annotation;
                int b = appVar.b();
                int columnIndex = cursor.getColumnIndex(appVar.a());
                switch (b) {
                    case 1:
                        valueOf = Short.valueOf(cursor.getShort(columnIndex));
                        field.set(newInstance, valueOf);
                        break;
                    case 2:
                        valueOf = Integer.valueOf(cursor.getInt(columnIndex));
                        field.set(newInstance, valueOf);
                        break;
                    case 3:
                        valueOf = Float.valueOf(cursor.getFloat(columnIndex));
                        field.set(newInstance, valueOf);
                        break;
                    case 4:
                        valueOf = Double.valueOf(cursor.getDouble(columnIndex));
                        field.set(newInstance, valueOf);
                        break;
                    case 5:
                        valueOf = Long.valueOf(cursor.getLong(columnIndex));
                        field.set(newInstance, valueOf);
                        break;
                    case 6:
                        valueOf = cursor.getString(columnIndex);
                        field.set(newInstance, valueOf);
                        break;
                    case 7:
                        valueOf = cursor.getBlob(columnIndex);
                        field.set(newInstance, valueOf);
                        break;
                }
            }
        }
        return newInstance;
    }

    private static <T> String a(apo apoVar) {
        if (apoVar == null) {
            return null;
        }
        return apoVar.a();
    }

    public static String a(Map<String, String> map) {
        if (map == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        boolean z = true;
        for (String str : map.keySet()) {
            if (z) {
                sb.append(str);
                sb.append(" = '");
                sb.append(map.get(str));
                sb.append("'");
                z = false;
            } else {
                sb.append(" and ");
                sb.append(str);
                sb.append(" = '");
                sb.append(map.get(str));
                sb.append("'");
            }
        }
        return sb.toString();
    }

    private static Field[] c(Class<?> cls, boolean z) {
        if (cls == null) {
            return null;
        }
        return z ? cls.getSuperclass().getDeclaredFields() : cls.getDeclaredFields();
    }

    private SQLiteDatabase ct(boolean z) {
        try {
            if (this.bCz == null) {
                this.bCz = this.bCy.getReadableDatabase();
            }
        } catch (Throwable th) {
            if (z) {
                th.printStackTrace();
            } else {
                atb.b(th, "DBOperation", "getReadAbleDataBase");
            }
        }
        return this.bCz;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:82:0x00c2 A[Catch: Throwable -> 0x00ca, all -> 0x00fd, TRY_LEAVE, TryCatch #7 {Throwable -> 0x00ca, blocks: (B:80:0x00be, B:82:0x00c2), top: B:79:0x00be, outer: #11 }] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x00b0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r13v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r13v2 */
    /* JADX WARN: Type inference failed for: r13v4, types: [android.database.Cursor] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final <T> List<T> a(String str, Class<T> cls, boolean z) {
        Cursor cursor;
        String str2;
        String str3;
        synchronized (this.bCA) {
            ArrayList arrayList = new ArrayList();
            apo W = W(cls);
            String a = a(W);
            if (this.bCz == null) {
                this.bCz = ct(z);
            }
            if (this.bCz == null || TextUtils.isEmpty(a) || str == 0) {
                return arrayList;
            }
            try {
                try {
                    cursor = this.bCz.query(a, null, str, null, null, null, null);
                    try {
                    } catch (Throwable th) {
                        th = th;
                        if (!z) {
                            atb.b(th, "DataBase", "searchListData");
                        }
                        if (cursor != null) {
                            try {
                                cursor.close();
                            } catch (Throwable th2) {
                                if (!z) {
                                    atb.b(th2, "DataBase", "searchListData");
                                }
                            }
                        }
                        try {
                            if (this.bCz != null) {
                                this.bCz.close();
                                this.bCz = null;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            if (!z) {
                                str2 = "DataBase";
                                str3 = "searchListData";
                                atb.b(th, str2, str3);
                            }
                        }
                        return arrayList;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    if (str != 0) {
                        try {
                            str.close();
                        } catch (Throwable th5) {
                            if (!z) {
                                atb.b(th5, "DataBase", "searchListData");
                            }
                        }
                    }
                    try {
                        if (this.bCz != null) {
                            this.bCz.close();
                            this.bCz = null;
                        }
                    } catch (Throwable th6) {
                        if (!z) {
                            atb.b(th6, "DataBase", "searchListData");
                        }
                    }
                    throw th;
                }
            } catch (Throwable th7) {
                th = th7;
                str = 0;
                if (str != 0) {
                }
                if (this.bCz != null) {
                }
                throw th;
            }
            if (cursor == null) {
                this.bCz.close();
                this.bCz = null;
                if (cursor != null) {
                    try {
                        cursor.close();
                    } catch (Throwable th8) {
                        if (!z) {
                            atb.b(th8, "DataBase", "searchListData");
                        }
                    }
                }
                try {
                    if (this.bCz != null) {
                        this.bCz.close();
                        this.bCz = null;
                    }
                } catch (Throwable th9) {
                    if (!z) {
                        atb.b(th9, "DataBase", "searchListData");
                    }
                }
                return arrayList;
            }
            while (cursor.moveToNext()) {
                arrayList.add(a(cursor, cls, W));
            }
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable th10) {
                    if (!z) {
                        atb.b(th10, "DataBase", "searchListData");
                    }
                }
            }
            try {
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
            } catch (Throwable th11) {
                th = th11;
                if (!z) {
                    str2 = "DataBase";
                    str3 = "searchListData";
                    atb.b(th, str2, str3);
                }
            }
            return arrayList;
        }
    }

    public final <T> void a(T t) {
        a((apn) t, false);
    }

    public final void a(Object obj, String str) {
        synchronized (this.bCA) {
            List a = a(str, (Class) obj.getClass(), false);
            if (a != null && a.size() != 0) {
                a(str, obj, false);
            }
            a((apn) obj, false);
        }
    }

    public final <T> void a(T t, boolean z) {
        ContentValues a;
        synchronized (this.bCA) {
            this.bCz = a();
            if (this.bCz == null) {
                return;
            }
            try {
                try {
                    SQLiteDatabase sQLiteDatabase = this.bCz;
                    apo W = W(t.getClass());
                    String a2 = a(W);
                    if (!TextUtils.isEmpty(a2) && t != null && sQLiteDatabase != null && (a = a(t, W)) != null) {
                        sQLiteDatabase.insert(a2, null, a);
                    }
                } catch (Throwable th) {
                    atb.b(th, "DataBase", "insertData");
                    if (this.bCz != null) {
                        this.bCz.close();
                    }
                }
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
            } catch (Throwable th2) {
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
                throw th2;
            }
        }
    }

    public final <T> void a(String str, Object obj) {
        a(str, obj, false);
    }

    public final <T> void a(String str, Object obj, boolean z) {
        synchronized (this.bCA) {
            if (obj == null) {
                return;
            }
            apo W = W(obj.getClass());
            String a = a(W);
            if (TextUtils.isEmpty(a)) {
                return;
            }
            ContentValues a2 = a(obj, W);
            if (a2 == null) {
                return;
            }
            this.bCz = a();
            if (this.bCz == null) {
                return;
            }
            try {
                try {
                    this.bCz.update(a, a2, str, null);
                } catch (Throwable th) {
                    if (z) {
                        th.printStackTrace();
                    } else {
                        atb.b(th, "DataBase", "updateData");
                    }
                    if (this.bCz != null) {
                        this.bCz.close();
                    }
                }
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
            } catch (Throwable th2) {
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
                throw th2;
            }
        }
    }

    public final <T> void f(String str, Class<T> cls) {
        synchronized (this.bCA) {
            String a = a(W(cls));
            if (TextUtils.isEmpty(a)) {
                return;
            }
            this.bCz = a();
            if (this.bCz == null) {
                return;
            }
            try {
                try {
                    this.bCz.delete(a, str, null);
                } catch (Throwable th) {
                    atb.b(th, "DataBase", "deleteData");
                    if (this.bCz != null) {
                        this.bCz.close();
                    }
                }
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
            } catch (Throwable th2) {
                if (this.bCz != null) {
                    this.bCz.close();
                    this.bCz = null;
                }
                throw th2;
            }
        }
    }

    public final <T> List<T> g(String str, Class<T> cls) {
        return a(str, (Class) cls, false);
    }
}
