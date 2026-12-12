/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfc
 * 原始类名 : ThemeUpdateManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.support.annotation.NonNull;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: ThemeUpdateManager.java */
/* loaded from: classes3.dex */
public final class ThemeUpdateManager {
    private static final String TAG = "ThemeUpdateManager";
    public static final String cQQ = "sp_key_icon_strategy_version";
    public static final int cQR = 1;
    private static bfc cQS = new ThemeUpdateManager();
    private boolean cQT;
    ArrayList<a> mListeners = new ArrayList<>();

    /* compiled from: ThemeUpdateManager.java */
    public interface R {
        void amB();

        void amC();
    }

    public static bfc atp() {
        return cQS;
    }

    public void a(a aVar) {
        if (this.mListeners.contains(aVar)) {
            return;
        }
        this.mListeners.add(aVar);
    }

    public void b(a aVar) {
        this.mListeners.remove(aVar);
    }

    public void amR() {
        Iterator it = ((List) this.mListeners.clone()).iterator();
        while (it.hasNext()) {
            ((a) it.next()).amB();
        }
    }

    public void atq() {
        Iterator it = ((List) this.mListeners.clone()).iterator();
        while (it.hasNext()) {
            ((a) it.next()).amC();
        }
    }

    @NonNull
    public bfa c(@NonNull Context context, bfa bfaVar) {
        if (bfaVar == null) {
            bfaVar = new ThemeInfo();
        }
        SharedPreferences prefs = bfd.getPrefs(context);
        bfaVar.themeType = prefs.getInt(bes.cQH, 0);
        bfaVar.name = prefs.getString(bes.cQI, "");
        bfaVar.packageName = prefs.getString(bes.cQJ, "");
        bfaVar.filePath = prefs.getString(bes.cQK, "");
        bfaVar.versionCode = prefs.getInt(bes.cQL, 0);
        return bfaVar;
    }

    public void d(@NonNull Context context, @NonNull bfa bfaVar) {
        bfd.getPrefs(context).edit().putInt(bes.cQH, bfaVar.themeType).putString(bes.cQI, bfaVar.name).putString(bes.cQJ, bfaVar.packageName).putString(bes.cQK, bfaVar.filePath).putInt(bes.cQL, bfaVar.versionCode).apply();
    }

    public boolean fO(@NonNull Context context) {
        SharedPreferences prefs = bfd.getPrefs(context);
        if (1 == prefs.getInt(cQQ, 0)) {
            return false;
        }
        prefs.edit().putInt(cQQ, 1).apply();
        return true;
    }

    public void eE(boolean z) {
        this.cQT = z;
    }

    public boolean atr() {
        return this.cQT;
    }
}
