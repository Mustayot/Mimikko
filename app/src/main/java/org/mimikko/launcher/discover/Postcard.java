package org.mimikko.launcher.discover;

import android.content.Intent;

/** Only whitelisted local text, never a screenshot, URI, profile or event. */
final class Postcard {
    static Intent chooser(Catalog.Page selected) {
        Intent send = new Intent(Intent.ACTION_SEND).setType("text/plain")
                .putExtra(Intent.EXTRA_TEXT, selected.shareText());
        return Intent.createChooser(send, null);
    }
}
