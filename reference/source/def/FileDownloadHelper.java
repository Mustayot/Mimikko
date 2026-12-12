/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apb
 * 原始类名 : FileDownloadHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.io.File;
import java.io.IOException;

/* compiled from: FileDownloadHelper.java */
/* loaded from: classes3.dex */
public class FileDownloadHelper {

    @SuppressLint({"StaticFieldLeak"})
    private static Context bBn;

    /* compiled from: FileDownloadHelper.java */
    public interface R {
        int a(int i, String str, String str2, long j);
    }

    /* compiled from: FileDownloadHelper.java */
    public interface ArchTaskExecutor {
        anv dv(String str) throws IOException;
    }

    /* compiled from: FileDownloadHelper.java */
    public interface DefaultTaskExecutor {
        any TF();
    }

    /* compiled from: FileDownloadHelper.java */
    public interface TaskExecutor {
        int a(int i, String str, String str2, boolean z);

        int b(String str, String str2, boolean z);
    }

    /* compiled from: FileDownloadHelper.java */
    public interface FastSafeIterableMap {
        aow M(File file) throws IOException;

        boolean Vu();
    }

    public static void bG(Context context) {
        bBn = context;
    }

    public static Context getAppContext() {
        return bBn;
    }

    public static boolean a(int i, String str, boolean z, boolean z2) {
        if (!z && str != null) {
            File file = new File(str);
            if (file.exists()) {
                com.liulishuo.filedownloader.message.c.UF().s(com.liulishuo.filedownloader.message.d.a(i, file, z2));
                return true;
            }
        }
        return false;
    }

    public static boolean a(int i, FileDownloadModel fileDownloadModel, ano anoVar, boolean z) {
        if (!anoVar.a(fileDownloadModel)) {
            return false;
        }
        com.liulishuo.filedownloader.message.c.UF().s(com.liulishuo.filedownloader.message.d.a(i, fileDownloadModel.UK(), fileDownloadModel.getTotal(), z));
        return true;
    }

    public static boolean a(int i, long j, String str, String str2, ano anoVar) {
        int n;
        if (str2 == null || str == null || (n = anoVar.n(str, i)) == 0) {
            return false;
        }
        com.liulishuo.filedownloader.message.c.UF().s(com.liulishuo.filedownloader.message.d.a(i, j, new PathConflictException(n, str, str2)));
        return true;
    }
}
