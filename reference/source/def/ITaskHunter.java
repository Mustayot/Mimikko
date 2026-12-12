/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ann
 * 原始类名 : ITaskHunter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ann.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.message.MessageSnapshot;
import def.IDownloadSpeed;

/* compiled from: ITaskHunter.java */
/* loaded from: classes3.dex */
public interface ITaskHunter extends IDownloadSpeed.a {

    /* compiled from: ITaskHunter.java */
    public interface R {
        anj Ss();

        boolean a(MessageSnapshot messageSnapshot);

        boolean b(MessageSnapshot messageSnapshot);

        boolean c(MessageSnapshot messageSnapshot);

        boolean d(MessageSnapshot messageSnapshot);

        MessageSnapshot n(Throwable th);
    }

    /* compiled from: ITaskHunter.java */
    public interface ArchTaskExecutor {
        boolean c(amx amxVar);

        void start();
    }

    byte RN();

    Throwable RQ();

    boolean RR();

    boolean RT();

    int RV();

    boolean RX();

    void St();

    long Su();

    void free();

    String getEtag();

    long getTotalBytes();

    boolean pause();

    void reset();
}
