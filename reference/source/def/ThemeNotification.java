/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azs
 * 原始类名 : ThemeNotification
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.UiThread;
import android.support.annotation.WorkerThread;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: ThemeNotification.java */
/* loaded from: classes3.dex */
public class ThemeNotification {
    private static final String TAG = "ThemeNotification";
    private static final ArrayList<WeakReference<azq>> cug = new ArrayList<>();

    public static void clearAll() {
        synchronized (azs.class) {
            cug.clear();
        }
    }

    public static void a(azq azqVar) {
        synchronized (azs.class) {
            if (azqVar != null) {
                try {
                    WeakReference<azq> weakReference = new WeakReference<>(azqVar);
                    if (!cug.contains(weakReference)) {
                        cug.add(weakReference);
                        bfn.i(TAG, "[addThemeChangeListener]");
                    }
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
    }

    public static void b(azq azqVar) {
        synchronized (azs.class) {
            if (azqVar != null) {
                try {
                    Iterator<WeakReference<azq>> it = cug.iterator();
                    while (it.hasNext()) {
                        WeakReference<azq> next = it.next();
                        if (next != null && azqVar.equals(next.get())) {
                            it.remove();
                            bfn.i(TAG, "removeThemeChangeListener [remove]");
                        }
                    }
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
    }

    public static void amD() {
        synchronized (azs.class) {
            Iterator<WeakReference<azq>> it = cug.iterator();
            while (it.hasNext()) {
                WeakReference<azq> next = it.next();
                if (next != null && next.get() == null) {
                    it.remove();
                    bfn.i(TAG, "resetThemeChangeListener [remove]");
                }
            }
        }
    }

    @WorkerThread
    public static void amE() {
        ArrayList arrayList;
        long currentTimeMillis = System.currentTimeMillis();
        synchronized (azs.class) {
            amD();
            arrayList = new ArrayList(cug);
        }
        for (int i = 0; i < arrayList.size(); i++) {
            azq azqVar = (azq) ((WeakReference) arrayList.get(i)).get();
            if (azqVar != null) {
                azqVar.gM();
            }
        }
        bfn.i(TAG, "notifyThemeChange time is == " + (System.currentTimeMillis() - currentTimeMillis));
    }

    @UiThread
    public static void amF() {
        ArrayList arrayList;
        synchronized (azs.class) {
            amD();
            arrayList = new ArrayList(cug);
        }
        for (int i = 0; i < arrayList.size(); i++) {
            azq azqVar = (azq) ((WeakReference) arrayList.get(i)).get();
            if (azqVar != null) {
                azqVar.gN();
            } else {
                bfn.i(TAG, "[notifyThemeChange] currentListener == null");
            }
        }
    }
}
