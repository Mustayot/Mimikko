/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amm
 * 原始类名 : BaseDownloadTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ITaskHunter;

/* compiled from: BaseDownloadTask.java */
/* loaded from: classes3.dex */
public interface BaseDownloadTask {
    public static final int buK = 10;

    /* compiled from: BaseDownloadTask.java */
    public interface R {
        void a(amm ammVar);
    }

    /* compiled from: BaseDownloadTask.java */
    public interface ArchTaskExecutor {
        amm RZ();

        ann.a Sa();

        boolean Sb();

        int Sc();

        void Sd();

        boolean Se();

        void Sf();

        void Sg();

        void Sh();

        Object Si();

        boolean Sj();

        boolean b(amx amxVar);

        void free();

        boolean hM(int i);

        void hN(int i);
    }

    /* compiled from: BaseDownloadTask.java */
    public interface DefaultTaskExecutor {
        int Sk();
    }

    /* compiled from: BaseDownloadTask.java */
    public interface TaskExecutor {
        void Sl();

        void Sm();

        void onBegin();
    }

    amm H(String str, String str2);

    int RA();

    int RB();

    int RC();

    boolean RD();

    String RE();

    amx RF();

    int RG();

    int RH();

    long RI();

    int RJ();

    int RK();

    long RL();

    int RM();

    byte RN();

    boolean RO();

    Throwable RP();

    Throwable RQ();

    boolean RR();

    boolean RS();

    boolean RT();

    int RU();

    int RV();

    boolean RW();

    boolean RX();

    boolean RY();

    amm Ru();

    int Rv();

    c Rw();

    boolean Rx();

    boolean Ry();

    boolean Rz();

    amm a(a aVar);

    amm a(amx amxVar);

    amm ag(Object obj);

    amm b(a aVar);

    boolean c(a aVar);

    boolean cancel();

    amm cg(boolean z);

    amm ch(boolean z);

    amm ci(boolean z);

    /* renamed from: do, reason: not valid java name */
    amm mo302do(String str);

    amm dp(String str);

    amm dq(String str);

    amm e(String str, boolean z);

    amm g(int i, Object obj);

    String getEtag();

    int getId();

    String getPath();

    Object getTag();

    Object getTag(int i);

    String getTargetFilePath();

    String getUrl();

    amm hI(int i);

    amm hJ(int i);

    amm hK(int i);

    amm hL(int i);

    boolean isRunning();

    boolean pause();

    int start();
}
