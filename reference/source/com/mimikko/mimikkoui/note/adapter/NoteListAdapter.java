package com.mimikko.mimikkoui.note.adapter;

import android.annotation.SuppressLint;
import android.content.Context;
import android.support.annotation.NonNull;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import def.bas;
import def.bau;
import def.bbe;
import java.text.SimpleDateFormat;
import java.util.Collection;
import java.util.Date;

/* loaded from: classes2.dex */
public class NoteListAdapter extends BaseQuickAdapter<bau, BaseViewHolder> {
    private SimpleDateFormat bVZ;
    private View cze;
    private View czf;
    private View czg;
    private Context mContext;

    @SuppressLint({"SimpleDateFormat"})
    public NoteListAdapter(@NonNull Context context) {
        super(bbe.l.item_note_list);
        this.mContext = context;
        this.bVZ = new SimpleDateFormat(context.getString(bbe.o.note_summary_time));
        aob();
    }

    public void clearAll() {
        this.mData.clear();
        setNewData(this.mData);
        notifyDataSetChanged();
    }

    public void addAll(@NonNull Collection<bau> collection) {
        addData((Collection) collection);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, bau bauVar) {
        baseViewHolder.setText(bbe.i.title, bauVar.title);
        ImageView imageView = (ImageView) baseViewHolder.getView(bbe.i.iv_note_item_arrow);
        TextView textView = (TextView) baseViewHolder.getView(bbe.i.summary);
        ImageView imageView2 = (ImageView) baseViewHolder.getView(bbe.i.iv_note_item_lock);
        imageView.setVisibility(bauVar.aoh() ? 0 : 4);
        imageView2.setVisibility((bauVar.isLocked() && bas.cyj) ? 0 : 8);
        if (bauVar.aoh()) {
            if (bauVar.aon()) {
                baseViewHolder.setImageResource(bbe.i.icon, bbe.h.ic_note_dir_memo);
            } else if (bauVar.aoo()) {
                baseViewHolder.setImageResource(bbe.i.icon, bbe.h.ic_note_dir_todo);
            } else if (bauVar.aop()) {
                baseViewHolder.setImageResource(bbe.i.icon, bbe.h.ic_note_dir_diary);
            } else {
                baseViewHolder.setImageResource(bbe.i.icon, bbe.h.ic_note_dir_icon);
            }
            textView.setText(bauVar.childNum >= 0 ? this.mContext.getString(bbe.o.note_summary_child_num, Integer.valueOf(bauVar.childNum)) : "");
            return;
        }
        textView.setText(this.bVZ.format(new Date(bauVar.updateTime)));
        baseViewHolder.setImageResource(bbe.i.icon, bbe.h.note_thumb_letter_0);
    }

    private void aob() {
        View inflate = LayoutInflater.from(this.mContext).inflate(bbe.l.item_note_list_empty, (ViewGroup) null);
        setEmptyView(inflate);
        this.cze = inflate.findViewById(bbe.i.empty_list);
        this.czf = inflate.findViewById(bbe.i.empty_search_tip);
        this.czg = inflate.findViewById(bbe.i.empty_search);
    }

    private void g(View view, boolean z) {
        if (view != null) {
            view.setVisibility(z ? 0 : 8);
        }
    }

    private void bE(View view) {
        g(this.cze, this.cze == view);
        g(this.czf, this.czf == view);
        g(this.czg, this.czg == view);
    }

    public void aoc() {
        bE(this.cze);
    }

    public void aod() {
        bE(this.czf);
    }

    public void aoe() {
        bE(this.czg);
    }
}
