package com.android.launcher3;

import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Only the URI list the human explicitly returned from the system picker. */
final class PhotoReviewSelection {
    static final int LIMIT = 8;

    private PhotoReviewSelection() {}

    static List<Uri> read(Intent result) {
        if (result == null) throw new IllegalArgumentException("Missing selection");
        List<Uri> ordered = new ArrayList<>();
        ClipData clip = result.getClipData();
        Uri single = result.getData();
        if (clip == null) {
            add(ordered, single);
        } else {
            int count = clip.getItemCount();
            if (count < 1 || count > LIMIT) throw new IllegalArgumentException("Selection size");
            for (int i = 0; i < count; i++) add(ordered, clip.getItemAt(i).getUri());
            if (single != null && !ordered.contains(single)) {
                throw new IllegalArgumentException("Inconsistent selection");
            }
        }
        return Collections.unmodifiableList(ordered);
    }

    private static void add(List<Uri> ordered, Uri uri) {
        if (!DesktopTools.external(uri)) throw new IllegalArgumentException("Invalid selection");
        if (!ordered.contains(uri)) ordered.add(uri);
    }
}
