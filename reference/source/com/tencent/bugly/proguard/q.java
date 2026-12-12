package com.tencent.bugly.proguard;

import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import com.tencent.bugly.beta.download.DownloadListener;
import com.tencent.bugly.beta.download.DownloadTask;
import com.tencent.bugly.beta.tinker.TinkerManager;
import com.tencent.bugly.beta.upgrade.BetaGrayStrategy;
import com.tencent.sonic.sdk.SonicSession;
import java.io.File;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class q {
    public static q a = new q();
    public BetaGrayStrategy b;
    public DownloadTask c;
    public final Handler d = new Handler(Looper.getMainLooper());
    private DownloadListener e = new com.tencent.bugly.beta.download.a(4, this, 0);

    public synchronized void a(int i, y yVar, boolean z) {
        final u b;
        this.b = a(yVar);
        if (i == 0 && this.b != null) {
            if (this.b != null && this.b.a != null && this.b.a.f != null) {
                File file = com.tencent.bugly.beta.global.e.E.G;
                if (file != null && file.exists() && com.tencent.bugly.beta.global.a.a(file, this.b.a.f.a, "SHA")) {
                    an.a("patch has downloaded!", new Object[0]);
                    if (!com.tencent.bugly.beta.global.e.E.N && com.tencent.bugly.beta.global.e.E.O <= 3) {
                        an.a("patch has downloaded but not patched execute patch!", new Object[0]);
                        com.tencent.bugly.beta.global.e eVar = com.tencent.bugly.beta.global.e.E;
                        int i2 = eVar.O;
                        eVar.O = i2 + 1;
                        com.tencent.bugly.beta.global.a.a("PATCH_MAX_TIMES", String.valueOf(i2));
                        com.tencent.bugly.beta.global.a.a(file, com.tencent.bugly.beta.global.e.E.H);
                        TinkerManager.getInstance().onDownloadSuccess(com.tencent.bugly.beta.global.e.E.H.getAbsolutePath(), com.tencent.bugly.beta.global.e.E.V);
                    }
                    return;
                }
                if (com.tencent.bugly.beta.global.e.E.W != null && (b = this.b.a.b()) != null) {
                    this.d.post(new Runnable() { // from class: com.tencent.bugly.proguard.q.1
                        @Override // java.lang.Runnable
                        public void run() {
                            com.tencent.bugly.beta.global.e.E.W.onPatchReceived(b.a());
                        }
                    });
                }
                if ((com.tencent.bugly.beta.global.e.E.Y || z) && com.tencent.bugly.beta.global.e.E.Z) {
                    a();
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v9 */
    public BetaGrayStrategy a(y yVar) {
        int i;
        y yVar2 = yVar;
        BetaGrayStrategy betaGrayStrategy = (BetaGrayStrategy) com.tencent.bugly.beta.global.a.a("st.bch", BetaGrayStrategy.CREATOR);
        if (betaGrayStrategy == null || betaGrayStrategy.a == null) {
            com.tencent.bugly.beta.global.a.a("st.bch");
            betaGrayStrategy = null;
        }
        if (yVar2 != null) {
            if (yVar2.n != 1 && betaGrayStrategy != null && !TextUtils.isEmpty(betaGrayStrategy.a.m) && TextUtils.equals(yVar2.m, betaGrayStrategy.a.m)) {
                p.a.a(new w("recall", System.currentTimeMillis(), (byte) 0, 0L, null, betaGrayStrategy.a.m, betaGrayStrategy.a.p, null));
                com.tencent.bugly.beta.global.a.a("st.bch");
                com.tencent.bugly.beta.global.e.E.p.a(betaGrayStrategy.a.f.b, com.tencent.bugly.beta.global.e.E.I.getAbsolutePath(), null, betaGrayStrategy.a.f.a).delete(true);
                File file = com.tencent.bugly.beta.global.e.E.H;
                if (file != null && file.exists() && file.delete()) {
                    an.a("delete tmpPatchFile", new Object[0]);
                }
                File file2 = com.tencent.bugly.beta.global.e.E.G;
                if (file2 != null && file2.exists() && file2.delete()) {
                    i = 0;
                    an.a("delete patchFile", new Object[0]);
                } else {
                    i = 0;
                }
                com.tencent.bugly.beta.global.a.a("IS_PATCH_ROLL_BACK", true);
                an.a("patch rollback", new Object[i]);
                if (!ap.b(com.tencent.bugly.beta.global.e.E.s)) {
                    TinkerManager.getInstance().onPatchRollback(true);
                } else {
                    TinkerManager.getInstance().onPatchRollback(i);
                }
                betaGrayStrategy = null;
            }
            if (yVar2.n != 1) {
                yVar2 = null;
            }
        }
        if (yVar2 != null) {
            BetaGrayStrategy betaGrayStrategy2 = new BetaGrayStrategy();
            betaGrayStrategy2.a = yVar2;
            betaGrayStrategy2.e = System.currentTimeMillis();
            if (betaGrayStrategy != null && (!TextUtils.equals(betaGrayStrategy.a.f.b, yVar2.f.b) || (yVar2.l != null && TextUtils.equals(yVar2.l.get("H1"), SonicSession.OFFLINE_MODE_FALSE)))) {
                com.tencent.bugly.beta.global.e.E.M = yVar2.l.get("H2");
                com.tencent.bugly.beta.global.e.E.p.a(betaGrayStrategy.a.f.b, com.tencent.bugly.beta.global.e.E.I.getAbsolutePath(), null, null).delete(true);
                if (betaGrayStrategy.a.p == 3) {
                    File file3 = com.tencent.bugly.beta.global.e.E.H;
                    if (file3 != null && file3.exists() && file3.delete()) {
                        an.a("delete tmpPatchFile", new Object[0]);
                    }
                    File file4 = com.tencent.bugly.beta.global.e.E.G;
                    if (file4 != null && file4.exists() && file4.delete()) {
                        com.tencent.bugly.beta.global.e.E.L = "";
                        an.a("delete patchFile", new Object[0]);
                    }
                }
            }
            com.tencent.bugly.beta.global.a.a("st.bch", betaGrayStrategy2);
            an.a("onUpgradeReceived: %s [type: %d]", yVar2, Integer.valueOf(yVar2.p));
            return betaGrayStrategy2;
        }
        if (betaGrayStrategy == null || betaGrayStrategy.a == null || betaGrayStrategy.a.p != 3) {
            return null;
        }
        return betaGrayStrategy;
    }

    private void a() {
        if (this.b == null) {
            return;
        }
        if (this.c == null) {
            this.c = com.tencent.bugly.beta.global.e.E.p.a(this.b.a.f.b, com.tencent.bugly.beta.global.e.E.I.getAbsolutePath(), null, this.b.a.f.a);
        }
        if (this.c == null) {
            return;
        }
        this.c.addListener(this.e);
        this.c.setNeededNotify(false);
        this.c.download();
    }
}
