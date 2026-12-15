package com.android.launcher3.allapps.search;

import android.content.Context;
import android.content.res.AssetManager;

import com.android.launcher3.R;

import java.io.IOException;
import java.io.InputStream;
import java.util.function.Function;

/** App-scoped access to the one generated local Classic asset. No activity or catalog is retained. */
public final class ClassicDrawerPinyin {
    private static final String PATH = "p4_original/pinyin.mpy";
    private static AssetManager assets;
    private static OriginalPinyinTable table;
    private static boolean attempted;

    private ClassicDrawerPinyin() {}

    public static synchronized void configure(Context context) {
        if (assets == null && context.getResources().getBoolean(R.bool.drawer_classic_pinyin_source)) {
            assets = context.getApplicationContext().getAssets();
        }
    }

    static synchronized boolean configured() {
        return assets != null;
    }

    static synchronized Function<String, String> open() {
        if (assets == null) return null;
        if (!attempted) {
            attempted = true;
            try (InputStream source = assets.open(PATH)) {
                table = OriginalPinyinTable.read(source);
            } catch (IOException | SecurityException unqualified) {
                // Missing or changed local input does not block written-title search.
            }
        }
        return table == null ? null : table::romanize;
    }
}
