package com.android.launcher3.accessibility;

import android.annotation.TargetApi;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.notification.NotificationMainView;
import com.android.launcher3.shortcuts.DeepShortcutView;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ShortcutMenuAccessibilityDelegate.java */
@TargetApi(21)
/* loaded from: classes.dex */
public class g extends LauncherAccessibilityDelegate {
    private static final int ND = ba.j.action_dismiss_notification;

    public g(Launcher launcher) {
        super(launcher);
        this.Nm.put(ND, new AccessibilityNodeInfo.AccessibilityAction(ND, launcher.getText(ba.q.action_dismiss_notification)));
    }

    @Override // com.android.launcher3.accessibility.LauncherAccessibilityDelegate
    public void a(View view, AccessibilityNodeInfo accessibilityNodeInfo, boolean z) {
        if (view.getParent() instanceof DeepShortcutView) {
            accessibilityNodeInfo.addAction(this.Nm.get(Ni));
        } else if ((view instanceof NotificationMainView) && ((NotificationMainView) view).rV()) {
            accessibilityNodeInfo.addAction(this.Nm.get(ND));
        }
    }

    @Override // com.android.launcher3.accessibility.LauncherAccessibilityDelegate
    public boolean a(View view, aa aaVar, int i) {
        if (i == Ni) {
            if (!(view.getParent() instanceof DeepShortcutView)) {
                return false;
            }
            final bb finalInfo = ((DeepShortcutView) view.getParent()).getFinalInfo();
            final int[] iArr = new int[2];
            final long a = a(aaVar, iArr);
            Runnable runnable = new Runnable() { // from class: com.android.launcher3.accessibility.g.1
                @Override // java.lang.Runnable
                public void run() {
                    g.this.pD.jz().d(finalInfo, -100L, a, iArr[0], iArr[1]);
                    ArrayList arrayList = new ArrayList();
                    arrayList.add(finalInfo);
                    g.this.pD.a((List<aa>) arrayList, true);
                    AbstractFloatingView.a(g.this.pD);
                    g.this.aH(ba.q.item_added_to_workspace);
                }
            };
            if (!this.pD.a(true, runnable)) {
                runnable.run();
            }
            return true;
        }
        if (i != ND || !(view instanceof NotificationMainView)) {
            return false;
        }
        ((NotificationMainView) view).rW();
        aH(ba.q.notification_dismissed);
        return true;
    }
}
