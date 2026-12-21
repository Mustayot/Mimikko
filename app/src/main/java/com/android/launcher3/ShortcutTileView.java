package com.android.launcher3;

import android.animation.AnimatorInflater;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.TextView;

import java.text.DateFormatSymbols;
import java.util.Calendar;
import java.util.Locale;

/** Recovered h6 tile presentation; callers retain all navigation and mutation ownership. */
final class ShortcutTileView extends FrameLayout {
    private final FrameLayout plate;
    private final ImageView image;
    private final TextView title;
    private final float density;
    private boolean labels;
    private boolean original;
    private boolean adding;
    private boolean wide;
    private ImageButton remove;

    static ShortcutTileView obtain(View recycled, Context context) {
        return recycled instanceof ShortcutTileView ? (ShortcutTileView) recycled : new ShortcutTileView(context);
    }

    ShortcutTileView(Context context) {
        super(context);
        density = getResources().getDisplayMetrics().density;
        plate = new FrameLayout(context);
        plate.setClipToOutline(true);
        // Inner press alpha never overwrites the outer menu transition.
        plate.setDuplicateParentStateEnabled(true);
        plate.setStateListAnimator(AnimatorInflater.loadStateListAnimator(context, R.animator.shortcut_tile_press));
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
        wide = ShortcutPresets.span(presetId) == 2;
        adding = "add".equals(presetId);
        Locale locale = getResources().getConfiguration().getLocales().get(0);
        Drawable art;
        if (ShortcutPresets.TODAY.equals(presetId)) {
            Calendar local = Calendar.getInstance();
            int cover = ShortcutTileSpec.todayCover(local);
            art = original(presetId + "_" + cover);
            String weekday = DateFormatSymbols.getInstance(locale).getShortWeekdays()[cover + Calendar.SUNDAY];
            title.setText(fallbackTitle + " · " + weekday);
        } else if (wide) {
            // Broadcast has a fixed cover in L3, not a weekday carousel. Use no imported art.
            art = null;
            title.setText(fallbackTitle);
        } else {
            art = style == null && !adding ? null : original(presetId);
            title.setText(ShortcutTileSpec.label(style, labels, "zh".equals(locale.getLanguage()), fallbackTitle));
        }
        original = art != null;
        this.labels = wide ? !original : labels;
        image.setImageDrawable(original ? art : fallbackIcon);
        title.setTextColor(style == null ? 0xffffffff : style.labelColor);
        title.setVisibility(this.labels ? VISIBLE : GONE);
        setContentDescription(accessibleName);
        GradientDrawable fill = new GradientDrawable();
        fill.setColor(wide && original ? 0 : adding ? 0x34ffffff : style == null ? 0xff404044 : style.color);
        fill.setCornerRadius(dp(ShortcutTileSpec.CORNER_DP));
        plate.setBackground(fill);
        requestLayout();
    }

    void setEditorRemoval(CharSequence description, Runnable action) {
        if (remove == null && action != null) {
            remove = new ImageButton(getContext());
            remove.setPadding(dp(5), dp(5), dp(5), dp(5));
            remove.setScaleType(ImageView.ScaleType.FIT_CENTER);
            android.util.TypedValue selector = new android.util.TypedValue();
            if (getContext().getTheme().resolveAttribute(
                    android.R.attr.selectableItemBackgroundBorderless, selector, true)) {
                remove.setBackgroundResource(selector.resourceId);
            }
            Drawable art = original("remove");
            remove.setImageDrawable(art == null
                    ? getContext().getDrawable(android.R.drawable.ic_menu_close_clear_cancel) : art);
            addView(remove, new LayoutParams(dp(26), dp(26), Gravity.TOP | Gravity.END));
        }
        if (remove == null) return;
        // A recycled tile must not deliver a queued click or released pressed state to its new item.
        remove.cancelPendingInputEvents();
        remove.setPressed(false);
        remove.setContentDescription(description);
        remove.setVisibility(action == null ? GONE : VISIBLE);
        remove.setEnabled(action != null);
        remove.setOnClickListener(action == null ? null : view -> action.run());
    }

    boolean hitsEditorRemoval(float x, float y) {
        return remove != null && remove.getVisibility() == VISIBLE && remove.isEnabled()
                && x >= remove.getLeft() && x < remove.getRight()
                && y >= remove.getTop() && y < remove.getBottom();
    }

    private Drawable original(String presetId) {
        if (!BuildConfig.DEBUG || !getResources().getBoolean(R.bool.shortcut_tile_original_art)) return null;
        int id = getResources().getIdentifier("classic_shortcut_" + presetId, "drawable",
                getContext().getPackageName());
        return id == 0 ? null : getContext().getDrawable(id);
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getMode(widthSpec) == MeasureSpec.UNSPECIFIED
                ? dp(wide ? ShortcutTileSpec.WIDE_TILE_DP : ShortcutTileSpec.TILE_DP)
                : MeasureSpec.getSize(widthSpec);
        ShortcutTileSpec.Geometry cell = ShortcutTileSpec.geometry(wide ? width / 2 : width, density);
        int tileWidth = wide ? Math.min(width, dp(ShortcutTileSpec.WIDE_TILE_DP)) : cell.tile;
        int plateWidth = Math.max(0, tileWidth - cell.gap);
        LayoutParams box = (LayoutParams) plate.getLayoutParams();
        box.width = plateWidth;
        box.height = cell.plate;
        box.topMargin = cell.gap;
        box.setMarginStart((width - tileWidth) / 2);
        if (remove != null) {
            ((LayoutParams) remove.getLayoutParams()).setMarginEnd((width - tileWidth) / 2);
        }
        LayoutParams art = (LayoutParams) image.getLayoutParams();
        art.topMargin = ShortcutTileSpec.artInset(labels, original, density);
        if (adding) {
            art.topMargin = Math.min(dp(15), cell.plate / 4);
            art.width = art.height = cell.plate - 2 * art.topMargin;
        } else if (original) {
            if (wide) art.topMargin = 0;
            art.width = plateWidth;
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
