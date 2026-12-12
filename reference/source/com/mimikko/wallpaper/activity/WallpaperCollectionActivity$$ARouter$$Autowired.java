package com.mimikko.wallpaper.activity;

import com.mimikko.wallpaper.beans.WallpaperCategory;
import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class WallpaperCollectionActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        WallpaperCollectionActivity wallpaperCollectionActivity = (WallpaperCollectionActivity) obj;
        wallpaperCollectionActivity.dwn = (WallpaperCategory) wallpaperCollectionActivity.getIntent().getParcelableExtra(WallpaperListActivity.dwt);
    }
}
