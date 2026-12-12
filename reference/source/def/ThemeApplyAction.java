/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfe
 * 原始类名 : ThemeApplyAction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.support.annotation.NonNull;
import java.lang.ref.WeakReference;

/* compiled from: ThemeApplyAction.java */
/* loaded from: classes3.dex */
public class ThemeApplyAction {
    private static final String TAG = "bfe";
    private WeakReference<Activity> bRY;
    private bff cQU;
    private b cQV = new ArchTaskExecutor();
    private long cQW;
    private Context mContext;

    public bfe(@NonNull Activity activity, @NonNull bff bffVar) {
        this.mContext = activity.getApplicationContext();
        this.bRY = new WeakReference<>(activity);
        this.cQU = bffVar;
    }

    public void ats() {
        if (bfc.atp().atr()) {
            return;
        }
        this.cQW = SystemClock.elapsedRealtime();
        afu();
        bfd.execute(new R());
    }

    public void afu() {
        bfc.atp().eE(true);
        bfg bfgVar = this.cQU.cRd != null ? this.cQU.cRd.get() : null;
        if (bfgVar != null) {
            bfgVar.afu();
        }
    }

    public void afv() {
        bfc.atp().eE(false);
        bfc.atp().atq();
        att();
        bfg bfgVar = this.cQU.cRd != null ? this.cQU.cRd.get() : null;
        if (bfgVar != null) {
            bfgVar.afv();
        }
        bfn.d(TAG, "applyTheme time spent=" + (SystemClock.elapsedRealtime() - this.cQW));
    }

    private void att() {
        Activity activity;
        if (!this.cQU.cRc || (activity = this.bRY.get()) == null) {
            return;
        }
        activity.finish();
    }

    public void atu() {
        if (this.bRY != null) {
            this.bRY.clear();
            this.bRY = null;
        }
    }

    /* compiled from: ThemeApplyAction.java */
    class ArchTaskExecutor extends Handler {
        public b() {
            super(Looper.getMainLooper());
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            bfe.this.afv();
        }
    }

    /* compiled from: ThemeApplyAction.java */
    private class R implements Runnable {
        private a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            bff bffVar = bfe.this.cQU;
            bfa bfaVar = new ThemeInfo();
            bfaVar.themeType = bffVar.themeType;
            bfaVar.packageName = bffVar.cQZ;
            bfaVar.name = bffVar.cQY;
            bfc.atp().d(bfe.this.mContext, bfaVar);
            bfc.atp().amR();
            bfe.this.cQV.obtainMessage().sendToTarget();
        }
    }
}
