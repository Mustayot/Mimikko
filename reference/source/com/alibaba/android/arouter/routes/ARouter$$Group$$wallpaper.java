package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import com.mimikko.wallpaper.activity.WallpaperCategoryActivity;
import com.mimikko.wallpaper.activity.WallpaperCollectionActivity;
import com.mimikko.wallpaper.activity.WallpaperListActivity;
import com.mimikko.wallpaper.activity.WallpaperMainActivity;
import com.mimikko.wallpaper.activity.WallpaperPickerActivity;
import com.mimikko.wallpaper.activity.WallpaperSearchActivity;
import com.mimikko.wallpaper.activity.WallpaperSearchResultActivity;
import com.mimikko.wallpaper.activity.WallpaperSettingActivity;
import com.mimikko.wallpaper.activity.WallpaperSpecialActivity;
import def.aub;
import def.fj;
import def.fx;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Group$$wallpaper implements fx {
    @Override // def.fx
    public void loadInto(Map<String, fj> map) {
        map.put("/wallpaper/categories", fj.a(RouteType.ACTIVITY, WallpaperCategoryActivity.class, "/wallpaper/categories", "wallpaper", null, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/collections", fj.a(RouteType.ACTIVITY, WallpaperCollectionActivity.class, "/wallpaper/collections", "wallpaper", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$wallpaper.1
            {
                put(WallpaperListActivity.dwt, 9);
            }
        }, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/list", fj.a(RouteType.ACTIVITY, WallpaperListActivity.class, "/wallpaper/list", "wallpaper", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$wallpaper.2
            {
                put(aub.bOS, 8);
                put("ctype", 8);
                put("cname", 8);
                put("cid", 8);
            }
        }, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/main", fj.a(RouteType.ACTIVITY, WallpaperMainActivity.class, "/wallpaper/main", "wallpaper", null, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/picker", fj.a(RouteType.ACTIVITY, WallpaperPickerActivity.class, "/wallpaper/picker", "wallpaper", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$wallpaper.3
            {
                put("position", 3);
            }
        }, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/search", fj.a(RouteType.ACTIVITY, WallpaperSearchActivity.class, "/wallpaper/search", "wallpaper", null, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/searchresult", fj.a(RouteType.ACTIVITY, WallpaperSearchResultActivity.class, "/wallpaper/searchresult", "wallpaper", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$wallpaper.4
            {
                put("keyword", 8);
            }
        }, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/setting", fj.a(RouteType.ACTIVITY, WallpaperSettingActivity.class, "/wallpaper/setting", "wallpaper", null, -1, Integer.MIN_VALUE));
        map.put("/wallpaper/special", fj.a(RouteType.ACTIVITY, WallpaperSpecialActivity.class, "/wallpaper/special", "wallpaper", null, -1, Integer.MIN_VALUE));
    }
}
