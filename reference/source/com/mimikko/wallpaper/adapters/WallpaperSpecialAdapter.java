package com.mimikko.wallpaper.adapters;

import android.content.Context;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.image.b;
import com.mimikko.mimikkoui.ui_toolkit_library.image.c;
import com.mimikko.wallpaper.beans.WallpaperCategory;
import def.bhk;
import def.bmh;

/* loaded from: classes2.dex */
public class WallpaperSpecialAdapter extends BaseRecyclerAdapter<WallpaperCategory> {
    private Context mContext;
    private int width;

    public WallpaperSpecialAdapter(Context context) {
        super(bmh.l.item_wallpaper_special_cover);
        this.mContext = context;
        this.width = bhk.gl(this.mContext);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, WallpaperCategory wallpaperCategory) {
        b.auE().a(this.mContext, c.j(wallpaperCategory.getUrl(), this.width, this.width / 2), (ImageView) baseViewHolder.getView(bmh.i.specialCover));
    }
}
