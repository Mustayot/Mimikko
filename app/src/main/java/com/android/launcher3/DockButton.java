package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.TextView;

import java.io.IOException;
import java.io.InputStream;

/** Only the top image of the existing, rank-reserved All Apps button belongs to M150. */
final class DockButton implements View.OnAttachStateChangeListener,
        SharedPreferences.OnSharedPreferenceChangeListener, View.OnLayoutChangeListener {
    private static final String TYPE = "settings_key_dock_bar";
    private static final String ART = "classic.drawer.images.v1";
    private final TextView button;
    private final int requestedSize;
    private Drawable currentMark;
    private int drawnSize = -1;
    private final SharedPreferences prefs;

    static void bind(TextView button, int size) {
        button.addOnAttachStateChangeListener(new DockButton(button, size));
    }

    private DockButton(TextView button, int size) {
        this.button = button;
        this.requestedSize = size;
        prefs = preferences(button.getContext());
    }

    static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("drawer_icon", Context.MODE_PRIVATE);
    }

    static DockIcons.Icon selected(SharedPreferences prefs) {
        try {
            return DockIcons.Icon.from(prefs.getInt(TYPE, 0));
        } catch (ClassCastException invalid) {
            return DockIcons.Icon.DEFAULT;
        }
    }

    static DockIcons artwork(Context context, SharedPreferences prefs) {
        if (context.getResources().getBoolean(R.bool.launcher_settings_original_art)) {
            try (InputStream stream = context.getResources().openRawResource(R.raw.launcher_dock_icons)) {
                DockIcons bundled = DockIcons.fromBundle(stream);
                if (bundled != null) return bundled;
            } catch (Resources.NotFoundException | IOException unavailable) {
                // The verified local import remains independent of the comparison bundle.
            }
        }
        try {
            return DockIcons.restore(prefs.getString(ART, null));
        } catch (ClassCastException invalid) {
            return null;
        }
    }

    static void save(SharedPreferences prefs, DockIcons images, DockIcons.Icon choice) {
        SharedPreferences.Editor edit = prefs.edit().putInt(TYPE, choice.type);
        if (images != null) edit.putString(ART, images.encode());
        edit.apply();
    }

    /** Share the exact-art preference and the offline vector fallback between Home and the picker. */
    static Drawable mark(Context context, DockIcons images, DockIcons.Icon icon) {
        if (images != null) {
            byte[] png = images.png(icon);
            Bitmap bitmap = BitmapFactory.decodeByteArray(png, 0, png.length);
            if (bitmap != null) return new BitmapDrawable(context.getResources(), bitmap);
        }
        int fallback;
        switch (icon) {
            case ONE: fallback = R.drawable.launcher_dock_icon_1; break;
            case TWO: fallback = R.drawable.launcher_dock_icon_2; break;
            case THREE: fallback = R.drawable.launcher_dock_icon_4; break;
            default: fallback = R.drawable.launcher_dock_icon_0;
        }
        return context.getDrawable(fallback);
    }

    @Override public void onViewAttachedToWindow(View view) {
        prefs.registerOnSharedPreferenceChangeListener(this);
        button.addOnLayoutChangeListener(this);
        refresh();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        prefs.unregisterOnSharedPreferenceChangeListener(this);
        button.removeOnLayoutChangeListener(this);
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences changed, String key) {
        if (button.isAttachedToWindow() && (TYPE.equals(key) || ART.equals(key))) refresh();
    }

    @Override public void onLayoutChange(View view, int left, int top, int right, int bottom,
            int oldLeft, int oldTop, int oldRight, int oldBottom) {
        if (view == button && button.isAttachedToWindow()) fitMark(true);
    }

    private void refresh() {
        Context context = button.getContext();
        Drawable icon = mark(context, artwork(context, prefs), selected(prefs));
        if (icon == null) return;
        currentMark = icon;
        drawnSize = -1;
        fitMark(button.isLaidOut());
    }

    private void fitMark(boolean hasBounds) {
        if (currentMark == null) return;
        int size = requestedSize;
        if (hasBounds) {
            int width = button.getWidth() - button.getPaddingLeft() - button.getPaddingRight();
            int height = button.getHeight() - button.getPaddingTop() - button.getPaddingBottom();
            size = Math.max(0, Math.min(requestedSize, Math.min(width, height)));
        }
        if (drawnSize == size) return;
        drawnSize = size;
        currentMark.setBounds(0, 0, size, size);
        button.setCompoundDrawables(null, currentMark, null, null);
    }
}
