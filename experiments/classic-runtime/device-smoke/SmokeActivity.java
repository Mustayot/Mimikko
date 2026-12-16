package org.mimikko.launcher.companion;

import android.app.Activity;
import android.os.Bundle;
import android.widget.FrameLayout;

/** No launcher role, network permission, external storage or user data. */
public final class SmokeActivity extends Activity {
    FrameLayout frame;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        frame = new FrameLayout(this);
        setContentView(frame);
    }
}
