package com.android.launcher3.accessibility;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.support.v4.view.accessibility.AccessibilityNodeInfoCompat;
import android.support.v4.widget.ExploreByTouchHelper;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.accessibility.LauncherAccessibilityDelegate;
import com.android.launcher3.ba;
import java.util.List;

/* compiled from: DragAndDropAccessibilityDelegate.java */
/* loaded from: classes.dex */
public abstract class b extends ExploreByTouchHelper implements View.OnClickListener {
    protected static final int INVALID_POSITION = -1;
    private static final int[] Nc = new int[2];
    protected final CellLayout Nd;
    protected final LauncherAccessibilityDelegate Ne;
    protected final Context mContext;
    private final Rect mTempRect;

    protected abstract int aC(int i);

    protected abstract String aD(int i);

    protected abstract String aE(int i);

    public b(CellLayout cellLayout) {
        super(cellLayout);
        this.mTempRect = new Rect();
        this.Nd = cellLayout;
        this.mContext = this.Nd.getContext();
        this.Ne = Launcher.S(this.mContext).gU();
    }

    @Override // android.support.v4.widget.ExploreByTouchHelper
    protected int getVirtualViewAt(float f, float f2) {
        if (f < 0.0f || f2 < 0.0f || f > this.Nd.getMeasuredWidth() || f2 > this.Nd.getMeasuredHeight()) {
            return Integer.MIN_VALUE;
        }
        this.Nd.a((int) f, (int) f2, Nc);
        return aC(Nc[0] + (Nc[1] * this.Nd.getCountX()));
    }

    @Override // android.support.v4.widget.ExploreByTouchHelper
    protected void getVisibleVirtualViews(List<Integer> list) {
        int countX = this.Nd.getCountX() * this.Nd.getCountY();
        for (int i = 0; i < countX; i++) {
            if (aC(i) == i) {
                list.add(Integer.valueOf(i));
            }
        }
    }

    @Override // android.support.v4.widget.ExploreByTouchHelper
    protected boolean onPerformActionForVirtualView(int i, int i2, Bundle bundle) {
        if (i2 != 16 || i == Integer.MIN_VALUE) {
            return false;
        }
        this.Ne.a(this.Nd, aF(i), aE(i));
        return true;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        onPerformActionForVirtualView(getFocusedVirtualView(), 16, null);
    }

    @Override // android.support.v4.widget.ExploreByTouchHelper
    protected void onPopulateEventForVirtualView(int i, AccessibilityEvent accessibilityEvent) {
        if (i == Integer.MIN_VALUE) {
            throw new IllegalArgumentException("Invalid virtual view id");
        }
        accessibilityEvent.setContentDescription(this.mContext.getString(ba.q.action_move_here));
    }

    @Override // android.support.v4.widget.ExploreByTouchHelper
    protected void onPopulateNodeForVirtualView(int i, AccessibilityNodeInfoCompat accessibilityNodeInfoCompat) {
        if (i == Integer.MIN_VALUE) {
            throw new IllegalArgumentException("Invalid virtual view id");
        }
        accessibilityNodeInfoCompat.setContentDescription(aD(i));
        accessibilityNodeInfoCompat.setBoundsInParent(aF(i));
        accessibilityNodeInfoCompat.addAction(16);
        accessibilityNodeInfoCompat.setClickable(true);
        accessibilityNodeInfoCompat.setFocusable(true);
    }

    private Rect aF(int i) {
        int countX = i % this.Nd.getCountX();
        int countX2 = i / this.Nd.getCountX();
        LauncherAccessibilityDelegate.a nL = this.Ne.nL();
        this.Nd.b(countX, countX2, nL.Nu.spanX, nL.Nu.spanY, this.mTempRect);
        return this.mTempRect;
    }
}
