package com.android.launcher3;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;

import java.util.function.Consumer;

/** The fixed public destination of the explicit New-menu Broadcast action. */
final class ShortcutBroadcast {
    private static final String PROFILE = "https://space.bilibili.com/846318";
    private static final String CLIENT = "tv.danmaku.bili";

    private ShortcutBroadcast() {}

    static boolean open(Consumer<Intent> start) {
        Intent web = new Intent(Intent.ACTION_VIEW, Uri.parse(PROFILE))
                .addCategory(Intent.CATEGORY_BROWSABLE);
        try {
            start.accept(new Intent(web).setPackage(CLIENT));
            return true;
        } catch (ActivityNotFoundException unavailable) {
            // The original route supports opening the same page without the Bilibili client.
            try {
                start.accept(web);
                return true;
            } catch (ActivityNotFoundException | SecurityException noWebHandler) {
                return false;
            }
        } catch (SecurityException denied) {
            // A denial is not permission to use another dispatch path.
            return false;
        }
    }
}
