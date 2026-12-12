/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gx
 * 原始类名 : CustomActionsPopup
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Build;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.PopupMenu;
import com.android.launcher3.Launcher;
import com.android.launcher3.accessibility.LauncherAccessibilityDelegate;
import com.android.launcher3.popup.PopupContainerWithArrow;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: CustomActionsPopup.java */
/* loaded from: classes3.dex */
public class CustomActionsPopup implements PopupMenu.OnMenuItemClickListener {
    private final LauncherAccessibilityDelegate Ne;
    private final View abL;
    private final Launcher pD;

    public gx(Launcher launcher, View view) {
        this.pD = launcher;
        this.abL = view;
        PopupContainerWithArrow h = PopupContainerWithArrow.h(launcher);
        if (h != null) {
            this.Ne = h.getAccessibilityDelegate();
        } else {
            this.Ne = launcher.gU();
        }
    }

    private List<AccessibilityNodeInfo.AccessibilityAction> getActionList() {
        List<AccessibilityNodeInfo.AccessibilityAction> list;
        if (this.abL == null || !(this.abL.getTag() instanceof com.android.launcher3.aa) || this.Ne == null) {
            return Collections.EMPTY_LIST;
        }
        AccessibilityNodeInfo obtain = AccessibilityNodeInfo.obtain();
        this.Ne.a(this.abL, obtain, true);
        if (Build.VERSION.SDK_INT >= 21) {
            list = new ArrayList<>(obtain.getActionList());
        } else {
            list = Collections.EMPTY_LIST;
        }
        obtain.recycle();
        return list;
    }

    public boolean qT() {
        return !getActionList().isEmpty();
    }

    public boolean qU() {
        List<AccessibilityNodeInfo.AccessibilityAction> actionList = getActionList();
        if (actionList.isEmpty()) {
            return false;
        }
        PopupMenu popupMenu = new PopupMenu(this.pD, this.abL);
        popupMenu.setOnMenuItemClickListener(this);
        Menu menu = popupMenu.getMenu();
        for (AccessibilityNodeInfo.AccessibilityAction accessibilityAction : actionList) {
            menu.add(0, accessibilityAction.getId(), 0, accessibilityAction.getLabel());
        }
        popupMenu.show();
        return true;
    }

    @Override // android.widget.PopupMenu.OnMenuItemClickListener
    public boolean onMenuItemClick(MenuItem menuItem) {
        return this.Ne != null && this.Ne.a(this.abL, (com.android.launcher3.aa) this.abL.getTag(), menuItem.getItemId());
    }
}
