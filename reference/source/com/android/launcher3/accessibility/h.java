package com.android.launcher3.accessibility;

import android.content.Context;
import android.graphics.Rect;
import android.support.v4.view.accessibility.AccessibilityNodeInfoCompat;
import android.text.TextUtils;
import android.view.View;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.accessibility.LauncherAccessibilityDelegate;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.q;
import java.util.Iterator;

/* compiled from: WorkspaceAccessibilityHelper.java */
/* loaded from: classes.dex */
public class h extends b {
    private final int[] NG;
    private final Rect mTempRect;

    public h(CellLayout cellLayout) {
        super(cellLayout);
        this.mTempRect = new Rect();
        this.NG = new int[2];
    }

    @Override // com.android.launcher3.accessibility.b
    protected int aC(int i) {
        int countX = this.Nd.getCountX();
        int countY = this.Nd.getCountY();
        int i2 = i % countX;
        int i3 = i / countX;
        LauncherAccessibilityDelegate.a nL = this.Ne.nL();
        if (nL.Nt == LauncherAccessibilityDelegate.DragType.WIDGET && !this.Nd.hv()) {
            return -1;
        }
        if (nL.Nt == LauncherAccessibilityDelegate.DragType.WIDGET) {
            int i4 = nL.Nu.spanX;
            int i5 = nL.Nu.spanY;
            for (int i6 = 0; i6 < i4; i6++) {
                for (int i7 = 0; i7 < i5; i7++) {
                    int i8 = i2 - i6;
                    int i9 = i3 - i7;
                    if (i8 >= 0 && i9 >= 0) {
                        boolean z = true;
                        for (int i10 = i8; i10 < i8 + i4 && z; i10++) {
                            for (int i11 = i9; i11 < i9 + i5; i11++) {
                                if (i10 >= countX || i11 >= countY || this.Nd.l(i10, i11)) {
                                    z = false;
                                    break;
                                }
                            }
                        }
                        if (z) {
                            return i8 + (countX * i9);
                        }
                    }
                }
            }
            return -1;
        }
        View i12 = this.Nd.i(i2, i3);
        if (i12 == null || i12 == nL.Nv) {
            return i;
        }
        if (nL.Nt != LauncherAccessibilityDelegate.DragType.FOLDER) {
            aa aaVar = (aa) i12.getTag();
            if ((aaVar instanceof com.android.launcher3.e) || (aaVar instanceof q) || (aaVar instanceof bb)) {
                return i;
            }
        }
        return -1;
    }

    @Override // com.android.launcher3.accessibility.b
    protected String aE(int i) {
        int countX = i % this.Nd.getCountX();
        int countX2 = i / this.Nd.getCountX();
        LauncherAccessibilityDelegate.a nL = this.Ne.nL();
        View i2 = this.Nd.i(countX, countX2);
        if (i2 == null || i2 == nL.Nv) {
            return this.mContext.getString(ba.q.item_moved);
        }
        aa aaVar = (aa) i2.getTag();
        if ((aaVar instanceof com.android.launcher3.e) || (aaVar instanceof bb)) {
            return this.mContext.getString(ba.q.folder_created);
        }
        return aaVar instanceof q ? this.mContext.getString(ba.q.added_to_folder) : "";
    }

    @Override // com.android.launcher3.accessibility.b, android.support.v4.widget.ExploreByTouchHelper
    protected void onPopulateNodeForVirtualView(int i, AccessibilityNodeInfoCompat accessibilityNodeInfoCompat) {
        super.onPopulateNodeForVirtualView(i, accessibilityNodeInfoCompat);
        DragLayer jq = Launcher.S(this.Nd.getContext()).jq();
        int[] iArr = this.NG;
        this.NG[1] = 0;
        iArr[0] = 0;
        float b = jq.b(this.Nd, this.NG);
        accessibilityNodeInfoCompat.getBoundsInParent(this.mTempRect);
        this.mTempRect.left = this.NG[0] + ((int) (this.mTempRect.left * b));
        this.mTempRect.right = this.NG[0] + ((int) (this.mTempRect.right * b));
        this.mTempRect.top = this.NG[1] + ((int) (this.mTempRect.top * b));
        this.mTempRect.bottom = this.NG[1] + ((int) (this.mTempRect.bottom * b));
        accessibilityNodeInfoCompat.setBoundsInScreen(this.mTempRect);
    }

    @Override // com.android.launcher3.accessibility.b
    protected String aD(int i) {
        int countX = i % this.Nd.getCountX();
        int countX2 = i / this.Nd.getCountX();
        LauncherAccessibilityDelegate.a nL = this.Ne.nL();
        View i2 = this.Nd.i(countX, countX2);
        if (i2 == null || i2 == nL.Nv) {
            return this.Nd.j(countX, countX2);
        }
        return a(i2, this.mContext);
    }

    public static String a(View view, Context context) {
        aa aaVar = (aa) view.getTag();
        if (aaVar instanceof bb) {
            return context.getString(ba.q.create_folder_with, aaVar.title);
        }
        if (!(aaVar instanceof q)) {
            return "";
        }
        if (TextUtils.isEmpty(aaVar.title)) {
            bb bbVar = null;
            Iterator<bb> it = ((q) aaVar).wW.iterator();
            while (it.hasNext()) {
                bb next = it.next();
                if (bbVar == null || bbVar.zh > next.zh) {
                    bbVar = next;
                }
            }
            if (bbVar != null) {
                return context.getString(ba.q.add_to_folder_with_app, bbVar.title);
            }
        }
        return context.getString(ba.q.add_to_folder, aaVar.title);
    }
}
