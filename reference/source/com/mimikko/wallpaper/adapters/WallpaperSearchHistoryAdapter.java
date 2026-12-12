package com.mimikko.wallpaper.adapters;

import android.content.Context;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.widget.ImageView;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import def.bhs;
import def.bja;
import def.bmh;
import java.util.List;

/* loaded from: classes2.dex */
public class WallpaperSearchHistoryAdapter extends BaseRecyclerAdapter<String> {
    private boolean dxK;

    public WallpaperSearchHistoryAdapter(Context context, @Nullable List<String> list) {
        super(bmh.l.item_wallpaper_search_history, list);
        this.mContext = context;
        this.dxK = bja.auY().avd();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, String str) {
        baseViewHolder.setText(bmh.i.history_info, str);
        if (this.dxK) {
            baseViewHolder.getView(bmh.i.search_history_item_bg).setBackgroundColor(ContextCompat.getColor(this.mContext, bmh.f.bg_color_white_trans));
            ((TextView) baseViewHolder.getView(bmh.i.history_info)).setTextColor(ContextCompat.getColor(this.mContext, bmh.f.white));
            bhs.a((ImageView) baseViewHolder.getView(bmh.i.history_logo), ContextCompat.getColor(this.mContext, bmh.f.white));
            bhs.a((ImageView) baseViewHolder.getView(bmh.i.history_delete), ContextCompat.getColor(this.mContext, bmh.f.white));
        }
        if (baseViewHolder.getAdapterPosition() == 0) {
            baseViewHolder.itemView.findViewById(bmh.i.item_history_bottom_line).setVisibility(8);
        }
        baseViewHolder.addOnClickListener(bmh.i.clean_area).addOnClickListener(bmh.i.history_info);
    }
}
