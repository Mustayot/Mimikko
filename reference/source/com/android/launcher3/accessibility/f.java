package com.android.launcher3.accessibility;

import android.annotation.TargetApi;
import android.content.Context;
import android.os.Bundle;
import android.util.SparseArray;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import com.android.launcher3.Workspace;
import com.android.launcher3.ba;
import com.android.launcher3.bf;

/* compiled from: OverviewScreenAccessibilityDelegate.java */
@TargetApi(21)
/* loaded from: classes.dex */
public class f extends View.AccessibilityDelegate {
    private static final int NB = ba.j.action_move_screen_backwards;
    private static final int NC = ba.j.action_move_screen_forwards;
    private final SparseArray<AccessibilityNodeInfo.AccessibilityAction> Nm = new SparseArray<>();
    private final Workspace zQ;

    public f(Workspace workspace) {
        this.zQ = workspace;
        Context context = this.zQ.getContext();
        boolean b = bf.b(context.getResources());
        this.Nm.put(NB, new AccessibilityNodeInfo.AccessibilityAction(NB, context.getText(b ? ba.q.action_move_screen_right : ba.q.action_move_screen_left)));
        this.Nm.put(NC, new AccessibilityNodeInfo.AccessibilityAction(NC, context.getText(b ? ba.q.action_move_screen_left : ba.q.action_move_screen_right)));
    }

    @Override // android.view.View.AccessibilityDelegate
    public boolean performAccessibilityAction(View view, int i, Bundle bundle) {
        if (view != null) {
            if (i == 64) {
                this.zQ.setCurrentPage(this.zQ.indexOfChild(view));
            } else {
                if (i == NC) {
                    c(this.zQ.indexOfChild(view) + 1, view);
                    return true;
                }
                if (i == NB) {
                    c(this.zQ.indexOfChild(view) - 1, view);
                    return true;
                }
            }
        }
        return super.performAccessibilityAction(view, i, bundle);
    }

    private void c(int i, View view) {
        this.zQ.lU();
        this.zQ.removeView(view);
        this.zQ.addView(view, i);
        this.zQ.lW();
        this.zQ.announceForAccessibility(this.zQ.getContext().getText(ba.q.screen_moved));
        this.zQ.nt();
        view.performAccessibilityAction(64, null);
    }

    @Override // android.view.View.AccessibilityDelegate
    public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        int indexOfChild = this.zQ.indexOfChild(view);
        if (indexOfChild < this.zQ.getChildCount() - 1) {
            accessibilityNodeInfo.addAction(this.Nm.get(NC));
        }
        if (indexOfChild > this.zQ.nj() + 0) {
            accessibilityNodeInfo.addAction(this.Nm.get(NB));
        }
    }
}
