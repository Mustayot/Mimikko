package com.mimikko.wallpaper.activity;

import def.aub;
import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class WallpaperListActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        WallpaperListActivity wallpaperListActivity = (WallpaperListActivity) obj;
        wallpaperListActivity.dwp = wallpaperListActivity.getIntent().getStringExtra("cid");
        wallpaperListActivity.dwq = wallpaperListActivity.getIntent().getStringExtra("cname");
        wallpaperListActivity.dwr = wallpaperListActivity.getIntent().getStringExtra("ctype");
        wallpaperListActivity.cover = wallpaperListActivity.getIntent().getStringExtra(aub.bOS);
    }
}
