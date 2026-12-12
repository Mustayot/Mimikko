package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.android.launcher3.ba;
import java.util.ArrayList;
import java.util.List;

/* compiled from: QuickMenuPoolAdapter.java */
/* loaded from: classes2.dex */
public class e extends RecyclerView.Adapter<a> {
    private Context mContext;
    private List<c> mData = new ArrayList();

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return Integer.MAX_VALUE;
    }

    public e(Context context) {
        this.mContext = context;
    }

    public void setData(@NonNull List<c> list) {
        this.mData.clear();
        this.mData.addAll(list);
        notifyDataSetChanged();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: k, reason: merged with bridge method [inline-methods] */
    public a onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new a(LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.item_quick_menu_icon_pool, viewGroup, false));
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(a aVar, int i) {
        c lz = lz(i);
        if (lz != null) {
            aVar.Ua.setImageResource(lz.iconResId);
            aVar.coD.setText(lz.label);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public long getItemId(int i) {
        return super.getItemId(i);
    }

    public int a(c cVar) {
        return this.mData.indexOf(cVar);
    }

    public int akH() {
        return this.mData.size();
    }

    public c lz(int i) {
        return this.mData.get(i % this.mData.size());
    }

    /* compiled from: QuickMenuPoolAdapter.java */
    public static class a extends RecyclerView.ViewHolder {
        ImageView Ua;
        TextView coD;

        public a(View view) {
            super(view);
            this.Ua = (ImageView) view.findViewById(ba.j.image);
            this.coD = (TextView) view.findViewById(ba.j.label);
        }
    }
}
