/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aob
 * 原始类名 : SqliteDatabaseImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aob.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import android.util.SparseArray;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.FileDownloadDatabase;
import def.FileDownloadHelper;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: SqliteDatabaseImpl.java */
/* loaded from: classes3.dex */
public class SqliteDatabaseImpl implements FileDownloadDatabase {
    public static final String bxt = "filedownloaderConnection";
    public static final String xF = "filedownloader";
    private final SQLiteDatabase db = new SqliteDatabaseOpenHelper(apb.getAppContext()).getWritableDatabase();

    @Override // def.any
    public void io(int i) {
    }

    @Override // def.any
    public void is(int i) {
    }

    public static c TG() {
        return new DefaultTaskExecutor();
    }

    @Override // def.any
    public FileDownloadModel ip(int i) {
        Cursor cursor = null;
        try {
            Cursor rawQuery = this.db.rawQuery(apf.h("SELECT * FROM %s WHERE %s = ?", xF, FileDownloadModel.ID), new String[]{Integer.toString(i)});
            try {
                if (!rawQuery.moveToNext()) {
                    if (rawQuery != null) {
                        rawQuery.close();
                    }
                    return null;
                }
                FileDownloadModel e = e(rawQuery);
                if (rawQuery != null) {
                    rawQuery.close();
                }
                return e;
            } catch (Throwable th) {
                cursor = rawQuery;
                th = th;
                if (cursor != null) {
                    cursor.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // def.any
    public List<com.liulishuo.filedownloader.model.a> iq(int i) {
        Cursor cursor;
        ArrayList arrayList = new ArrayList();
        try {
            cursor = this.db.rawQuery(apf.h("SELECT * FROM %s WHERE %s = ?", bxt, "id"), new String[]{Integer.toString(i)});
            while (cursor.moveToNext()) {
                try {
                    com.liulishuo.filedownloader.model.a aVar = new com.liulishuo.filedownloader.model.a();
                    aVar.setId(i);
                    aVar.setIndex(cursor.getInt(cursor.getColumnIndex(com.liulishuo.filedownloader.model.a.bzS)));
                    aVar.setStartOffset(cursor.getLong(cursor.getColumnIndex(com.liulishuo.filedownloader.model.a.bzT)));
                    aVar.bN(cursor.getLong(cursor.getColumnIndex(com.liulishuo.filedownloader.model.a.bzU)));
                    aVar.bO(cursor.getLong(cursor.getColumnIndex(com.liulishuo.filedownloader.model.a.bzV)));
                    arrayList.add(aVar);
                } catch (Throwable th) {
                    th = th;
                    if (cursor != null) {
                        cursor.close();
                    }
                    throw th;
                }
            }
            if (cursor != null) {
                cursor.close();
            }
            return arrayList;
        } catch (Throwable th2) {
            th = th2;
            cursor = null;
        }
    }

    @Override // def.any
    public void ir(int i) {
        this.db.execSQL("DELETE FROM filedownloaderConnection WHERE id = " + i);
    }

    @Override // def.any
    public void a(com.liulishuo.filedownloader.model.a aVar) {
        this.db.insert(bxt, null, aVar.UJ());
    }

    @Override // def.any
    public void a(int i, int i2, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(com.liulishuo.filedownloader.model.a.bzU, Long.valueOf(j));
        this.db.update(bxt, contentValues, "id = ? AND connectionIndex = ?", new String[]{Integer.toString(i), Integer.toString(i2)});
    }

    @Override // def.any
    public void bc(int i, int i2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(FileDownloadModel.bAi, Integer.valueOf(i2));
        this.db.update(xF, contentValues, "_id = ? ", new String[]{Integer.toString(i)});
    }

    @Override // def.any
    public void b(FileDownloadModel fileDownloadModel) {
        this.db.insert(xF, null, fileDownloadModel.UJ());
    }

    @Override // def.any
    public void c(FileDownloadModel fileDownloadModel) {
        if (fileDownloadModel == null) {
            apc.d(this, "update but model == null!", new Object[0]);
        } else if (ip(fileDownloadModel.getId()) != null) {
            this.db.update(xF, fileDownloadModel.UJ(), "_id = ? ", new String[]{String.valueOf(fileDownloadModel.getId())});
        } else {
            b(fileDownloadModel);
        }
    }

    @Override // def.any
    public boolean remove(int i) {
        return this.db.delete(xF, "_id = ?", new String[]{String.valueOf(i)}) != 0;
    }

    @Override // def.any
    public void clear() {
        this.db.delete(xF, null, null);
        this.db.delete(bxt, null, null);
    }

    @Override // def.any
    public void a(int i, String str, long j, long j2, int i2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(FileDownloadModel.bAe, Long.valueOf(j));
        contentValues.put(FileDownloadModel.bAf, Long.valueOf(j2));
        contentValues.put(FileDownloadModel.ETAG, str);
        contentValues.put(FileDownloadModel.bAi, Integer.valueOf(i2));
        a(i, contentValues);
    }

    @Override // def.any
    public void a(int i, long j, String str, String str2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("status", (Byte) (byte) 2);
        contentValues.put(FileDownloadModel.bAf, Long.valueOf(j));
        contentValues.put(FileDownloadModel.ETAG, str);
        contentValues.put(FileDownloadModel.FILENAME, str2);
        a(i, contentValues);
    }

    @Override // def.any
    public void l(int i, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("status", (Byte) (byte) 3);
        contentValues.put(FileDownloadModel.bAe, Long.valueOf(j));
        a(i, contentValues);
    }

    @Override // def.any
    public void a(int i, Throwable th, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(FileDownloadModel.bAg, th.toString());
        contentValues.put("status", (Byte) (byte) -1);
        contentValues.put(FileDownloadModel.bAe, Long.valueOf(j));
        a(i, contentValues);
    }

    @Override // def.any
    public void b(int i, Throwable th) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(FileDownloadModel.bAg, th.toString());
        contentValues.put("status", (Byte) (byte) 5);
        a(i, contentValues);
    }

    @Override // def.any
    public void m(int i, long j) {
        remove(i);
    }

    @Override // def.any
    public void n(int i, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("status", (Byte) (byte) -2);
        contentValues.put(FileDownloadModel.bAe, Long.valueOf(j));
        a(i, contentValues);
    }

    @Override // def.any
    public any.a TB() {
        return new R(this);
    }

    public any.a a(SparseArray<FileDownloadModel> sparseArray, SparseArray<List<com.liulishuo.filedownloader.model.a>> sparseArray2) {
        return new R(sparseArray, sparseArray2);
    }

    private void a(int i, ContentValues contentValues) {
        this.db.update(xF, contentValues, "_id = ? ", new String[]{String.valueOf(i)});
    }

    /* compiled from: SqliteDatabaseImpl.java */
    public class R implements FileDownloadDatabase.a {
        private final SparseArray<FileDownloadModel> bxi;
        private final SparseArray<List<com.liulishuo.filedownloader.model.a>> bxj;
        private final SparseArray<FileDownloadModel> bxu;
        private b bxv;

        @Override // def.any.a
        public void d(FileDownloadModel fileDownloadModel) {
        }

        a(aob aobVar) {
            this(null, null);
        }

        a(SparseArray<FileDownloadModel> sparseArray, SparseArray<List<com.liulishuo.filedownloader.model.a>> sparseArray2) {
            this.bxu = new SparseArray<>();
            this.bxi = sparseArray;
            this.bxj = sparseArray2;
        }

        @Override // java.lang.Iterable
        public Iterator<FileDownloadModel> iterator() {
            b bVar = aob.this.new ArchTaskExecutor();
            this.bxv = bVar;
            return bVar;
        }

        @Override // def.any.a
        public void TC() {
            if (this.bxv != null) {
                this.bxv.TC();
            }
            int size = this.bxu.size();
            if (size < 0) {
                return;
            }
            aob.this.db.beginTransaction();
            for (int i = 0; i < size; i++) {
                try {
                    int keyAt = this.bxu.keyAt(i);
                    FileDownloadModel fileDownloadModel = this.bxu.get(keyAt);
                    aob.this.db.delete(aob.xF, "_id = ?", new String[]{String.valueOf(keyAt)});
                    aob.this.db.insert(aob.xF, null, fileDownloadModel.UJ());
                    if (fileDownloadModel.UM() > 1) {
                        List<com.liulishuo.filedownloader.model.a> iq = aob.this.iq(keyAt);
                        if (iq.size() > 0) {
                            aob.this.db.delete(aob.bxt, "id = ?", new String[]{String.valueOf(keyAt)});
                            for (com.liulishuo.filedownloader.model.a aVar : iq) {
                                aVar.setId(fileDownloadModel.getId());
                                aob.this.db.insert(aob.bxt, null, aVar.UJ());
                            }
                        }
                    }
                } catch (Throwable th) {
                    aob.this.db.endTransaction();
                    throw th;
                }
            }
            if (this.bxi != null && this.bxj != null) {
                int size2 = this.bxi.size();
                for (int i2 = 0; i2 < size2; i2++) {
                    int id = this.bxi.valueAt(i2).getId();
                    List<com.liulishuo.filedownloader.model.a> iq2 = aob.this.iq(id);
                    if (iq2 != null && iq2.size() > 0) {
                        this.bxj.put(id, iq2);
                    }
                }
            }
            aob.this.db.setTransactionSuccessful();
            aob.this.db.endTransaction();
        }

        @Override // def.any.a
        public void e(FileDownloadModel fileDownloadModel) {
            if (this.bxi != null) {
                this.bxi.put(fileDownloadModel.getId(), fileDownloadModel);
            }
        }

        @Override // def.any.a
        public void a(int i, FileDownloadModel fileDownloadModel) {
            this.bxu.put(i, fileDownloadModel);
        }
    }

    /* compiled from: SqliteDatabaseImpl.java */
    class ArchTaskExecutor implements Iterator<FileDownloadModel> {
        private final Cursor bxx;
        private final List<Integer> bxy = new ArrayList();
        private int bxz;

        b() {
            this.bxx = aob.this.db.rawQuery("SELECT * FROM filedownloader", null);
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.bxx.moveToNext();
        }

        @Override // java.util.Iterator
        /* renamed from: TE, reason: merged with bridge method [inline-methods] */
        public FileDownloadModel next() {
            FileDownloadModel e = aob.e(this.bxx);
            this.bxz = e.getId();
            return e;
        }

        @Override // java.util.Iterator
        public void remove() {
            this.bxy.add(Integer.valueOf(this.bxz));
        }

        void TC() {
            this.bxx.close();
            if (this.bxy.isEmpty()) {
                return;
            }
            String join = TextUtils.join(", ", this.bxy);
            if (apc.bBo) {
                apc.c(this, "delete %s", join);
            }
            aob.this.db.execSQL(apf.h("DELETE FROM %s WHERE %s IN (%s);", aob.xF, FileDownloadModel.ID, join));
            aob.this.db.execSQL(apf.h("DELETE FROM %s WHERE %s IN (%s);", aob.bxt, "id", join));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static FileDownloadModel e(Cursor cursor) {
        FileDownloadModel fileDownloadModel = new FileDownloadModel();
        fileDownloadModel.setId(cursor.getInt(cursor.getColumnIndex(FileDownloadModel.ID)));
        fileDownloadModel.setUrl(cursor.getString(cursor.getColumnIndex("url")));
        fileDownloadModel.f(cursor.getString(cursor.getColumnIndex(FileDownloadModel.bzY)), cursor.getShort(cursor.getColumnIndex(FileDownloadModel.bAa)) == 1);
        fileDownloadModel.n((byte) cursor.getShort(cursor.getColumnIndex("status")));
        fileDownloadModel.bP(cursor.getLong(cursor.getColumnIndex(FileDownloadModel.bAe)));
        fileDownloadModel.bR(cursor.getLong(cursor.getColumnIndex(FileDownloadModel.bAf)));
        fileDownloadModel.dE(cursor.getString(cursor.getColumnIndex(FileDownloadModel.bAg)));
        fileDownloadModel.setETag(cursor.getString(cursor.getColumnIndex(FileDownloadModel.ETAG)));
        fileDownloadModel.dF(cursor.getString(cursor.getColumnIndex(FileDownloadModel.FILENAME)));
        fileDownloadModel.iE(cursor.getInt(cursor.getColumnIndex(FileDownloadModel.bAi)));
        return fileDownloadModel;
    }

    /* compiled from: SqliteDatabaseImpl.java */
    public static class DefaultTaskExecutor implements FileDownloadHelper.c {
        @Override // def.apb.c
        public any TF() {
            return new SqliteDatabaseImpl();
        }
    }
}
