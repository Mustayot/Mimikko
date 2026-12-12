/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.any
 * 原始类名 : FileDownloadDatabase
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/any.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.util.List;

/* compiled from: FileDownloadDatabase.java */
/* loaded from: classes3.dex */
public interface FileDownloadDatabase {

    /* compiled from: FileDownloadDatabase.java */
    public interface R extends Iterable<FileDownloadModel> {
        void TC();

        void a(int i, FileDownloadModel fileDownloadModel);

        void d(FileDownloadModel fileDownloadModel);

        void e(FileDownloadModel fileDownloadModel);
    }

    a TB();

    void a(int i, int i2, long j);

    void a(int i, long j, String str, String str2);

    void a(int i, String str, long j, long j2, int i2);

    void a(int i, Throwable th, long j);

    void a(com.liulishuo.filedownloader.model.a aVar);

    void b(int i, Throwable th);

    void b(FileDownloadModel fileDownloadModel);

    void bc(int i, int i2);

    void c(FileDownloadModel fileDownloadModel);

    void clear();

    void io(int i);

    FileDownloadModel ip(int i);

    List<com.liulishuo.filedownloader.model.a> iq(int i);

    void ir(int i);

    void is(int i);

    void l(int i, long j);

    void m(int i, long j);

    void n(int i, long j);

    boolean remove(int i);
}
