package com.mimikko.wallpaper.adapters;

import android.content.Context;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.chad.library.adapter.base.util.MultiTypeDelegate;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.image.b;
import com.mimikko.wallpaper.beans.WallpaperLibItem;
import def.bja;
import def.bmh;
import java.util.List;

/* loaded from: classes2.dex */
public class WallpaperMainAdapter extends BaseRecyclerAdapter<WallpaperLibItem> {
    private int cLq;
    private int cvG;
    private int mTitleTextColor;

    public WallpaperMainAdapter(Context context, List<WallpaperLibItem> list) {
        super(list);
        int color;
        int color2;
        this.mContext = context;
        setMultiTypeDelegate(new MultiTypeDelegate<WallpaperLibItem>() { // from class: com.mimikko.wallpaper.adapters.WallpaperMainAdapter.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.chad.library.adapter.base.util.MultiTypeDelegate
            /* renamed from: e, reason: merged with bridge method [inline-methods] */
            public int getItemType(WallpaperLibItem wallpaperLibItem) {
                return wallpaperLibItem.getType().ordinal();
            }
        });
        getMultiTypeDelegate().registerItemType(WallpaperLibItem.Type.TITLE.ordinal(), bmh.l.common_layout_header).registerItemType(WallpaperLibItem.Type.CATEGORY.ordinal(), bmh.l.item_wallpaper_lib).registerItemType(WallpaperLibItem.Type.COLLECTION.ordinal(), bmh.l.item_wallpaper_lib).registerItemType(WallpaperLibItem.Type.SPECIAL.ordinal(), bmh.l.item_wallpaper_special_cover);
        if (bja.auY().avd()) {
            color = ContextCompat.getColor(this.mContext, bmh.f.white);
        } else {
            color = ContextCompat.getColor(this.mContext, bmh.f.textColorBlackTint);
        }
        this.mTitleTextColor = color;
        if (bja.auY().avd()) {
            color2 = ContextCompat.getColor(this.mContext, bmh.f.white);
        } else {
            color2 = ContextCompat.getColor(this.mContext, bmh.f.textColorGrayDark);
        }
        this.cLq = color2;
        this.cvG = bja.auY().getSkinThemeColor();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, WallpaperLibItem wallpaperLibItem) {
        switch (wallpaperLibItem.getType()) {
            case TITLE:
                baseViewHolder.setText(bmh.i.tv_header_label, wallpaperLibItem.getTitle()).setText(bmh.i.tv_header_right, this.mContext.getResources().getString(bmh.p.wallpaper_for_more)).setTextColor(bmh.i.tv_header_label, this.mTitleTextColor).setTextColor(bmh.i.tv_header_right, this.cLq).setVisible(bmh.i.tv_header_right, true).setBackgroundColor(bmh.i.iv_header_line, this.cvG);
                break;
            case CATEGORY:
            case COLLECTION:
                if (!TextUtils.isEmpty(wallpaperLibItem.getCover())) {
                    b.auE().a(this.mContext, wallpaperLibItem.getCover(), (ImageView) baseViewHolder.getView(bmh.i.wallpaper_lib_img));
                }
                baseViewHolder.setText(bmh.i.wallpaper_lib_item_name, wallpaperLibItem.getTitle());
                break;
            case SPECIAL:
                if (!TextUtils.isEmpty(wallpaperLibItem.getCover())) {
                    b.auE().a(this.mContext, wallpaperLibItem.getCover(), (ImageView) baseViewHolder.getView(bmh.i.specialCover));
                    break;
                }
                break;
        }
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    @Nullable
    /* renamed from: py, reason: merged with bridge method [inline-methods] */
    public WallpaperLibItem getItem(int i) {
        return (WallpaperLibItem) super.getItem(i);
    }
}
