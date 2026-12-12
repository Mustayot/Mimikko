package com.mimikko.mimikkoui.eyeshield.setting;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.RecyclerView;
import android.view.ViewGroup;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.eyeshield.d;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import def.bgr;
import def.bgt;
import def.bhk;
import def.bhs;

/* loaded from: classes.dex */
public class TempModeAdapter extends BaseRecyclerAdapter<a> {
    private int bVF;
    private int dt;

    public TempModeAdapter(Context context) {
        super(d.l.item_eye_shield_temp_mode);
        this.dt = (int) ((((bhk.gl(context) - (bgt.dip2px(context, 16.0f) * 2)) - bgt.dip2px(context, 4.0f)) / 2.0f) * 0.3233533f);
    }

    public void jW(int i) {
        this.bVF = i;
    }

    private ColorStateList r(Context context, int i) {
        return bgr.s(R.attr.state_selected, ContextCompat.getColor(context, R.color.transparent), ContextCompat.getColor(context, i));
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    protected BaseViewHolder onCreateDefViewHolder(ViewGroup viewGroup, int i) {
        BaseViewHolder onCreateDefViewHolder = super.onCreateDefViewHolder(viewGroup, i);
        ViewGroup.LayoutParams layoutParams = onCreateDefViewHolder.itemView.getLayoutParams();
        if (layoutParams == null) {
            layoutParams = new RecyclerView.LayoutParams(-1, -1);
        }
        layoutParams.height = this.dt;
        return onCreateDefViewHolder;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, a aVar) {
        baseViewHolder.getView(d.i.container).setBackground(bhs.a(ContextCompat.getDrawable(this.mContext, d.h.bg_eye_shield_temp_mode), r(this.mContext, aVar.bVJ)));
        baseViewHolder.setBackgroundRes(d.i.content, aVar.bVI);
        baseViewHolder.setText(d.i.content, aVar.bVH);
        baseViewHolder.getView(d.i.container).setSelected(aVar.bVG == this.bVF);
    }
}
