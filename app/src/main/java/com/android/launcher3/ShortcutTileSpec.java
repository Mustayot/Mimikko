package com.android.launcher3;

import java.util.Calendar;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/** L3 h6 geometry and the public labels/colors of existing unit-span presets. */
final class ShortcutTileSpec {
    static final int TILE_DP = 72, WIDE_TILE_DP = 149, INSET_DP = 5, CORNER_DP = 10;
    private static final Map<String, Style> STYLES = styles();

    static final class Geometry {
        final int tile, plate, gap, height;
        Geometry(int tile, int plate, int gap, int height) {
            this.tile = tile;
            this.plate = plate;
            this.gap = gap;
            this.height = height;
        }
    }

    static final class Style {
        final String zh;
        final int color, labelColor;
        Style(String zh, int color, boolean darkLabel) {
            this.zh = zh;
            this.color = color;
            labelColor = darkLabel ? 0xff333333 : 0xffffffff;
        }
    }

    private ShortcutTileSpec() {}

    static Geometry geometry(int columnWidth, float density) {
        int tile = Math.min(columnWidth, Math.round(TILE_DP * density));
        int gap = Math.min(tile, Math.round(INSET_DP * density));
        return new Geometry(tile, tile - gap, gap, Math.max(tile, Math.round(48 * density)));
    }

    static int todayCover(Calendar local) {
        return local.get(Calendar.DAY_OF_WEEK) - Calendar.SUNDAY;
    }

    static int artInset(boolean labels, boolean original, float density) {
        return !labels && original ? Math.round(11 * density) : 0;
    }

    static Style get(String id) { return STYLES.get(id); }

    static CharSequence label(Style style, boolean visible, boolean chinese, CharSequence fallback) {
        return !visible ? null : (style != null && chinese ? style.zh : fallback);
    }

    private static void put(Map<String, Style> tiles, String id, String zh, int color, boolean darkLabel) {
        if (tiles.put(id, new Style(zh, color, darkLabel)) != null) throw new AssertionError(id);
    }

    private static Map<String, Style> styles() {
        Map<String, Style> tiles = new LinkedHashMap<>();
        put(tiles, "wallpaper", "兽耳壁纸", 0xfff7657c, false);
        put(tiles, "schedule", "兽耳执勤表", 0xff61bafa, false);
        put(tiles, "bangumi", "兽耳番剧", 0xff61bafa, false);
        put(tiles, "eyeshield", "护眼模式", 0xff3c3b7a, false);
        put(tiles, "qq", "QQ", 0xfffafafa, true);
        put(tiles, "bilibili", "哔哩哔哩", 0xfff08198, false);
        put(tiles, "system_settings", "系统设置", 0xffff9800, false);
        put(tiles, "wangyi_music", "网易云音乐", 0xfff44336, false);
        put(tiles, "taobao", "淘宝", 0xffff7043, false);
        put(tiles, "weibo", "微博", 0xffffffff, true);
        put(tiles, "weixin", "微信", 0xff0cc05a, false);
        put(tiles, "b612", "B612", 0xff52cbc8, false);
        put(tiles, "shouer_settings", "桌面设置", 0xff4a90e2, false);
        put(tiles, "my_servant", "我的助手", 0xfff7657c, false);
        put(tiles, "baidu", "百度", 0xffffffff, true);
        put(tiles, "baidu_map", "百度地图", 0xffffffff, true);
        put(tiles, "bengsan", "崩坏三", 0xffff9800, false);
        put(tiles, "eleme", "饿了么", 0xff2e87f8, false);
        put(tiles, "fatego", "Fate Go", 0xff2e87f8, false);
        put(tiles, "jianr", "战舰少女R", 0xff61bafa, false);
        put(tiles, "kugou", "酷狗", 0xff338dfe, false);
        put(tiles, "lovelive", "Love Live", 0xffffffff, true);
        put(tiles, "meituan", "美团", 0xff52cbc8, false);
        put(tiles, "nuannuan", "暖暖环游世界", 0xffff8b8b, false);
        put(tiles, "pixiv", "Pixiv", 0xff039be5, false);
        put(tiles, "aiqiyi", "爱奇艺", 0xff73d20b, false);
        put(tiles, "qq_lite", "QQ轻聊版", 0xff61bafa, false);
        put(tiles, "tim", "Tim", 0xff2e87f8, false);
        put(tiles, "qq_music", "QQ音乐", 0xffffffff, true);
        put(tiles, "tieba", "贴吧", 0xff1e88e5, false);
        put(tiles, "uyaoqi", "有妖气", 0xff7ed321, false);
        put(tiles, "wangzhe", "王者荣耀", 0xffdcce64, false);
        put(tiles, "yinyang", "阴阳师", 0xff382d67, false);
        put(tiles, "zhifubao", "支付宝", 0xff1e88e5, false);
        put(tiles, "mtxx", "美图秀秀", 0xffff3c8e, false);
        put(tiles, "bilanhangxian", "碧蓝航线", 0xff61bafa, false);
        put(tiles, "banciyuan", "半次元", 0xffffffff, true);
        put(tiles, "faceu", "Faceu激萌", 0xff52cbc8, false);
        put(tiles, "fatego_jp", "FGO 日服", 0xff2e87f8, false);
        put(tiles, "lovelive_jp", "LL 日服", 0xfff7657c, false);
        put(tiles, "bihaihangxian_jp", "碧蓝航线 日服", 0xff61bafa, false);
        put(tiles, "gaode_map", "高德地图", 0xffffffff, true);
        put(tiles, "didi", "滴滴出行", 0xffffffff, true);
        put(tiles, "xctrip", "携程旅行", 0xffffffff, true);
        put(tiles, "jingdong", "京东", 0xffe53935, false);
        put(tiles, "qq_sage", "QQ安全中心", 0xffffffff, true);
        put(tiles, "xianyu", "闲鱼", 0xffffd532, false);
        put(tiles, "zhihu", "知乎", 0xff1e88e5, false);
        put(tiles, "toutiao", "今日头条", 0xffffffff, true);
        put(tiles, "dzdp", "大众点评", 0xffffffff, true);
        put(tiles, "qq_news", "腾讯新闻", 0xffffffff, true);
        put(tiles, "douyin", "抖音", 0xff000000, false);
        put(tiles, "dwrg", "第五人格", 0xff000000, false);
        put(tiles, "cjzc", "刺激战场", 0xff000000, false);
        put(tiles, "blbl_comics", "哔哩哔哩漫画", 0xffffd532, false);
        put(tiles, "kuaishou", "快手", 0xffffa717, false);
        put(tiles, "shansong", "闪送", 0xffffffff, true);
        put(tiles, "kkmh", "快看漫画", 0xffffd532, false);
        put(tiles, "wangyi_dict", "有道词典", 0xfff44336, false);
        put(tiles, "mt_waimai", "美团外卖", 0xffffffff, true);
        return Collections.unmodifiableMap(tiles);
    }
}
