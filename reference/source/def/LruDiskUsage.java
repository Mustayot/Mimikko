/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.yb
 * 原始类名 : LruDiskUsage
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/yb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* compiled from: LruDiskUsage.java */
/* loaded from: classes.dex */
public abstract class LruDiskUsage implements DiskUsage {
    private static final ckk aQc = ckl.pG("LruDiskUsage");
    private final ExecutorService aQU = Executors.newSingleThreadExecutor();

    protected abstract boolean a(File file, long j, int i);

    @Override // def.xx
    public void u(File file) throws IOException {
        this.aQU.submit(new R(file));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B(File file) throws IOException {
        ya.y(file);
        I(ya.x(file.getParentFile()));
    }

    private void I(List<File> list) {
        long J = J(list);
        int size = list.size();
        for (File file : list) {
            if (!a(file, J, size)) {
                long length = file.length();
                if (file.delete()) {
                    size--;
                    J -= length;
                    aQc.info("Cache file " + file + " is deleted because it exceeds cache limit");
                } else {
                    aQc.error("Error deleting file " + file + " for trimming cache");
                }
            }
        }
    }

    private long J(List<File> list) {
        Iterator<File> it = list.iterator();
        long j = 0;
        while (it.hasNext()) {
            j += it.next().length();
        }
        return j;
    }

    /* compiled from: LruDiskUsage.java */
    private class R implements Callable<Void> {
        private final File file;

        public a(File file) {
            this.file = file;
        }

        @Override // java.util.concurrent.Callable
        public Void call() throws Exception {
            yb.this.B(this.file);
            return null;
        }
    }
}
