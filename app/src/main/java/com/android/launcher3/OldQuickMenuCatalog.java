package com.android.launcher3;

import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** L3 xml/x: only catalog identifiers, labels and package aliases. No legacy intent execution. */
final class OldQuickMenuCatalog {
    enum Destination { APP, ROSTER, SYSTEM_SETTINGS, MY_ASSISTANT, UNAVAILABLE }

    static final class Preset {
        final String id, label;
        final Destination destination;
        final List<String> packages;

        Preset(String id, String label, Destination destination, String aliases) {
            this.id = id;
            this.label = label;
            this.destination = destination;
            packages = aliases.isEmpty() ? Collections.emptyList()
                    : Collections.unmodifiableList(Arrays.asList(aliases.split(",")));
        }
    }

    static final List<String> DEFAULTS = Collections.unmodifiableList(Arrays.asList(
            "wallpaper", "schedule", "yunyinyue", "bilibili", "qq", "settings"));
    private static final Map<String, Preset> CATALOG = new LinkedHashMap<>();

    static {
        add("wallpaper", "壁纸库", Destination.UNAVAILABLE);
        add("schedule", "执勤表", Destination.ROSTER);
        add("yunyinyue", "网易云音乐", Destination.APP, "com.netease.cloudmusic");
        add("bilibili", "哔哩哔哩", Destination.APP, "tv.danmaku.bili");
        add("qq", "QQ", Destination.APP, "com.tencent.mobileqq,com.tencent.qqlite,com.tencent.qq.kddi,com.tencent.mobileqqi");
        add("settings", "系统设置", Destination.SYSTEM_SETTINGS);
        add("my_servant", "我的助手", Destination.MY_ASSISTANT);
        add("baidu", "百度", Destination.APP, "com.baidu.searchbox");
        add("baidumap", "百度地图", Destination.APP, "com.baidu.BaiduMap");
        add("bengsan", "崩坏三", Destination.APP, "com.miHoYo.enterprise.NGHSoD,com.miHoYo.bh3.vivo,com.miHoYo.bh3.huawei,com.miHoYo.bh3.mz,com.miHoYo.bh3.mi,com.miHoYo.bh3.wdj,com.miHoYo.bh3.nearme.gamecenter,com.miHoYo.bh3.bilibili,com.tencent.tmgp.bh3,com.miHoYo.bh3.uc");
        add("b612", "B612咔叽", Destination.APP, "com.campmobile.snowcamera");
        add("eleme", "饿了么", Destination.APP, "me.ele");
        add("fatego", "Fate Go", Destination.APP, "com.bilibili.fatego,com.bilibili.fgo.vivo,com.bilibili.fgo.huawei,com.bilibili.fgo.mz,com.bilibili.fgo.mi,com.bilibili.fgo.nearme.gamecenter,com.bilibili.fgo.bilibili,com.bilibili.fatego.sharejoy");
        add("jianr", "战舰少女R", Destination.APP, "com.huanmeng.zhanjian2");
        add("kugou", "酷狗", Destination.APP, "com.kugou.android");
        add("lovelive", "Love Live！", Destination.APP, "klb.android.lovelivecn");
        add("meituan", "美团", Destination.APP, "com.sankuai.meituan");
        add("nuannuan", "暖暖环游世界", Destination.APP, "com.pape.nuannew.cm.lj.huawei,com.pape.nuannew.cm.mitalk,com.pape.nuannew.mz,com.pape.nuannew.cm.vivo,com.pape.nuannew.nearme.gamecenter,com.pape.nuannew.cm.lj.anzhi,com.pape.nuannew.uc");
        add("pixiv", "Pixiv", Destination.APP, "jp.pxv.android");
        add("aiqiyi", "爱奇艺", Destination.APP, "com.qiyi.video");
        add("qqac", "QQ轻聊版", Destination.APP, "com.tencent.qqlite");
        add("tim", "Tim", Destination.APP, "com.tencent.tim");
        add("qqmusic", "QQ音乐", Destination.APP, "com.tencent.qqmusic");
        add("taobao", "淘宝", Destination.APP, "com.taobao.taobao");
        add("tieba", "贴吧", Destination.APP, "com.baidu.tieba");
        add("uyaoqi", "有妖气", Destination.APP, "com.u17.comic.phone");
        add("wangzhe", "王者荣耀", Destination.APP, "com.tencent.tmgp.sgame");
        add("weibo", "微博", Destination.APP, "com.sina.weibo");
        add("weixin", "微信", Destination.APP, "com.tencent.mm");
        add("yinyang", "阴阳师", Destination.APP, "com.netease.onmyoji,com.netease.onmyoji.vivo,com.netease.onmyoji.mi,com.netease.onmyoji.huawei,com.netease.onmyoji.mz,com.netease.onmyoji.bili,com.netease.onmyoji.nearme.gamecenter,com.netease.onmyoji.uc");
        add("zhifubao", "支付宝", Destination.APP, "com.eg.android.AlipayGphone");
        add("mtxx", "美图秀秀", Destination.APP, "com.mt.mtxx.mtxx");
        add("bilanhangxian", "碧蓝航线", Destination.APP, "com.bilibili.azurlane,com.bilibili.blhx.baidu,com.bilibili.blhx.huawei,com.bilibili.blhx.mi,com.bilibili.blhx.qihoo,com.bilibili.blhx.uc,com.bilibili.blhx.lenovo,com.bilibili.blhx.nearme.gamecenter,com.bilibili.blhx.vivo");
        add("banciyuan", "半次元", Destination.APP, "com.banciyuan.bcywebview");
        add("faceu", "Faceu激萌", Destination.APP, "com.lemon.faceu");
        add("fgo", "FGO 日服", Destination.APP, "com.aniplex.fategrandorder,jp.delightworks.Fgo.player.AndroidPlugin");
        add("lovelivejp", "LL 日服", Destination.APP, "klb.android.lovelive,klb.android.GameEngine.GameEngineActivity");
        add("bihaihangxian", "碧蓝航线 日服", Destination.APP, "com.YoStarJP.AzurLane,com.manjuu.azurlane.PrePermissionActivity");
    }

    private static void add(String id, String label, Destination destination) {
        add(id, label, destination, "");
    }

    private static void add(String id, String label, Destination destination, String aliases) {
        CATALOG.put(id, new Preset(id, label, destination, aliases));
    }

    static Preset read(String id) {
        return CATALOG.get(id);
    }

    static Iterable<Preset> all() {
        return Collections.unmodifiableCollection(CATALOG.values());
    }

    private OldQuickMenuCatalog() {}
}
