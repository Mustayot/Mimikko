package com.android.launcher3;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

/** Recovered h6 tile presentation; callers retain all navigation and mutation ownership. */
final class ShortcutTileView extends FrameLayout {
    private final FrameLayout plate;
    private final ImageView image;
    private final TextView title;
    private final float density;
    private boolean labels;
    private boolean original;

    static ShortcutTileView obtain(View recycled, Context context) {
        return recycled instanceof ShortcutTileView ? (ShortcutTileView) recycled : new ShortcutTileView(context);
    }

    ShortcutTileView(Context context) {
        super(context);
        density = getResources().getDisplayMetrics().density;
        plate = new FrameLayout(context);
        plate.setClipToOutline(true);
        addView(plate, new LayoutParams(0, 0, Gravity.TOP | Gravity.START));
        image = new ImageView(context);
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        image.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        plate.addView(image, new LayoutParams(0, 0, Gravity.TOP | Gravity.CENTER_HORIZONTAL));
        title = new TextView(context);
        title.setTextSize(10);
        title.setGravity(Gravity.CENTER);
        title.setMaxLines(1);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setPaddingRelative(dp(5), 0, dp(5), dp(3));
        title.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        plate.addView(title, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM));
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
    }

    void bind(String presetId, CharSequence fallbackTitle, CharSequence accessibleName, Drawable fallbackIcon,
            boolean labels, boolean currentProfile) {
        ShortcutTileSpec.Style style = currentProfile ? ShortcutTileSpec.get(presetId) : null;
        this.labels = labels;
        Drawable art = style == null ? null : original(presetId);
        original = art != null;
        image.setImageDrawable(original ? art : fallbackIcon);
        String language = getResources().getConfiguration().getLocales().get(0).getLanguage();
        title.setText(ShortcutTileSpec.label(style, labels, "zh".equals(language), fallbackTitle));
        title.setTextColor(style == null ? 0xffffffff : style.labelColor);
        title.setVisibility(labels ? VISIBLE : GONE);
        setContentDescription(accessibleName);
        GradientDrawable fill = new GradientDrawable();
        fill.setColor(style == null ? 0xff404044 : style.color);
        fill.setCornerRadius(dp(ShortcutTileSpec.CORNER_DP));
        plate.setBackground(fill);
        requestLayout();
    }

    private Drawable original(String presetId) {
        if (!BuildConfig.DEBUG || !getResources().getBoolean(R.bool.shortcut_tile_original_art)) return null;
        int id = getResources().getIdentifier("classic_shortcut_" + presetId, "drawable",
                getContext().getPackageName());
        return id == 0 ? null : getContext().getDrawable(id);
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getMode(widthSpec) == MeasureSpec.UNSPECIFIED
                ? dp(ShortcutTileSpec.TILE_DP) : MeasureSpec.getSize(widthSpec);
        ShortcutTileSpec.Geometry cell = ShortcutTileSpec.geometry(width, density);
        LayoutParams box = (LayoutParams) plate.getLayoutParams();
        box.width = box.height = cell.plate;
        box.topMargin = cell.gap;
        box.setMarginStart((width - cell.tile) / 2);
        LayoutParams art = (LayoutParams) image.getLayoutParams();
        art.topMargin = ShortcutTileSpec.artInset(labels, original, density);
        if (original) {
            art.width = cell.plate;
            art.height = cell.plate - Math.min(cell.plate, art.topMargin);
        } else {
            int reserve = labels ? Math.min(cell.plate / 2, Math.max(dp(16), title.getLineHeight() + dp(3))) : 0;
            art.width = art.height = Math.min(cell.plate - reserve, dp(labels ? 36 : 40));
            art.topMargin = Math.max(0, (cell.plate - reserve - art.height) / 2);
        }
        super.onMeasure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(resolveSize(cell.height, heightSpec), MeasureSpec.EXACTLY));
    }

    private int dp(int value) { return Math.round(value * density); }
}
