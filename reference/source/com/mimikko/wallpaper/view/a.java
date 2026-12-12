package com.mimikko.wallpaper.view;

import com.chad.library.adapter.base.loadmore.LoadMoreView;
import def.bmh;

/* compiled from: WallpaperLoadMoreView.java */
/* loaded from: classes2.dex */
public class a extends LoadMoreView {
    @Override // com.chad.library.adapter.base.loadmore.LoadMoreView
    public int getLayoutId() {
        return bmh.l.view_wallpaper_loadmore;
    }

    @Override // com.chad.library.adapter.base.loadmore.LoadMoreView
    protected int getLoadingViewId() {
        return bmh.i.load_more;
    }

    @Override // com.chad.library.adapter.base.loadmore.LoadMoreView
    protected int getLoadFailViewId() {
        return bmh.i.load_more;
    }

    @Override // com.chad.library.adapter.base.loadmore.LoadMoreView
    protected int getLoadEndViewId() {
        return bmh.i.load_more;
    }
}
