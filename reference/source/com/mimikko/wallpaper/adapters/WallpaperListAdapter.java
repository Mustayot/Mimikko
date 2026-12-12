package com.mimikko.wallpaper.adapters;

import android.content.Context;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.image.b;
import com.mimikko.mimikkoui.ui_toolkit_library.image.c;
import com.mimikko.wallpaper.beans.Wallpaper;
import def.bhk;
import def.bmh;

/* loaded from: classes2.dex */
public class WallpaperListAdapter extends BaseRecyclerAdapter<Wallpaper> {
    private int height;
    private int width;

    public WallpaperListAdapter(Context context) {
        super(bmh.l.item_wallpaper_preview);
        this.mContext = context;
        this.width = bhk.gl(context) / 3;
        double d = this.width;
        Double.isNaN(d);
        this.height = (int) (d * 1.8d);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, Wallpaper wallpaper) {
        b.auE().a(this.mContext, c.j(wallpaper.getUrl(), this.width, this.height), (ImageView) baseViewHolder.getView(bmh.i.preview));
    }
}
