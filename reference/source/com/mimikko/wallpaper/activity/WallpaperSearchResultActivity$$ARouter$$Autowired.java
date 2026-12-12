package com.mimikko.wallpaper.activity;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class WallpaperSearchResultActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        WallpaperSearchResultActivity wallpaperSearchResultActivity = (WallpaperSearchResultActivity) obj;
        wallpaperSearchResultActivity.dxl = wallpaperSearchResultActivity.getIntent().getStringExtra("keyword");
    }
}
