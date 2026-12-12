package com.mimikko.user.function.award;

import android.content.Context;
import android.support.v7.widget.AppCompatImageView;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.user.b;
import def.bgo;
import def.bgt;
import def.bid;
import java.util.ArrayList;
import java.util.List;

/* compiled from: RewardAdapter.java */
/* loaded from: classes2.dex */
public class c extends RecyclerView.Adapter<b> {
    private List<e> cCD = new ArrayList();
    private int dmj;
    private a dmr;
    private Context mContext;

    /* compiled from: RewardAdapter.java */
    interface a {
        void onItemClick(c cVar, int i);
    }

    public c(Context context) {
        this.mContext = context;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public b onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(b.l.item_my_reward, viewGroup, false);
        final b bVar = new b(inflate);
        bVar.dms.setBackgroundDrawable(bgo.getDrawable(viewGroup.getContext(), b.h.ic_my_reward_bg));
        inflate.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.award.-$$Lambda$c$76FZnTMYl2iK0xWUK4nlhoixqBY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.a(bVar, view);
            }
        });
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(b bVar, View view) {
        if (this.dmr != null) {
            this.dmr.onItemClick(this, bVar.getLayoutPosition());
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(b bVar, int i) {
        e eVar = this.cCD.get(i);
        bVar.chw.setText(eVar.name);
        if (eVar.exchanged && this.dmj >= eVar.progress) {
            bVar.dms.setImageResource(b.h.ic_my_reward_success);
        } else {
            if (TextUtils.isEmpty(eVar.cover)) {
                return;
            }
            int dip2px = bgt.dip2px(this.mContext, 30.0f);
            bid.auF().a(this.mContext, eVar.cover, bVar.dms, dip2px, dip2px);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        if (this.cCD == null) {
            return 0;
        }
        return this.cCD.size();
    }

    public void bA(List<e> list) {
        this.cCD.clear();
        this.cCD.addAll(list);
        notifyDataSetChanged();
    }

    public e oT(int i) {
        if (this.cCD == null || i < 0 || i >= this.cCD.size()) {
            return null;
        }
        return this.cCD.get(i);
    }

    public List<e> getData() {
        return this.cCD;
    }

    public void a(a aVar) {
        this.dmr = aVar;
    }

    public void oQ(int i) {
        this.dmj = i;
    }

    /* compiled from: RewardAdapter.java */
    class b extends RecyclerView.ViewHolder {
        TextView chw;
        AppCompatImageView dms;

        public b(View view) {
            super(view);
            this.chw = (TextView) view.findViewById(b.i.tv_reward_name);
            this.dms = (AppCompatImageView) view.findViewById(b.i.iv_reward_icon);
        }
    }
}
