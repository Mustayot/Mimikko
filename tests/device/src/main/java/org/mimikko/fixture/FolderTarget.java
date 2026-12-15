package org.mimikko.fixture;

import android.app.Activity;
import android.os.Bundle;
import android.widget.TextView;

/** Static offline destinations for the ordinary folder-child launch and Home return. */
abstract class FolderTarget extends Activity {
    abstract String marker();

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        TextView title = new TextView(this);
        title.setText(marker());
        Target.panel(this).addView(title);
    }
}
