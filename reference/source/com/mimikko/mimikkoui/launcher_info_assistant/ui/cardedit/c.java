package com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit;

import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import def.bgl;
import java.util.Collections;

/* compiled from: ItemDragCallBack.java */
/* loaded from: classes2.dex */
public class c extends ItemTouchHelper.Callback {
    private static final String TAG = "ItemDragCallBack";
    private static final int cwj = 1;
    private ServiceCardEditAdapter cwi;

    @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
    public void onSwiped(RecyclerView.ViewHolder viewHolder, int i) {
    }

    public c(ServiceCardEditAdapter serviceCardEditAdapter) {
        this.cwi = serviceCardEditAdapter;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
    public int getMovementFlags(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder) {
        a aVar = (a) this.cwi.getItem(viewHolder.getAdapterPosition() - 1);
        return makeMovementFlags((aVar == null || !aVar.anp()) ? 0 : 3, 0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
    public boolean onMove(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, RecyclerView.ViewHolder viewHolder2) {
        int adapterPosition = viewHolder.getAdapterPosition() - 1;
        int adapterPosition2 = viewHolder2.getAdapterPosition() - 1;
        bgl.d(TAG, "fromPos = " + adapterPosition + " toPos = " + adapterPosition2);
        a aVar = (a) this.cwi.getItem(adapterPosition2);
        if (aVar == null || !aVar.anp()) {
            return false;
        }
        Collections.swap(this.cwi.getData(), adapterPosition, adapterPosition2);
        recyclerView.getAdapter().notifyItemMoved(viewHolder.getAdapterPosition(), viewHolder2.getAdapterPosition());
        this.cwi.onMoved(adapterPosition, adapterPosition2);
        return true;
    }
}
