package com.mimikko.mimikkoui.note.adapter;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import def.bav;
import def.bbb;
import def.bbe;
import def.bgl;
import java.util.List;

/* compiled from: NotePaperAdapter.java */
/* loaded from: classes2.dex */
public class a extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    private static final String TAG = "NotePaperAdapter";
    private List<bav> cht;
    private final int czh = 1;
    private final int czi = 2;
    private b czj;
    private Context mContext;

    /* compiled from: NotePaperAdapter.java */
    public interface b {
        void a(bav bavVar, boolean z);
    }

    public a(Context context, List<bav> list) {
        this.mContext = context;
        this.cht = list;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    @NonNull
    public RecyclerView.ViewHolder onCreateViewHolder(@NonNull ViewGroup viewGroup, int i) {
        if (i == 1) {
            return new c(LayoutInflater.from(this.mContext).inflate(bbe.l.item_note_paper_more, viewGroup, false));
        }
        return new C0067a(LayoutInflater.from(this.mContext).inflate(bbe.l.item_note_paper, viewGroup, false));
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onBindViewHolder(@NonNull RecyclerView.ViewHolder viewHolder, int i) {
        bgl.d(TAG, this.cht.get(i).toString());
        if (viewHolder instanceof c) {
            a((c) viewHolder);
        } else if (viewHolder instanceof C0067a) {
            a((C0067a) viewHolder, i);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        return this.cht.get(i).id.equals(String.valueOf(-1L)) ? 1 : 2;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.cht.size();
    }

    private void a(c cVar) {
        cVar.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.adapter.-$$Lambda$a$4UNUEC8AVt5iWVwHtHD_omPif6g
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.bF(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bF(View view) {
        if (this.czj != null) {
            this.czj.a(null, true);
        }
    }

    private void a(C0067a c0067a, int i) {
        final bav bavVar = this.cht.get(i);
        bbb.a(this.mContext, bavVar.czv, (View) c0067a.czk);
        c0067a.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.adapter.-$$Lambda$a$x_39gq4y2anZs8-y-RdMKx3hngA
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.a(bavVar, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bav bavVar, View view) {
        if (this.czj != null) {
            this.czj.a(bavVar, false);
        }
    }

    public void setOnPaperClickListener(b bVar) {
        this.czj = bVar;
    }

    /* compiled from: NotePaperAdapter.java */
    /* renamed from: com.mimikko.mimikkoui.note.adapter.a$a, reason: collision with other inner class name */
    class C0067a extends RecyclerView.ViewHolder {
        ImageView czk;

        public C0067a(View view) {
            super(view);
            this.czk = (ImageView) view.findViewById(bbe.i.iv_item_paper);
        }
    }

    /* compiled from: NotePaperAdapter.java */
    class c extends RecyclerView.ViewHolder {
        TextView czm;

        public c(View view) {
            super(view);
            this.czm = (TextView) view.findViewById(bbe.i.tv_note_paper_more);
        }
    }
}
