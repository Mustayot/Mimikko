package com.android.launcher3;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** P6 shortcut identities from L3 xml/y, with no archived art, strings or URLs. */
final class ShortcutPresets {
    enum Local { WALLPAPER, TASKS, BANGUMI, TODAY_BANGUMI, BROADCAST, DESKTOP_SETTINGS, EYE_COMFORT, MY_ASSISTANT }

    static final class Preset {
        final String id;
        final List<String> packages;
        final Local local;

        Preset(String id, List<String> packages, Local local) {
            this.id = id;
            this.packages = packages;
            this.local = local;
        }
    }

    static final String TODAY = "today_bangumi";
    static final String BROADCAST = "shouer_broadcast";

    // The donor first row has two two-cell tiles. Other admitted tiles use one cell.
    static int span(String id) { return TODAY.equals(id) || BROADCAST.equals(id) ? 2 : 1; }

    private static final Map<String, Preset> PRESETS = build();
    // Preserve order from L3 shortcut/e.en; unsupported surfaces have no candidate entries.
    private static final String[] L3_DEFAULTS = {"today_bangumi", "shouer_broadcast", "wallpaper",
            "schedule", "system_settings", "qq", "bilibili", "wangyi_music", "taobao", "weibo",
            "weixin", "b612", "tieba", "qq_music"};

    private ShortcutPresets() {}

    private static Map<String, Preset> build() {
        Map<String, Preset> catalog = new LinkedHashMap<>();
        local(catalog, "today_bangumi", Local.TODAY_BANGUMI);
        local(catalog, "shouer_broadcast", Local.BROADCAST);
        local(catalog, "wallpaper", Local.WALLPAPER);
        local(catalog, "schedule", Local.TASKS);
        local(catalog, "bangumi", Local.BANGUMI);
        local(catalog, "eyeshield", Local.EYE_COMFORT);
        app(catalog, "qq", "com.tencent.mobileqq,com.tencent.qqlite,com.tencent.qq.kddi,com.tencent.mobileqqi");
        app(catalog, "bilibili", "tv.danmaku.bili");
        app(catalog, "system_settings", "com.android.settings");
        app(catalog, "wangyi_music", "com.netease.cloudmusic");
        app(catalog, "taobao", "com.taobao.taobao");
        app(catalog, "weibo", "com.sina.weibo");
        app(catalog, "weixin", "com.tencent.mm");
        app(catalog, "b612", "com.campmobile.snowcamera");
        local(catalog, "shouer_settings", Local.DESKTOP_SETTINGS);
        local(catalog, "my_servant", Local.MY_ASSISTANT);
        app(catalog, "baidu", "com.baidu.searchbox");
        app(catalog, "baidu_map", "com.baidu.BaiduMap");
        app(catalog, "bengsan", "com.miHoYo.enterprise.NGHSoD,com.miHoYo.bh3.vivo,com.miHoYo.bh3.huawei,com.miHoYo.bh3.mz,com.miHoYo.bh3.mi,com.miHoYo.bh3.wdj,com.miHoYo.bh3.nearme.gamecenter,com.miHoYo.bh3.bilibili,com.tencent.tmgp.bh3,com.miHoYo.bh3.uc");
        app(catalog, "eleme", "me.ele");
        app(catalog, "fatego", "com.bilibili.fatego,com.bilibili.fgo.vivo,com.bilibili.fgo.huawei,com.bilibili.fgo.mz,com.bilibili.fgo.mi,com.bilibili.fgo.nearme.gamecenter,com.bilibili.fgo.bilibili,com.bilibili.fatego.sharejoy");
        app(catalog, "jianr", "com.huanmeng.zhanjian2");
        app(catalog, "kugou", "com.kugou.android");
        app(catalog, "lovelive", "klb.android.lovelivecn");
        app(catalog, "meituan", "com.sankuai.meituan");
        app(catalog, "nuannuan", "com.pape.nuannew.cm.lj.huawei,com.pape.nuannew.cm.mitalk,com.pape.nuannew.mz,com.pape.nuannew.cm.vivo,com.pape.nuannew.nearme.gamecenter,com.pape.nuannew.cm.lj.anzhi,com.pape.nuannew.uc");
        app(catalog, "pixiv", "jp.pxv.android");
        app(catalog, "aiqiyi", "com.qiyi.video");
        app(catalog, "qq_lite", "com.tencent.qqlite");
        app(catalog, "tim", "com.tencent.tim");
        app(catalog, "qq_music", "com.tencent.qqmusic");
        app(catalog, "tieba", "com.baidu.tieba");
        app(catalog, "uyaoqi", "com.u17.comic.phone");
        app(catalog, "wangzhe", "com.tencent.tmgp.sgame");
        app(catalog, "yinyang", "com.netease.onmyoji,com.netease.onmyoji.vivo,com.netease.onmyoji.mi,com.netease.onmyoji.huawei,com.netease.onmyoji.mz,com.netease.onmyoji.bili,com.netease.onmyoji.nearme.gamecenter,com.netease.onmyoji.uc");
        app(catalog, "zhifubao", "com.eg.android.AlipayGphone");
        app(catalog, "mtxx", "com.mt.mtxx.mtxx");
        app(catalog, "bilanhangxian", "com.bilibili.azurlane,com.bilibili.blhx.baidu,com.bilibili.blhx.huawei,com.bilibili.blhx.mi,com.bilibili.blhx.qihoo,com.bilibili.blhx.uc,com.bilibili.blhx.lenovo,com.bilibili.blhx.nearme.gamecenter,com.bilibili.blhx.vivo");
        app(catalog, "banciyuan", "com.banciyuan.bcywebview");
        app(catalog, "faceu", "com.lemon.faceu");
        app(catalog, "fatego_jp", "com.aniplex.fategrandorder,jp.delightworks.Fgo.player.AndroidPlugin");
        app(catalog, "lovelive_jp", "klb.android.lovelive,klb.android.GameEngine.GameEngineActivity");
        app(catalog, "bihaihangxian_jp", "com.YoStarJP.AzurLane,com.manjuu.azurlane.PrePermissionActivity");
        app(catalog, "gaode_map", "com.autonavi.minimap");
        app(catalog, "didi", "com.sdu.didi.psnger");
        app(catalog, "xctrip", "ctrip.android.view");
        app(catalog, "jingdong", "com.jingdong.app.mall");
        app(catalog, "qq_sage", "com.tencent.token");
        app(catalog, "xianyu", "com.taobao.idlefish");
        app(catalog, "zhihu", "com.zhihu.android");
        app(catalog, "toutiao", "com.ss.android.article.news");
        app(catalog, "dzdp", "com.dianping.v1");
        app(catalog, "qq_news", "com.tencent.news");
        app(catalog, "douyin", "com.ss.android.ugc.aweme");
        app(catalog, "dwrg", "com.netease.dwrg,com.netease.dwrg.mi,com.netease.dwrg5.vivo,com.netease.dwrg.aligames,com.netease.dwrg.sogou,com.netease.dwrg.bili,com.netease.dwrg.nearme.gamecenter,com.netease.dwrg.huawei,com.tencent.tmgp.dwrg,com.netease.dwrg.qihoo,com.netease.dwrg.mz");
        app(catalog, "cjzc", "com.tencent.tmgp.pubgmhd");
        app(catalog, "blbl_comics", "com.bilibili.comic");
        app(catalog, "kuaishou", "com.smile.gifmaker");
        app(catalog, "shansong", "cn.ishansong");
        app(catalog, "kkmh", "com.kuaikan.comic");
        app(catalog, "wangyi_dict", "com.youdao.dict");
        app(catalog, "mt_waimai", "com.sankuai.meituan.takeoutnew");
        return Collections.unmodifiableMap(catalog);
    }

    static Preset get(String id) { return PRESETS.get(id); }

    static List<Preset> all() { return new ArrayList<>(PRESETS.values()); }

    static List<ShortcutSelection.Pin> defaults() {
        List<ShortcutSelection.Pin> pins = new ArrayList<>();
        for (String id : L3_DEFAULTS) if (PRESETS.containsKey(id)) {
            pins.add(ShortcutSelection.Pin.preset(id));
        }
        return pins;
    }

    private static void local(Map<String, Preset> catalog, String id, Local local) {
        catalog.put(id, new Preset(id, Collections.emptyList(), local));
    }

    private static void app(Map<String, Preset> catalog, String id, String packages) {
        catalog.put(id, new Preset(id,
                Collections.unmodifiableList(Arrays.asList(packages.split(","))), null));
    }
}
