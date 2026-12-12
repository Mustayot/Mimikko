package com.mimikko.wallpaper.activity;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class WallpaperPickerActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        WallpaperPickerActivity wallpaperPickerActivity = (WallpaperPickerActivity) obj;
        wallpaperPickerActivity.position = wallpaperPickerActivity.getIntent().getIntExtra("position", wallpaperPickerActivity.position);
    }
}
