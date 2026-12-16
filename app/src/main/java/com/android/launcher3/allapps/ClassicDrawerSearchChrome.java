package com.android.launcher3.allapps;

import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Build;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;

import com.android.launcher3.R;
import com.android.launcher3.allapps.search.AppsSearchContainerLayout;

/** Original ordinary-search foreground, on the existing All Apps search field. */
final class ClassicDrawerSearchChrome {
    private ClassicDrawerSearchChrome() {}

    static void bind(View header) {
        if (header == null || !header.getResources().getBoolean(R.bool.local_drawer_search_art)) {
            return;
        }

        View input = header.findViewById(R.id.search_box_input);
        if (!(input instanceof EditText)) return;
        EditText field = (EditText) input;

        Drawable mark = field.getContext().getDrawable(R.drawable.classic_drawer_search_mark);
        Drawable box = field.getContext().getDrawable(R.drawable.classic_drawer_search_box);
        if (mark == null || box == null) return;

        // Keep Launcher3's one real input and its controller. Draw j9's 20dp leading icon
        // outside the box, with the same relative spacing for a right-to-left layout.
        LayerDrawable foreground = new LayerDrawable(new Drawable[]{mark, box});
        foreground.setPaddingMode(LayerDrawable.PADDING_MODE_STACK);
        foreground.setLayerGravity(0, Gravity.START | Gravity.CENTER_VERTICAL);
        foreground.setLayerSize(0, dp(field, 20), dp(field, 20));
        foreground.setLayerInsetRelative(0, dp(field, 8), 0, 0, 0);
        foreground.setLayerGravity(1, Gravity.FILL);
        foreground.setLayerInsetRelative(1, dp(field, 36), 0, dp(field, 5), 0);
        field.setBackground(foreground);
        field.setPaddingRelative(dp(field, 44), 0, dp(field, 10), 0);
        field.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        field.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        field.setTextColor(Color.WHITE);
        field.setHintTextColor(0x99ffffff);
        field.setHint(R.string.classic_drawer_search_hint);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            field.setTextCursorDrawable(R.drawable.classic_drawer_search_cursor);
        }

        ViewGroup.LayoutParams params = field.getLayoutParams();
        if (params != null) {
            Paint.FontMetricsInt metrics = field.getPaint().getFontMetricsInt();
            params.height = Math.max(dp(field, 30), metrics.bottom - metrics.top + dp(field, 4));
            field.setLayoutParams(params);
            if (header instanceof AppsSearchContainerLayout && field.getParent() == header
                    && header.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
                ((AppsSearchContainerLayout) header).useClassicSearchRow(
                        params.height, dp(field, 8), dp(field, 48));
            }
        }

        header.setBackgroundColor(0x33000000);
    }

    private static int dp(View view, int value) {
        return Math.round(value * view.getResources().getDisplayMetrics().density);
    }
}
