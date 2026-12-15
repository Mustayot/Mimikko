package org.mimikko.launcher;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.TextView;

/** The P9 guest label rereads the committed launcher name on return and on reattachment. */
public final class ServiceIdentityLabel extends TextView {
    public ServiceIdentityLabel(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        refresh();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused && isAttachedToWindow()) refresh();
    }

    private void refresh() {
        setText(LocalMineActivity.serviceLabel(getContext()));
    }
}
