/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azf
 * 原始类名 : FullScreenWidgetManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import com.android.launcher3.CellLayout;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: FullScreenWidgetManager.java */
/* loaded from: classes3.dex */
public class FullScreenWidgetManager {
    private static final String TAG = "FullScreenWidgetManager";
    private ArrayList<azc> cts = new ArrayList<>();

    public void a(@NonNull MimikkoLauncher mimikkoLauncher, @NonNull CellLayout cellLayout, long j) {
        azc a = a(cellLayout, mimikkoLauncher, mimikkoLauncher.getPackageName(), azd.ctl, (int) j, 0);
        ayt.alD().a(a, 0);
        this.cts.add(a);
        if (mimikkoLauncher.ais().aiM()) {
            a.onResume();
        }
    }

    public void b(@NonNull MimikkoLauncher mimikkoLauncher, @NonNull CellLayout cellLayout, long j) {
        azc a = a(cellLayout, mimikkoLauncher, mimikkoLauncher.getPackageName(), "com.mimikko.mimikkoui.servicepage_service.ServicePageService", (int) j, 0);
        ayt.alD().a(a, 0);
        this.cts.add(a);
        if (mimikkoLauncher.ais().aiM()) {
            a.onResume();
        }
    }

    public void ch(long j) {
        if (this.cts == null) {
            return;
        }
        azc azcVar = null;
        Iterator<azc> it = this.cts.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            azc next = it.next();
            if (j == next.amh()) {
                azcVar = next;
                break;
            }
        }
        if (azcVar != null) {
            azcVar.onPause();
            azcVar.onDestroy();
        }
        this.cts.remove(azcVar);
        ayt.alD().b(azcVar, 0);
    }

    private azc a(CellLayout cellLayout, com.mimikko.mimikkoui.launcher3.customization.a aVar, String str, String str2, long j, int i) {
        return new FullScreenWidgetBindView(cellLayout, aVar, str, str2, j, i);
    }

    public void aiS() {
        if (this.cts == null) {
            return;
        }
        Iterator<azc> it = this.cts.iterator();
        while (it.hasNext()) {
            it.next().onResume();
        }
    }

    public void aiT() {
        Iterator<azc> it = this.cts.iterator();
        while (it.hasNext()) {
            it.next().onPause();
        }
    }

    public void b(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        Iterator<azc> it = this.cts.iterator();
        while (it.hasNext()) {
            azc next = it.next();
            ayt.alD().b(next, next.getScreenIndex());
            next.onDestroy();
            ((com.mimikko.mimikkoui.launcher3.customization.workspace.a) aVar.jt()).a(next);
            next.clear();
        }
        this.cts.clear();
    }

    public void aiW() {
        Iterator<azc> it = this.cts.iterator();
        while (it.hasNext()) {
            it.next().onAttachedToWindow();
        }
    }

    public void aiX() {
        Iterator<azc> it = this.cts.iterator();
        while (it.hasNext()) {
            it.next().onDetachedFromWindow();
        }
    }
}
