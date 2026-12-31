package org.mimikko.launcher.companion;

import android.app.Activity;
import android.os.Bundle;
import android.widget.FrameLayout;

/** A standalone diagnostic owner. Not a Launcher, role page or ordinary APK entry point. */
public final class PlacementActivity extends Activity {
    FrameLayout host;
    LocalHomeGeometryPreview preview;
    @Override public void onCreate(Bundle ignored) {
        super.onCreate(ignored);
        host=new FrameLayout(this);
        setContentView(host);
    }
    void enter() {
        preview=new LocalHomeGeometryPreview(this);
        host.addView(preview,new FrameLayout.LayoutParams(-1,-1));
    }
    void leave() {
        host.removeView(preview);
        preview=null;
    }
}
