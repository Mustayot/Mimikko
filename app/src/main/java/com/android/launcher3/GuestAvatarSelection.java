package com.android.launcher3;

import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;

import java.util.Locale;

/** One user-picked still, no persistable grant and no document writes. */
final class GuestAvatarSelection {
    private GuestAvatarSelection() { }

    static Intent pick() {
        return new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                .setType("image/*").putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
    }

    static Uri read(Intent receipt, String ownPackage) {
        if (receipt == null || (receipt.getFlags() & Intent.FLAG_GRANT_READ_URI_PERMISSION) == 0) return null;
        Uri chosen = receipt.getData();
        ClipData clip = receipt.getClipData();
        if (clip != null) {
            if (clip.getItemCount() != 1) return null;
            Uri item = clip.getItemAt(0).getUri();
            if (item == null || (chosen != null && !chosen.equals(item))) return null;
            chosen = item;
        }
        if (chosen == null || chosen.toString().length() > 2048 || !"content".equals(chosen.getScheme())
                || chosen.getEncodedQuery() != null || chosen.getEncodedFragment() != null) return null;
        String authority = chosen.getEncodedAuthority();
        if (authority == null || !authority.matches("[A-Za-z0-9._-]+")) return null;
        String name = authority.toLowerCase(Locale.ROOT), own = ownPackage.toLowerCase(Locale.ROOT);
        return name.equals(own) || name.startsWith(own + ".") ? null : chosen;
    }
}
