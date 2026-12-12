package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.util.DiffUtil;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.android.launcher3.ba;
import def.bgl;
import def.bgt;
import def.bhs;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

/* compiled from: ShortcutMenuAdapter.java */
/* loaded from: classes2.dex */
public class a extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    private static final String TAG = "ShortcutMenuAdapter";
    private static final int cpe = 16;
    private static final int cpf = 11;
    private c cph;
    private d cpi;
    private b cpj;
    private boolean cpk;
    private boolean cpm;
    private Context mContext;
    private List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> cpg = new ArrayList();
    private int cpl = 0;

    /* compiled from: ShortcutMenuAdapter.java */
    interface b {
        void onItemClickDelete(a aVar, View view, int i);
    }

    /* compiled from: ShortcutMenuAdapter.java */
    interface c {
        void onItemClick(a aVar, View view, int i);
    }

    /* compiled from: ShortcutMenuAdapter.java */
    interface d {
        void onItemLongClick(a aVar, View view, int i);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        RecyclerView.ViewHolder gVar;
        this.mContext = viewGroup.getContext();
        if (i == 1) {
            gVar = new e(LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.item_shortcut_menu_1x1, viewGroup, false));
        } else if (i == 2) {
            gVar = new f(LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.item_shortcut_menu_1x2, viewGroup, false));
        } else {
            gVar = i == 3 ? new g(LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.item_shorcut_menu_add_new, viewGroup, false)) : null;
        }
        a(gVar);
        return gVar;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i) {
        int color;
        bgl.d(TAG, "onBindViewHolder: position=" + i);
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar = this.cpg.get(i);
        if (viewHolder instanceof e) {
            e eVar = (e) viewHolder;
            eVar.cpq.setImageResource(cVar.getIconResId());
            bhs.x(eVar.cpq, cVar.qF());
            eVar.cpr.setVisibility((aks() && cVar.alg()) ? 0 : 8);
            if (cVar.alg()) {
                TextView textView = eVar.cps;
                if (cVar.alf()) {
                    color = this.mContext.getResources().getColor(ba.f.textColorBlackTint);
                } else {
                    color = this.mContext.getResources().getColor(ba.f.textColorWhite);
                }
                textView.setTextColor(color);
                eVar.cps.setText(cVar.getLabel());
                eVar.cps.setVisibility(this.cpm ? 0 : 8);
                eVar.cpq.setPadding(0, this.cpm ? 0 : bgt.dip2px(this.mContext, 11.0f), 0, 0);
                return;
            }
            return;
        }
        if (viewHolder instanceof f) {
            f fVar = (f) viewHolder;
            fVar.cpq.setImageResource(cVar.getIconResId());
            bhs.x(fVar.cpq, cVar.qF());
            ImageView imageView = fVar.cpr;
            if (aks() && cVar.alg()) {
                r1 = 0;
            }
            imageView.setVisibility(r1);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c lB = lB(i);
        if (lB != null) {
            return lB.getItemType();
        }
        return super.getItemViewType(i);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.cpg.size();
    }

    public boolean aks() {
        return this.cpk;
    }

    public void setEditting(boolean z) {
        if (this.cpk == z) {
            return;
        }
        this.cpk = z;
        notifyDataSetChanged();
        akK();
    }

    @Nullable
    public com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c lB(int i) {
        if (i < 0 || i >= this.cpg.size()) {
            return null;
        }
        return this.cpg.get(i);
    }

    public void aB(List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> list) {
        this.cpl = 0;
        Iterator<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> it = list.iterator();
        while (it.hasNext()) {
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c next = it.next();
            this.cpl += next.getSpan();
            if (this.cpl > 16) {
                it.remove();
                this.cpl -= next.getSpan();
            }
        }
        DiffUtil.calculateDiff(new C0062a(this.cpg, list), true).dispatchUpdatesTo(this);
        this.cpg.clear();
        this.cpg.addAll(list);
    }

    public void remove(int i) {
        this.cpg.remove(i);
        notifyItemRemoved(i);
        akJ();
        akK();
    }

    public void a(int i, @NonNull com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar) {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar2;
        if (i < 0 || i >= this.cpg.size() || (cVar2 = this.cpg.get(i)) == null || TextUtils.equals(cVar2.getId(), cVar.getId())) {
            return;
        }
        this.cpg.remove(i);
        this.cpg.add(i, cVar);
        akK();
        notifyItemChanged(i);
        akJ();
    }

    public List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> getData() {
        return this.cpg;
    }

    public void a(c cVar) {
        this.cph = cVar;
    }

    public void a(d dVar) {
        this.cpi = dVar;
    }

    public void a(b bVar) {
        this.cpj = bVar;
    }

    void akJ() {
        ArrayList arrayList = new ArrayList();
        for (com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar : this.cpg) {
            if (cVar.alg()) {
                arrayList.add(cVar.getId());
            }
        }
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.e.alm().f(this.mContext, arrayList);
    }

    private void akK() {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c akL = akL();
        if (aks() && com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.e.aD(this.cpg) < 16) {
            if (akL == null) {
                this.cpg.add(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.e.alm().ep(this.mContext));
                notifyItemInserted(this.cpg.size());
                return;
            }
            return;
        }
        if (akL == null || !this.cpg.contains(akL)) {
            return;
        }
        int indexOf = this.cpg.indexOf(akL);
        this.cpg.remove(akL);
        notifyItemRemoved(indexOf);
    }

    private com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c akL() {
        for (com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar : this.cpg) {
            if (cVar.alj()) {
                return cVar;
            }
        }
        return null;
    }

    private void a(final RecyclerView.ViewHolder viewHolder) {
        if (viewHolder == null) {
            return;
        }
        viewHolder.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                boolean d2;
                d2 = a.this.d(viewHolder, view);
                return d2;
            }
        });
        viewHolder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$a$-QThimBApazXB1UhPXzndV5douc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.c(viewHolder, view);
            }
        });
        if (viewHolder instanceof e) {
            ((e) viewHolder).cpr.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$a$fmDTG5e9KCzVYlMRTirFMBW8qRU
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    a.this.b(viewHolder, view);
                }
            });
        } else if (viewHolder instanceof f) {
            ((f) viewHolder).cpr.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$a$0ibzH6jRpQksydCbH_dbEzIrmAo
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    a.this.a(viewHolder, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean d(RecyclerView.ViewHolder viewHolder, View view) {
        if (this.cpi == null) {
            return false;
        }
        this.cpi.onItemLongClick(this, view, viewHolder.getAdapterPosition());
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(RecyclerView.ViewHolder viewHolder, View view) {
        if (this.cph != null) {
            this.cph.onItemClick(this, view, viewHolder.getAdapterPosition());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(RecyclerView.ViewHolder viewHolder, View view) {
        if (this.cpj != null) {
            this.cpj.onItemClickDelete(this, view, viewHolder.getAdapterPosition());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(RecyclerView.ViewHolder viewHolder, View view) {
        if (this.cpj != null) {
            this.cpj.onItemClickDelete(this, view, viewHolder.getAdapterPosition());
        }
    }

    public boolean afS() {
        return this.cpm;
    }

    public void setIsShowAppLabel(boolean z) {
        this.cpm = z;
    }

    /* compiled from: ShortcutMenuAdapter.java */
    class e extends RecyclerView.ViewHolder {
        ImageView cpq;
        ImageView cpr;
        TextView cps;

        public e(View view) {
            super(view);
            this.cpq = (ImageView) view.findViewById(ba.j.iv_item_shortcut);
            this.cpr = (ImageView) view.findViewById(ba.j.iv_shortcut_del);
            this.cps = (TextView) view.findViewById(ba.j.tv_shortcut_label);
        }
    }

    /* compiled from: ShortcutMenuAdapter.java */
    class f extends RecyclerView.ViewHolder {
        ImageView cpq;
        ImageView cpr;

        public f(View view) {
            super(view);
            this.cpq = (ImageView) view.findViewById(ba.j.iv_item_shortcut);
            this.cpr = (ImageView) view.findViewById(ba.j.iv_shortcut_del);
        }
    }

    /* compiled from: ShortcutMenuAdapter.java */
    class g extends RecyclerView.ViewHolder {
        ImageView cpq;

        public g(View view) {
            super(view);
            this.cpq = (ImageView) view.findViewById(ba.j.iv_item_shortcut);
        }
    }

    /* compiled from: ShortcutMenuAdapter.java */
    /* renamed from: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a$a, reason: collision with other inner class name */
    public class C0062a extends DiffUtil.Callback {
        List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> cpn;
        List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> cpo;

        public C0062a(List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> list, List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> list2) {
            this.cpn = list;
            this.cpo = list2;
        }

        @Override // android.support.v7.util.DiffUtil.Callback
        public int getOldListSize() {
            return this.cpn.size();
        }

        @Override // android.support.v7.util.DiffUtil.Callback
        public int getNewListSize() {
            return this.cpo.size();
        }

        @Override // android.support.v7.util.DiffUtil.Callback
        public boolean areItemsTheSame(int i, int i2) {
            return Objects.equals(this.cpn.get(i).getId(), this.cpo.get(i2).getId());
        }

        @Override // android.support.v7.util.DiffUtil.Callback
        public boolean areContentsTheSame(int i, int i2) {
            return Objects.equals(this.cpn.get(i), this.cpo.get(i2));
        }
    }
}
