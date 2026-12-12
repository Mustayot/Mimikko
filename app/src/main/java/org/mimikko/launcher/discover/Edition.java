package org.mimikko.launcher.discover;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;

import com.android.launcher3.R;

import org.mimikko.launcher.discover.Catalog.Item;
import org.mimikko.launcher.discover.Catalog.Page;

/** All text and art are newly authored for this offline edition. No URI or dynamic lookup. */
final class Edition {
    private final Context context;

    Edition(Context context) {
        this.context = context;
    }

    Catalog load() {
        return new Catalog(1,
                page(Item.HARBOR, R.string.discover_harbor, R.string.discover_harbor_body),
                page(Item.HILLS, R.string.discover_hills, R.string.discover_hills_body),
                page(Item.NOTICE, R.string.discover_notice, R.string.discover_notice_body),
                page(Item.NEWS, R.string.discover_news, R.string.discover_news_body),
                page(Item.PICK, R.string.discover_pick, R.string.discover_pick_body),
                page(Item.TIDE, R.string.discover_daily, R.string.discover_tide),
                page(Item.MIST, R.string.discover_daily, R.string.discover_mist),
                page(Item.WINGS, R.string.discover_daily, R.string.discover_wings),
                page(Item.ARCADE, R.string.discover_arcade, R.string.discover_arcade_body),
                page(Item.STARS, R.string.discover_game, R.string.discover_game_body),
                page(Item.GUIDE, R.string.discover_guide, R.string.discover_guide_body),
                page(Item.ABOUT, R.string.discover_about, R.string.discover_about_body),
                page(Item.DEFAULT_HOME, R.string.discover_default_home, R.string.discover_default_body));
    }

    private Page page(Item item, int title, int body) {
        return new Page(item, context.getString(title), context.getString(body),
                item.kind != Catalog.Kind.WALLPAPER || picture(item) != null);
    }

    Drawable picture(Item item) {
        try {
            if (item == Item.HARBOR) return context.getDrawable(R.drawable.discover_harbor);
            if (item == Item.HILLS) return context.getDrawable(R.drawable.discover_hills);
        } catch (Resources.NotFoundException missing) {
            // Keep unrelated pages and the platform wallpaper available.
        }
        return null;
    }
}
