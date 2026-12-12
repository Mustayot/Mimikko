package com.mimikko.mimikkoui.information_feature.function.amway;

import android.content.Context;
import android.support.v4.content.ContextCompat;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.information_feature.function.amway.a;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import def.bgs;
import def.bhs;
import def.bid;
import def.bja;

/* loaded from: classes2.dex */
public class DailyAmwayAdapter extends BaseRecyclerAdapter<a.C0053a> {
    private int mColor;
    private Context mContext;

    public DailyAmwayAdapter(Context context) {
        super(c.l.item_daily_amway);
        this.mContext = context;
        this.mColor = bja.auY().avd() ? c.f.white : c.f.news_date_color;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, a.C0053a c0053a) {
        baseViewHolder.setText(c.i.item_amway_title, c0053a.getTitle()).setText(c.i.item_amway_date, bgs.ic(c0053a.aho()));
        bid.auF().a(this.mContext, com.mimikko.mimikkoui.ui_toolkit_library.image.c.C(c0053a.ahn(), 80), (ImageView) baseViewHolder.getView(c.i.item_amway_bg));
        bhs.a((ImageView) baseViewHolder.getView(c.i.item_amway_share_icon), ContextCompat.getColor(this.mContext, this.mColor));
        baseViewHolder.addOnClickListener(c.i.item_amway_bg);
        baseViewHolder.addOnClickListener(c.i.item_amway_icon_wrapper);
    }
}
