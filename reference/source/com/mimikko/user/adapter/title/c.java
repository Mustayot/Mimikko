package com.mimikko.user.adapter.title;

import android.content.Context;
import android.support.graphics.drawable.VectorDrawableCompat;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.user.b;
import com.mimikko.user.beans.UserTitle;
import def.bgu;
import def.bja;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: TitleItemAdapter.java */
/* loaded from: classes2.dex */
public class c extends RecyclerView.Adapter<b> {
    private Context context;
    private List<TitleMultipleEntity> dlG;
    private a dlH;
    private int dlI = 3;
    private Set<UserTitle> dlJ = new HashSet();

    /* compiled from: TitleItemAdapter.java */
    public interface a {
        void azt();

        void f(Set<UserTitle> set);
    }

    public c(Context context, List<TitleMultipleEntity> list, List<TitleMultipleEntity> list2, a aVar) {
        this.context = context;
        this.dlG = list;
        this.dlH = aVar;
        this.dlJ.clear();
        Iterator<TitleMultipleEntity> it = list2.iterator();
        while (it.hasNext()) {
            this.dlJ.add(it.next().content);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: o, reason: merged with bridge method [inline-methods] */
    public b onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(b.l.item_setting_title, viewGroup, false);
        final b bVar = new b(inflate);
        inflate.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.adapter.title.-$$Lambda$c$hENt6D3Zy7cRO_rF0AV6IB7cwgQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.a(bVar, view);
            }
        });
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(b bVar, View view) {
        TitleMultipleEntity titleMultipleEntity = this.dlG.get(bVar.getAdapterPosition());
        if (this.dlJ.size() == this.dlI && !this.dlJ.contains(titleMultipleEntity.content)) {
            this.dlH.azt();
            return;
        }
        if (this.dlJ.contains(titleMultipleEntity.content)) {
            this.dlJ.remove(titleMultipleEntity.content);
            titleMultipleEntity.content.setSelectIndex(0);
        } else {
            this.dlJ.add(titleMultipleEntity.content);
            titleMultipleEntity.content.setSelectIndex(1);
        }
        this.dlH.f(this.dlJ);
        notifyDataSetChanged();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(b bVar, int i) {
        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().b(this.context, this.dlG.get(i).content.getIconUrl(), bVar.dlL);
        b(bVar.dlK);
        if (this.dlG.get(i).content.getSelectIndex() > 0) {
            bVar.dlK.setChecked(true);
        } else {
            bVar.dlK.setChecked(false);
        }
        bVar.dlM.setText(this.dlG.get(i).content.getName());
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.dlG.size();
    }

    /* compiled from: TitleItemAdapter.java */
    class b extends RecyclerView.ViewHolder {
        CheckBox dlK;
        ImageView dlL;
        TextView dlM;

        b(View view) {
            super(view);
            this.dlL = (ImageView) view.findViewById(b.i.title_image);
            this.dlK = (CheckBox) view.findViewById(b.i.title_check);
            this.dlM = (TextView) view.findViewById(b.i.title_name);
        }
    }

    private void b(CheckBox checkBox) {
        VectorDrawableCompat create = VectorDrawableCompat.create(this.context.getResources(), b.h.ic_title_not_choice, this.context.getTheme());
        VectorDrawableCompat create2 = VectorDrawableCompat.create(this.context.getResources(), b.h.ic_title_choice, this.context.getTheme());
        create2.setTint(bja.auY().getSkinThemeColor());
        checkBox.setButtonDrawable(bgu.a(create, create2));
    }
}
