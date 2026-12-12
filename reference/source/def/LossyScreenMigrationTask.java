/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hi
 * 原始类名 : LossyScreenMigrationTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Point;
import com.android.launcher3.al;
import com.android.launcher3.model.f;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: LossyScreenMigrationTask.java */
/* loaded from: classes3.dex */
public class LossyScreenMigrationTask extends com.android.launcher3.model.f {
    private final com.android.launcher3.util.n<f.a> aiL;
    private final com.android.launcher3.util.n<f.a> aiM;
    private final SQLiteDatabase rd;

    protected hi(Context context, com.android.launcher3.y yVar, SQLiteDatabase sQLiteDatabase) {
        super(context, yVar, aD(context), new Point(yVar.numColumns, yVar.numRows + 1), new Point(yVar.numColumns, yVar.numRows));
        this.rd = sQLiteDatabase;
        this.aiL = new com.android.launcher3.util.n<>();
        this.aiM = new com.android.launcher3.util.n<>();
    }

    @Override // com.android.launcher3.model.f
    protected Cursor a(String[] strArr, String str) {
        return this.rd.query(al.d.xF, strArr, str, null, null, null, null);
    }

    @Override // com.android.launcher3.model.f
    protected void a(f.a aVar) {
        this.aiM.put(aVar.id, aVar.rn());
    }

    @Override // com.android.launcher3.model.f
    protected ArrayList<f.a> B(long j) {
        ArrayList<f.a> B = super.B(j);
        Iterator<f.a> it = B.iterator();
        while (it.hasNext()) {
            f.a next = it.next();
            this.aiL.put(next.id, next.rn());
            next.tO++;
            this.aiM.put(next.id, next.rn());
        }
        return B;
    }

    public void sl() {
        A(0L);
        ContentValues contentValues = new ContentValues();
        Iterator<f.a> it = this.aiM.iterator();
        while (it.hasNext()) {
            f.a next = it.next();
            f.a aVar = this.aiL.get(next.id);
            if (aVar.tN != next.tN || aVar.tO != next.tO || aVar.spanX != next.spanX || aVar.spanY != next.spanY) {
                contentValues.clear();
                next.d(contentValues);
                this.rd.update(al.d.xF, contentValues, "_id = ?", new String[]{Long.toString(next.id)});
            }
        }
        Iterator<f.a> it2 = this.adw.iterator();
        while (it2.hasNext()) {
            this.adu.add(Long.valueOf(it2.next().id));
        }
        if (this.adu.isEmpty()) {
            return;
        }
        this.rd.delete(al.d.xF, com.android.launcher3.bf.a(FileDownloadModel.ID, this.adu), null);
    }
}
