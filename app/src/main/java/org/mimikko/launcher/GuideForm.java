package org.mimikko.launcher;

import android.content.Context;
import android.graphics.Color;
import android.os.Build;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** L3 et/es/ex/ey/eu: center the control, not the combined title and control. */
final class GuideForm extends LinearLayout {
    private final View title;
    private final View control;
    private final boolean alignRule;

    GuideForm(Context context, int label, int detail, View control, int gap, boolean alignRule,
              int touchInset) {
        super(context);
        setOrientation(VERTICAL);
        this.control = control;
        this.alignRule = alignRule;
        title = heading(context, label, detail, 14);
        addView(title, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT));
        // ex constrains the editor independently of the background's 392 x 88 dp intrinsic size.
        boolean fixedEditor = control instanceof android.widget.EditText
                && context.getResources().getBoolean(R.bool.shell_original_scene);
        LayoutParams params = fixedEditor
                ? new LayoutParams(dp(context, GuideSurfaceGeometry.CONTROL_DP), dp(context, 25))
                : new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        params.topMargin = Math.max(0, dp(context, gap) - touchInset);
        addView(control, params);
    }

    @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        int width = right - left;
        int gap = ((LayoutParams) control.getLayoutParams()).topMargin;
        // ConstraintLayout centers with half-up rounding. The fallback uses integer division.
        int bias = getResources().getBoolean(R.bool.shell_original_scene) ? 1 : 0;
        int x = (width + bias - control.getMeasuredWidth()) / 2;
        int y = controlTop(bottom - top + bias, control.getMeasuredHeight(), title.getMeasuredHeight(), gap);
        // In eu the rule starts at the panel edge; in the other forms the text does.
        int tx = titleLeft(width, title.getMeasuredWidth(), x, alignRule ? 0 : dp(getContext(), 6));
        int ty = y - gap - title.getMeasuredHeight();
        title.layout(tx, ty, tx + title.getMeasuredWidth(), y - gap);
        control.layout(x, y, x + control.getMeasuredWidth(), y + control.getMeasuredHeight());
    }

    static int controlTop(int height, int controlHeight, int titleHeight, int gap) {
        return Math.max(titleHeight + gap, (height - controlHeight) / 2);
    }

    static int titleLeft(int width, int titleWidth, int controlLeft, int indent) {
        return Math.max(0, Math.min(width - titleWidth, controlLeft - indent));
    }

    static LinearLayout heading(Context context, int label, int detail, int ruleHeight) {
        LinearLayout lines = new LinearLayout(context);
        lines.setOrientation(VERTICAL);
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        View rule = new View(context);
        rule.setBackgroundColor(Color.WHITE);
        row.addView(rule, dp(context, 1), dp(context, ruleHeight));
        TextView first = title(context, label);
        LayoutParams titleParams = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        titleParams.setMarginStart(dp(context, 5));
        row.addView(first, titleParams);
        lines.addView(row);
        if (detail != 0) {
            LayoutParams params = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            params.setMarginStart(dp(context, 6));
            params.topMargin = dp(context, 1.5f);
            lines.addView(title(context, detail), params);
        }
        return lines;
    }

    static TextView title(Context context, int label) {
        TextView text = new TextView(context);
        text.setText(label);
        textMetrics(text);
        text.setTextColor(Color.WHITE);
        text.setShadowLayer(10f, 0f, 0f, Color.WHITE);
        return text;
    }

    // dt is a rounded dimension in the classic layouts. Preserve pre-P line metrics.
    static void textMetrics(TextView text) {
        text.setTextSize(TypedValue.COMPLEX_UNIT_PX,
                text.getResources().getDimensionPixelSize(R.dimen.guide_form_text));
        if (Build.VERSION.SDK_INT >= 28) text.setFallbackLineSpacing(false);
    }

    static int dp(Context context, float value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }
}
