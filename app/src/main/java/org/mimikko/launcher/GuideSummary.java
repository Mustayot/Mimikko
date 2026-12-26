package org.mimikko.launcher;

import android.content.Context;
import android.graphics.Color;
import android.text.Layout;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** M143.6 confirmation panel, with an untruncated layout for larger text and narrow windows. */
final class GuideSummary extends LinearLayout {
    private final int referenceWidth;
    private final int columnGap;

    GuideSummary(Context context) {
        super(context);
        setOrientation(VERTICAL);
        referenceWidth = GuideForm.dp(context, 220);
        columnGap = GuideForm.dp(context, 20);
        int vertical = GuideForm.dp(context, 17);
        setPaddingRelative(GuideForm.dp(context, 10), vertical, 0, vertical);
        setBackground(context.getResources().getBoolean(R.bool.shell_original_scene)
                ? context.getDrawable(R.drawable.guide_summary_surface)
                : new GuideSurface(GuideSurface.Kind.SUMMARY));
    }

    void addRow(int label, String value) {
        LayoutParams params = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        if (getChildCount() != 0) params.topMargin = GuideForm.dp(getContext(), 10);
        addView(new Row(getContext(), label, value), params);
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int mode = MeasureSpec.getMode(widthSpec);
        int available = mode == MeasureSpec.UNSPECIFIED ? referenceWidth : MeasureSpec.getSize(widthSpec);
        boolean columns = fitsReferenceWidth(available, referenceWidth,
                getResources().getConfiguration().fontScale)
                && (mode != MeasureSpec.EXACTLY || available == referenceWidth);
        int textWidth = referenceWidth - getPaddingStart() - getPaddingEnd() - columnGap;
        for (int i = 0; columns && i < getChildCount(); i++) {
            columns = ((Row) getChildAt(i)).fits(textWidth);
        }
        for (int i = 0; i < getChildCount(); i++) ((Row) getChildAt(i)).setColumns(columns);
        int width = columns ? referenceWidth : available;
        super.onMeasure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY), heightSpec);
    }

    static boolean fitsReferenceWidth(int available, int reference, float fontScale) {
        return available >= reference && fontScale <= 1f;
    }

    // LinearLayout assigns the first weight's truncated share, then the remainder.
    static boolean fitsColumns(int textWidth, float keyWidth, float valueWidth) {
        int keySpace = textWidth / 3;
        return textWidth > 0 && keyWidth <= keySpace && valueWidth <= textWidth - keySpace;
    }

    private final class Row extends LinearLayout {
        private final TextView key;
        private final TextView result;
        private boolean inColumns;

        Row(Context context, int label, String value) {
            super(context);
            setOrientation(VERTICAL);
            setGravity(Gravity.CENTER_VERTICAL);
            key = text(context);
            key.setText(label);
            result = text(context);
            result.setText(value);
            addView(key, LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            addView(result, LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        }

        boolean fits(int textWidth) {
            if (key.getText().toString().indexOf('\n') >= 0
                    || result.getText().toString().indexOf('\n') >= 0) return false;
            return fitsColumns(textWidth, Layout.getDesiredWidth(key.getText(), key.getPaint()),
                    Layout.getDesiredWidth(result.getText(), result.getPaint()));
        }

        void setColumns(boolean columns) {
            if (inColumns == columns) return;
            inColumns = columns;
            setOrientation(columns ? HORIZONTAL : VERTICAL);
            key.setGravity(columns ? Gravity.CENTER : Gravity.START);
            int lines = columns ? 1 : Integer.MAX_VALUE;
            key.setMaxLines(lines);
            result.setMaxLines(lines);
            if (columns) {
                LayoutParams keyParams = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1);
                keyParams.setMarginEnd(columnGap);
                key.setLayoutParams(keyParams);
                result.setLayoutParams(new LayoutParams(0, LayoutParams.WRAP_CONTENT, 2));
            } else {
                key.setLayoutParams(new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
                result.setLayoutParams(new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
            }
        }
    }

    private static TextView text(Context context) {
        TextView view = new TextView(context);
        GuideForm.textMetrics(view);
        view.setTextColor(Color.WHITE);
        view.setGravity(Gravity.START);
        return view;
    }
}
