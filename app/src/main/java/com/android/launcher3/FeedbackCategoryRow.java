package com.android.launcher3;

import android.content.Context;
import android.text.Layout;
import android.widget.RadioButton;
import android.widget.RadioGroup;

/** M207's three equal choices, stacked only when their native labels do not fit. */
final class FeedbackCategoryRow extends RadioGroup {
    FeedbackCategoryRow(Context context) { super(context); }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int count = getChildCount();
        int width = MeasureSpec.getSize(widthSpec) - getPaddingLeft() - getPaddingRight();
        boolean horizontal = count > 0 && width > 0 && MeasureSpec.getMode(widthSpec) != MeasureSpec.UNSPECIFIED;
        if (horizontal) {
            int share = width / count;
            for (int i = 0; i < count; i++) {
                RadioButton choice = (RadioButton) getChildAt(i);
                if (Layout.getDesiredWidth(choice.getText(), choice.getPaint())
                        + choice.getCompoundPaddingLeft() + choice.getCompoundPaddingRight() > share) {
                    horizontal = false;
                    break;
                }
            }
        }
        int orientation = horizontal ? HORIZONTAL : VERTICAL;
        if (getOrientation() != orientation) {
            setOrientation(orientation);
            for (int i = 0; i < count; i++) {
                RadioGroup.LayoutParams child = (RadioGroup.LayoutParams) getChildAt(i).getLayoutParams();
                child.width = horizontal ? 0 : LayoutParams.MATCH_PARENT;
                child.weight = horizontal ? 1 : 0;
            }
        }
        super.onMeasure(widthSpec, heightSpec);
    }
}
