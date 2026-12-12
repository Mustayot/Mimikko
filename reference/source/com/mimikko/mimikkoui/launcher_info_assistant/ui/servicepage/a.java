package com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage;

import android.content.Context;
import android.graphics.Rect;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider;
import def.atr;
import def.bak;
import def.bgl;
import def.bgt;
import def.bgz;
import def.bhm;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ServiceCardAdapter.java */
/* loaded from: classes2.dex */
public class a extends RecyclerView.Adapter<C0066a> {
    private static final String TAG = "ServiceCardAdapter";
    public static final boolean cwy = true;
    public static final int cwz = -2;
    private List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> chM = new ArrayList();
    private b cwA;
    private int cwB;
    private int cwC;
    private Context mContext;
    private int mSpanCount;

    public a(@NonNull Context context) {
        this.mContext = context;
        this.cwA = b.eL(context);
        this.mSpanCount = this.cwA.getSpanCount();
        this.cwB = bgt.dip2px(context, 8.0f);
        this.cwC = bgt.dip2px(context, 6.0f);
    }

    public void anz() {
        List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> anE = this.cwA.anE();
        ArrayList arrayList = new ArrayList(anE.size());
        int size = anE.size();
        com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar = null;
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar2 = anE.get(i2);
            if (bVar != null && bVar.equals(bVar2)) {
                bgl.d(TAG, "updateModels: skip filled Model=" + bVar);
                bVar = null;
            } else {
                int b = b(bVar2) + i;
                if (b <= this.mSpanCount) {
                    arrayList.add(bVar2);
                    if (b >= this.mSpanCount) {
                        b = 0;
                    }
                    i = b;
                } else {
                    int i3 = i2 + 1;
                    while (true) {
                        if (i3 >= size) {
                            break;
                        }
                        com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar3 = anE.get(i3);
                        if (b(bVar3) + i <= this.mSpanCount) {
                            arrayList.add(bVar3);
                            bVar = bVar3;
                            break;
                        }
                        i3++;
                    }
                    arrayList.add(bVar2);
                    i = 0;
                }
            }
        }
        if (!bgz.d(this.chM, arrayList)) {
            bgl.d(TAG, "updateModels mCardModels");
            this.chM.clear();
            this.chM.addAll(arrayList);
            notifyDataSetChanged();
            return;
        }
        bgl.d(TAG, "updateModels same list, not need update");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bA(View view) {
        anA();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public C0066a onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == -2) {
            View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(bak.l.item_service_card_custom, viewGroup, false);
            inflate.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.-$$Lambda$a$o1hJcHhDE8C9gP3CReueg_5wTUM
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    a.this.bA(view);
                }
            });
            return new C0066a(inflate);
        }
        return new C0066a(lY(i).c(viewGroup.getContext(), viewGroup));
    }

    private void anA() {
        bgl.d(TAG, "goCustomPage: ");
        atr.XL().eA("/serviceCard/edit").cn(this.mContext);
    }

    private IServiceCardProvider lY(int i) {
        return this.cwA.lY(i);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(C0066a c0066a, int i) {
        if (i < this.chM.size()) {
            com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar = this.chM.get(i);
            lY(bVar.type).a(c0066a.cwG, bVar);
        }
    }

    @Nullable
    public com.mimikko.mimikkoui.launcher_info_assistent.providers.b lZ(int i) {
        if (i >= this.chM.size()) {
            return null;
        }
        return this.chM.get(i);
    }

    public int ma(int i) {
        if (this.chM == null || this.chM.size() == 0) {
            return -1;
        }
        for (int i2 = 0; i2 < this.chM.size(); i2++) {
            com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar = this.chM.get(i2);
            if (bVar.type == 2 && bVar.subType == i) {
                return i2;
            }
        }
        return -1;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (i >= this.chM.size()) {
            return -2;
        }
        return this.chM.get(i).type;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.chM.size() + 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int b(@NonNull com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar) {
        int spanCount = lY(bVar.type).getSpanCount();
        return spanCount <= 0 ? this.mSpanCount : this.mSpanCount / spanCount;
    }

    public RecyclerView.LayoutManager getLayoutManager() {
        GridLayoutManager gridLayoutManager = new GridLayoutManager(this.mContext, this.mSpanCount);
        gridLayoutManager.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.a.1
            @Override // android.support.v7.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i) {
                com.mimikko.mimikkoui.launcher_info_assistent.providers.b lZ = a.this.lZ(i);
                return lZ == null ? a.this.mSpanCount : a.this.b(lZ);
            }
        });
        return gridLayoutManager;
    }

    public RecyclerView.ItemDecoration anB() {
        final int i = this.mSpanCount;
        final int gs = bhm.gs(this.mContext);
        return new RecyclerView.ItemDecoration() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.a.2
            @Override // android.support.v7.widget.RecyclerView.ItemDecoration
            public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
                super.getItemOffsets(rect, view, recyclerView, state);
                int childLayoutPosition = recyclerView.getChildLayoutPosition(view);
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                if (layoutParams instanceof GridLayoutManager.LayoutParams) {
                    GridLayoutManager.LayoutParams layoutParams2 = (GridLayoutManager.LayoutParams) layoutParams;
                    rect.top = childLayoutPosition != 0 ? a.this.cwB : 0;
                    if (layoutParams2.getSpanSize() < i && i > 1) {
                        int spanIndex = layoutParams2.getSpanIndex() % i;
                        int i2 = (a.this.cwC * (i - 1)) / i;
                        if (spanIndex == 0) {
                            rect.right = i2;
                        } else if (spanIndex == i - 1) {
                            rect.left = i2;
                        } else {
                            rect.left = i2;
                            rect.right = i2;
                        }
                    }
                    if (childLayoutPosition == a.this.getItemCount() - 1) {
                        bgl.d(a.TAG, "getItemDecoration index=" + childLayoutPosition + ", bottom=" + gs);
                        rect.bottom = gs;
                    }
                }
            }
        };
    }

    /* compiled from: ServiceCardAdapter.java */
    /* renamed from: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.a$a, reason: collision with other inner class name */
    public static class C0066a extends RecyclerView.ViewHolder {
        com.mimikko.mimikkoui.launcher_info_assistent.providers.c cwG;

        public C0066a(com.mimikko.mimikkoui.launcher_info_assistent.providers.c cVar) {
            super(cVar.cyh);
            this.cwG = cVar;
        }

        public C0066a(View view) {
            super(view);
        }
    }
}
