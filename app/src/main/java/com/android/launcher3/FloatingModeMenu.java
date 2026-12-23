package com.android.launcher3;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;

import java.util.EnumMap;
import java.util.function.BiConsumer;

/** M266 mode selection in a normal Home-owned dialog, not a system overlay. */
final class FloatingModeMenu extends FrameLayout {
    private final EnumMap<FloatingProxyMode, Button> tiles = new EnumMap<>(FloatingProxyMode.class);
    private final int side;
    private final FloatingProxyMode current;
    private BiConsumer<View, FloatingProxyMode> choice;

    FloatingModeMenu(Context context, int width, int height, int tint, FloatingProxyMode current) {
        super(context);
        this.current = current;
        float density = getResources().getDisplayMetrics().density;
        side = outerSide(width, height);
        int rim = Math.min(dp(10), Math.max(0, (side - dp(48)) / 2));
        int inner = Math.max(1, side - 2 * rim);
        int columns = inner >= dp(96) ? 2 : 1;
        int cell = inner / columns;

        GradientDrawable edge = new GradientDrawable();
        edge.setColor(Color.TRANSPARENT);
        edge.setCornerRadius(17 * density);
        edge.setStroke(dp(4), 0x33000000 | (tint & 0xffffff));
        setBackground(edge);
        setPadding(rim, rim, rim, rim);

        ScrollView scroll = new ScrollView(context);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setOverScrollMode(OVER_SCROLL_NEVER);
        // Keep the tint recognizable without letting a light local tint obscure white captions.
        int rgb = (tint & 0xfefefe) >>> 1;
        GradientDrawable surface = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{0xcc000000 | rgb, 0x7f000000 | rgb});
        surface.setCornerRadius(12 * density);
        scroll.setBackground(surface);
        addView(scroll, new FrameLayout.LayoutParams(-1, -1));

        LinearLayout grid = column(context);
        scroll.addView(grid, new ScrollView.LayoutParams(-1, -2));
        LinearLayout row = null;
        FloatingProxyMode[] modes = FloatingProxyMode.values();
        for (int i = 0; i < modes.length; i++) {
            if (i % columns == 0) {
                row = new LinearLayout(context);
                grid.addView(row, new LinearLayout.LayoutParams(-1, -2));
            }
            FloatingProxyMode mode = modes[i];
            Button tile = new Button(context, null, android.R.attr.borderlessButtonStyle);
            tile.setAllCaps(false);
            tile.setText(label(mode));
            tile.setTextSize(14);
            tile.setTextColor(Color.WHITE);
            tile.setGravity(Gravity.CENTER);
            tile.setMinHeight(Math.max(dp(48), cell));
            tile.setSelected(mode == current);
            int padding = Math.min(dp(6), Math.max(0, (cell - dp(48)) / 2));
            tile.setPadding(padding, padding, padding, padding);
            Drawable mark = context.getDrawable(glyph(mode));
            if (mark != null) {
                int icon = Math.max(1, Math.min(dp(60), cell - 2 * padding));
                mark.setBounds(0, 0, icon, icon);
                tile.setCompoundDrawablesRelative(null, mark, null, null);
                tile.setCompoundDrawablePadding(dp(6));
            }
            tile.setOnClickListener(view -> {
                if (choice != null && owns(view, mode)) choice.accept(view, mode);
            });
            tiles.put(mode, tile);
            row.addView(tile, new LinearLayout.LayoutParams(0, -2, 1));
        }
        if (modes.length % columns != 0) {
            // Keep the third tile on one half of its row; the omitted mode is not an action.
            row.addView(new View(context), new LinearLayout.LayoutParams(0, 0, 1));
        }
    }

    private static LinearLayout column(Context context) {
        LinearLayout result = new LinearLayout(context);
        result.setOrientation(LinearLayout.VERTICAL);
        return result;
    }

    static int outerSide(int width, int height) {
        return Math.max(1, (int) (Math.min(width, height) * .7f));
    }

    void setOnChoice(BiConsumer<View, FloatingProxyMode> selected) {
        choice = selected;
    }

    boolean owns(View tile, FloatingProxyMode mode) {
        return tile != null && tile == tiles.get(mode) && isAttachedToWindow() && isShown()
                && hasWindowFocus() && tile.isAttachedToWindow() && tile.isShown()
                && tile.hasWindowFocus();
    }

    void fit(Dialog dialog) {
        Window window = dialog.getWindow();
        if (window == null) return;
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.setGravity(Gravity.CENTER);
        window.setLayout(side, side);
        Button selected = tiles.get(current);
        if (selected != null && !isInTouchMode()) selected.requestFocus();
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private static int label(FloatingProxyMode mode) {
        switch (mode) {
            case SERVANT: return R.string.floating_proxy_assistant;
            case MUTE: return R.string.floating_proxy_mute;
            case MEMORY: return R.string.floating_proxy_memory;
            default: throw new AssertionError(mode);
        }
    }

    private static int glyph(FloatingProxyMode mode) {
        switch (mode) {
            case SERVANT: return R.drawable.floating_mode_assistant;
            case MUTE: return R.drawable.floating_mode_voice;
            case MEMORY: return R.drawable.floating_mode_memory;
            default: throw new AssertionError(mode);
        }
    }
}
