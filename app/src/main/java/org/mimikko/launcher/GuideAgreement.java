package org.mimikko.launcher;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Build;
import android.util.TypedValue;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** Read-only private classic document. Only local resource text and section indices enter here. */
final class GuideAgreement {
    private GuideAgreement() {}

    static LinearLayout document(Context context) {
        LinearLayout document = new LinearLayout(context);
        document.setOrientation(LinearLayout.VERTICAL);
        int inset = Math.round(8 * context.getResources().getDisplayMetrics().density);
        document.setPadding(inset, inset, inset, inset);
        String[] paragraphs = context.getResources().getStringArray(R.array.shell_original_terms);
        int[] sections = context.getResources().getIntArray(R.array.shell_terms_sections);
        // Our non-consent notice is separate from the historical paragraphs.
        document.addView(paragraph(context, context.getString(R.string.shell_terms_notice), false));
        int section = 0;
        for (int i = 0; i < paragraphs.length; i++) {
            boolean heading = section < sections.length && i == sections[section];
            if (heading) section++;
            TextView row = paragraph(context, paragraphs[i], heading);
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            // Adjacent HTML p margins collapse to one em, not two blank rows.
            params.topMargin = Math.round(row.getTextSize());
            document.addView(row, params);
        }
        return document;
    }

    private static TextView paragraph(Context context, String text, boolean heading) {
        TextView row = new TextView(context);
        row.setText(text);
        row.setTextColor(Color.WHITE);
        row.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        row.setIncludeFontPadding(false);
        row.setLineSpacing(0, 1.5f);
        if (heading) {
            row.setTypeface(row.getTypeface(), Typeface.BOLD);
            if (Build.VERSION.SDK_INT >= 28) row.setAccessibilityHeading(true);
        }
        return row;
    }
}
