/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aof
 * 原始类名 : CustomComponentHolder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aof.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.liulishuo.filedownloader.services.c;
import def.FileDownloadDatabase;
import def.FileDownloadHelper;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;

/* compiled from: CustomComponentHolder.java */
/* loaded from: classes3.dex */
public class CustomComponentHolder {
    private com.liulishuo.filedownloader.services.c bxP;
    private apb.a bxQ;
    private apb.b bxR;
    private apb.e bxS;
    private any bxT;
    private apb.d bxU;
    private com.liulishuo.filedownloader.services.i bxV;

    /* compiled from: CustomComponentHolder.java */
    private static final class R {
        private static final aof bxW = new CustomComponentHolder();

        private a() {
        }
    }

    public static aof TO() {
        return a.bxW;
    }

    public void a(c.a aVar) {
        synchronized (this) {
            this.bxP = new com.liulishuo.filedownloader.services.c(aVar);
            this.bxR = null;
            this.bxS = null;
            this.bxT = null;
            this.bxU = null;
        }
    }

    public anv dy(String str) throws IOException {
        return TV().dv(str);
    }

    public aow L(File file) throws IOException {
        return TW().M(file);
    }

    public apb.d TP() {
        if (this.bxU != null) {
            return this.bxU;
        }
        synchronized (this) {
            if (this.bxU == null) {
                this.bxU = TX().Vc();
            }
        }
        return this.bxU;
    }

    public any TQ() {
        if (this.bxT != null) {
            return this.bxT;
        }
        synchronized (this) {
            if (this.bxT == null) {
                this.bxT = TX().UY();
                a(this.bxT.TB());
            }
        }
        return this.bxT;
    }

    public com.liulishuo.filedownloader.services.i TR() {
        if (this.bxV != null) {
            return this.bxV;
        }
        synchronized (this) {
            if (this.bxV == null) {
                this.bxV = TX().Vd();
            }
        }
        return this.bxV;
    }

    public int TS() {
        return TX().TS();
    }

    public boolean TT() {
        return TW().Vu();
    }

    public int a(int i, String str, String str2, long j) {
        return TU().a(i, str, str2, j);
    }

    private apb.a TU() {
        if (this.bxQ != null) {
            return this.bxQ;
        }
        synchronized (this) {
            if (this.bxQ == null) {
                this.bxQ = TX().Vb();
            }
        }
        return this.bxQ;
    }

    private apb.b TV() {
        if (this.bxR != null) {
            return this.bxR;
        }
        synchronized (this) {
            if (this.bxR == null) {
                this.bxR = TX().Va();
            }
        }
        return this.bxR;
    }

    private apb.e TW() {
        if (this.bxS != null) {
            return this.bxS;
        }
        synchronized (this) {
            if (this.bxS == null) {
                this.bxS = TX().UZ();
            }
        }
        return this.bxS;
    }

    private com.liulishuo.filedownloader.services.c TX() {
        if (this.bxP != null) {
            return this.bxP;
        }
        synchronized (this) {
            if (this.bxP == null) {
                this.bxP = new com.liulishuo.filedownloader.services.c();
            }
        }
        return this.bxP;
    }

    /* JADX WARN: Code restructure failed: missing block: B:60:0x00d1, code lost:
    
        if (r5.UK() > 0) goto L44;
     */
    /* JADX WARN: Removed duplicated region for block: B:59:0x00c9 A[Catch: all -> 0x00f9, TryCatch #0 {all -> 0x00f9, blocks: (B:32:0x00ee, B:21:0x00fc, B:23:0x0112, B:25:0x0116, B:26:0x012e, B:27:0x0136, B:56:0x00a1, B:57:0x00c2, B:59:0x00c9, B:62:0x00d7, B:65:0x00e2), top: B:31:0x00ee }] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x00d5  */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void a(any.a aVar) {
        long j;
        long j2;
        boolean z;
        Iterator<FileDownloadModel> it = aVar.iterator();
        apb.d TP = TO().TP();
        long currentTimeMillis = System.currentTimeMillis();
        long j3 = 0;
        long j4 = 0;
        long j5 = 0;
        while (it.hasNext()) {
            try {
                FileDownloadModel next = it.next();
                if (next.RN() == 3 || next.RN() == 2 || next.RN() == -1 || (next.RN() == 1 && next.UK() > 0)) {
                    next.n((byte) -2);
                }
                String targetFilePath = next.getTargetFilePath();
                if (targetFilePath == null) {
                    j = currentTimeMillis;
                    j2 = j3;
                    z = true;
                } else {
                    File file = new File(targetFilePath);
                    if (next.RN() == -2 && apf.a(next.getId(), next, next.getPath(), null)) {
                        File file2 = new File(next.Ug());
                        if (!file2.exists() && file.exists()) {
                            boolean renameTo = file.renameTo(file2);
                            if (apc.bBo) {
                                j = currentTimeMillis;
                                j2 = j3;
                                apc.c(any.class, "resume from the old no-temp-file architecture [%B], [%s]->[%s]", Boolean.valueOf(renameTo), file.getPath(), file2.getPath());
                                if (next.RN() != 1) {
                                }
                                if (apf.b(next.getId(), next) && !file.exists()) {
                                    z = false;
                                }
                                z = true;
                            }
                        }
                    }
                    j = currentTimeMillis;
                    j2 = j3;
                    if (next.RN() != 1) {
                    }
                    if (apf.b(next.getId(), next)) {
                        z = false;
                    }
                    z = true;
                }
                if (z) {
                    try {
                        it.remove();
                        aVar.d(next);
                        j4++;
                        j3 = j2;
                    } catch (Throwable th) {
                        th = th;
                        apf.bI(apb.getAppContext());
                        aVar.TC();
                        if (apc.bBo) {
                            apc.c(any.class, "refreshed data count: %d , delete data count: %d, reset id count: %d. consume %d", Long.valueOf(j2), Long.valueOf(j4), Long.valueOf(j5), Long.valueOf(System.currentTimeMillis() - j));
                        }
                        throw th;
                    }
                } else {
                    int id = next.getId();
                    int a2 = TP.a(id, next.getUrl(), next.getPath(), next.RD());
                    if (a2 != id) {
                        if (apc.bBo) {
                            apc.c(any.class, "the id is changed on restoring from db: old[%d] -> new[%d]", Integer.valueOf(id), Integer.valueOf(a2));
                        }
                        next.setId(a2);
                        aVar.a(id, next);
                        j5++;
                    }
                    aVar.e(next);
                    j3 = j2 + 1;
                }
                currentTimeMillis = j;
            } catch (Throwable th2) {
                th = th2;
                j = currentTimeMillis;
                j2 = j3;
            }
        }
        long j6 = currentTimeMillis;
        long j7 = j3;
        apf.bI(apb.getAppContext());
        aVar.TC();
        if (apc.bBo) {
            apc.c(any.class, "refreshed data count: %d , delete data count: %d, reset id count: %d. consume %d", Long.valueOf(j7), Long.valueOf(j4), Long.valueOf(j5), Long.valueOf(System.currentTimeMillis() - j6));
        }
    }
}
