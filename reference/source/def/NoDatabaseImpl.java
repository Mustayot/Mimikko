/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anz
 * 原始类名 : NoDatabaseImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.SparseArray;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.FileDownloadDatabase;
import def.FileDownloadHelper;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: NoDatabaseImpl.java */
/* loaded from: classes3.dex */
public class NoDatabaseImpl implements FileDownloadDatabase {
    final SparseArray<FileDownloadModel> bxi = new SparseArray<>();
    final SparseArray<List<com.liulishuo.filedownloader.model.a>> bxj = new SparseArray<>();

    @Override // def.any
    public void a(int i, long j, String str, String str2) {
    }

    @Override // def.any
    public void a(int i, String str, long j, long j2, int i2) {
    }

    @Override // def.any
    public void a(int i, Throwable th, long j) {
    }

    @Override // def.any
    public void b(int i, Throwable th) {
    }

    @Override // def.any
    public void bc(int i, int i2) {
    }

    @Override // def.any
    public void io(int i) {
    }

    @Override // def.any
    public void is(int i) {
    }

    @Override // def.any
    public void l(int i, long j) {
    }

    @Override // def.any
    public void n(int i, long j) {
    }

    public static c TD() {
        return new DefaultTaskExecutor();
    }

    @Override // def.any
    public FileDownloadModel ip(int i) {
        return this.bxi.get(i);
    }

    @Override // def.any
    public List<com.liulishuo.filedownloader.model.a> iq(int i) {
        ArrayList arrayList = new ArrayList();
        List<com.liulishuo.filedownloader.model.a> list = this.bxj.get(i);
        if (list != null) {
            arrayList.addAll(list);
        }
        return arrayList;
    }

    @Override // def.any
    public void ir(int i) {
        this.bxj.remove(i);
    }

    @Override // def.any
    public void a(com.liulishuo.filedownloader.model.a aVar) {
        int id = aVar.getId();
        List<com.liulishuo.filedownloader.model.a> list = this.bxj.get(id);
        if (list == null) {
            list = new ArrayList<>();
            this.bxj.put(id, list);
        }
        list.add(aVar);
    }

    @Override // def.any
    public void a(int i, int i2, long j) {
        List<com.liulishuo.filedownloader.model.a> list = this.bxj.get(i);
        if (list == null) {
            return;
        }
        for (com.liulishuo.filedownloader.model.a aVar : list) {
            if (aVar.getIndex() == i2) {
                aVar.bN(j);
                return;
            }
        }
    }

    @Override // def.any
    public void b(FileDownloadModel fileDownloadModel) {
        this.bxi.put(fileDownloadModel.getId(), fileDownloadModel);
    }

    @Override // def.any
    public void c(FileDownloadModel fileDownloadModel) {
        if (fileDownloadModel == null) {
            apc.d(this, "update but model == null!", new Object[0]);
        } else if (ip(fileDownloadModel.getId()) != null) {
            this.bxi.remove(fileDownloadModel.getId());
            this.bxi.put(fileDownloadModel.getId(), fileDownloadModel);
        } else {
            b(fileDownloadModel);
        }
    }

    @Override // def.any
    public boolean remove(int i) {
        this.bxi.remove(i);
        return true;
    }

    @Override // def.any
    public void clear() {
        this.bxi.clear();
    }

    @Override // def.any
    public void m(int i, long j) {
        remove(i);
    }

    @Override // def.any
    public any.a TB() {
        return new R();
    }

    /* compiled from: NoDatabaseImpl.java */
    class R implements FileDownloadDatabase.a {
        @Override // def.any.a
        public void TC() {
        }

        @Override // def.any.a
        public void a(int i, FileDownloadModel fileDownloadModel) {
        }

        @Override // def.any.a
        public void d(FileDownloadModel fileDownloadModel) {
        }

        @Override // def.any.a
        public void e(FileDownloadModel fileDownloadModel) {
        }

        a() {
        }

        @Override // java.lang.Iterable
        public Iterator<FileDownloadModel> iterator() {
            return anz.this.new ArchTaskExecutor();
        }
    }

    /* compiled from: NoDatabaseImpl.java */
    class ArchTaskExecutor implements Iterator<FileDownloadModel> {
        @Override // java.util.Iterator
        /* renamed from: TE, reason: merged with bridge method [inline-methods] */
        public FileDownloadModel next() {
            return null;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return false;
        }

        @Override // java.util.Iterator
        public void remove() {
        }

        b() {
        }
    }

    /* compiled from: NoDatabaseImpl.java */
    public static class DefaultTaskExecutor implements FileDownloadHelper.c {
        @Override // def.apb.c
        public any TF() {
            return new NoDatabaseImpl();
        }
    }
}
