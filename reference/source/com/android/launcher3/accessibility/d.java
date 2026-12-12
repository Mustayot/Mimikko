package com.android.launcher3.accessibility;

import com.android.launcher3.CellLayout;
import com.android.launcher3.ba;
import com.android.launcher3.folder.FolderPagedView;

/* compiled from: FolderAccessibilityHelper.java */
/* loaded from: classes.dex */
public class d extends b {
    private final FolderPagedView Ng;
    private final int mStartPosition;

    public d(CellLayout cellLayout) {
        super(cellLayout);
        this.Ng = (FolderPagedView) cellLayout.getParent();
        this.mStartPosition = this.Ng.indexOfChild(cellLayout) * cellLayout.getCountX() * cellLayout.getCountY();
    }

    @Override // com.android.launcher3.accessibility.b
    protected int aC(int i) {
        return Math.min(i, (this.Ng.getAllocatedContentSize() - this.mStartPosition) - 1);
    }

    @Override // com.android.launcher3.accessibility.b
    protected String aD(int i) {
        return this.mContext.getString(ba.q.move_to_position, Integer.valueOf(i + this.mStartPosition + 1));
    }

    @Override // com.android.launcher3.accessibility.b
    protected String aE(int i) {
        return this.mContext.getString(ba.q.item_moved);
    }
}
