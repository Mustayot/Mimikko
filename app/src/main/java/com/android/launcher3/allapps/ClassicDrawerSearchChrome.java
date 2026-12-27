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
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;

import com.android.launcher3.R;
import com.android.launcher3.allapps.search.AppsSearchContainerLayout;

/** Source-backed P4 foreground on the existing All Apps input in both build profiles. */
final class ClassicDrawerSearchChrome {
    private ClassicDrawerSearchChrome() {}

    static void bind(View header) {
        if (!(header instanceof AppsSearchContainerLayout)
                || !(header.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) return;
        View input = header.findViewById(R.id.search_box_input);
        if (!(input instanceof EditText) || input.getParent() != header) return;
        EditText field = (EditText) input;
        ViewGroup.LayoutParams params = field.getLayoutParams();
        if (params == null) return;

        boolean original = header.getResources().getBoolean(R.bool.local_drawer_search_art);
        Drawable mark = field.getContext().getDrawable(original
                ? R.drawable.classic_drawer_search_mark : R.drawable.drawer_search_mark);
        Drawable box = field.getContext().getDrawable(R.drawable.classic_drawer_search_box);
        if (mark == null || box == null) return;
        if (!original) mark.mutate().setTintList(field.getTextColors());

        if (original) {
            // j9 measures vf independently of x9. Each dimension rounds separately.
            int inset = dp(field, 8);
            int size = dp(field, 20);
            FrameLayout.LayoutParams margins = (FrameLayout.LayoutParams) params;
            margins.setMarginStart(inset + size + inset);
            margins.setMarginEnd(inset + dp(field, 5));
            field.setBackground(box);
            field.setPaddingRelative(inset, 0, 0, 0);
            ImageView leading = new ImageView(field.getContext());
            leading.setId(R.id.drawer_search_leading);
            leading.setBackground(mark);
            FrameLayout.LayoutParams icon = new FrameLayout.LayoutParams(
                    size, size, Gravity.START | Gravity.CENTER_VERTICAL);
            icon.setMarginStart(inset);
            ((AppsSearchContainerLayout) header).addView(leading, 0, icon);
        } else {
            LayerDrawable foreground = new LayerDrawable(new Drawable[]{mark, box});
            foreground.setPaddingMode(LayerDrawable.PADDING_MODE_STACK);
            foreground.setLayerGravity(0, Gravity.START | Gravity.CENTER_VERTICAL);
            foreground.setLayerSize(0, dp(field, 20), dp(field, 20));
            foreground.setLayerInsetRelative(0, dp(field, 8), 0, 0, 0);
            foreground.setLayerGravity(1, Gravity.FILL);
            foreground.setLayerInsetRelative(1, dp(field, 36), 0, dp(field, 5), 0);
            field.setBackground(foreground);
            field.setPaddingRelative(dp(field, 44), 0, dp(field, 10), 0);
        }
        field.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        field.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        field.setHint(R.string.classic_drawer_search_hint);
        field.setImeOptions((field.getImeOptions() & ~EditorInfo.IME_MASK_ACTION)
                | EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        if (original) {
            field.setTextColor(Color.WHITE);
            field.setHintTextColor(0x99ffffff);
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                field.setTextCursorDrawable(R.drawable.classic_drawer_search_cursor);
            }
            header.setBackgroundColor(0x33000000);
        }

        Paint.FontMetricsInt metrics = field.getPaint().getFontMetricsInt();
        params.height = Math.max(dp(field, 30), metrics.bottom - metrics.top + dp(field, 4));
        field.setLayoutParams(params);
        AppsSearchContainerLayout row = (AppsSearchContainerLayout) header;
        if (original) row.useClassicSearchRow(params.height, dp(field, 8), dp(field, 30));
        else row.useClassicSearchRow(params.height, dp(field, 8), dp(field, 48));
    }

    private static int dp(View view, int value) {
        return Math.round(value * view.getResources().getDisplayMetrics().density);
    }
}
