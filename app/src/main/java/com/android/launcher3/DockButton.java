package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.view.View;
import android.widget.TextView;

/** Only the top image of the existing, rank-reserved All Apps button belongs to M150. */
final class DockButton implements View.OnAttachStateChangeListener,
        SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String TYPE = "settings_key_dock_bar";
    private static final String ART = "classic.drawer.images.v1";
    private final TextView button;
    private final int size;
    private final SharedPreferences prefs;

    static void bind(TextView button, int size) {
        button.addOnAttachStateChangeListener(new DockButton(button, size));
    }

    private DockButton(TextView button, int size) {
        this.button = button;
        this.size = size;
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

    static DockIcons artwork(SharedPreferences prefs) {
        try {
            return DockIcons.restore(prefs.getString(ART, null));
        } catch (ClassCastException invalid) {
            return null;
        }
    }

    static void save(SharedPreferences prefs, DockIcons images, DockIcons.Icon choice) {
        prefs.edit().putString(ART, images.encode()).putInt(TYPE, choice.type).apply();
    }

    static Bitmap decode(DockIcons images, DockIcons.Icon icon) {
        byte[] png = images.png(icon);
        return BitmapFactory.decodeByteArray(png, 0, png.length);
    }

    @Override public void onViewAttachedToWindow(View view) {
        prefs.registerOnSharedPreferenceChangeListener(this);
        refresh();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        prefs.unregisterOnSharedPreferenceChangeListener(this);
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences changed, String key) {
        if (button.isAttachedToWindow() && (TYPE.equals(key) || ART.equals(key))) refresh();
    }

    private void refresh() {
        DockIcons images = artwork(prefs);
        if (images == null) return;
        Bitmap bitmap = decode(images, selected(prefs));
        if (bitmap == null) return;
        BitmapDrawable icon = new BitmapDrawable(button.getResources(), bitmap);
        icon.setBounds(0, 0, size, size);
        button.setCompoundDrawables(null, icon, null, null);
    }
}
