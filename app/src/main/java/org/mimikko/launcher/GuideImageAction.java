package org.mimikko.launcher;

import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.FrameLayout;

import com.android.launcher3.R;

/** Single actionable accessibility node for an unchanged composite of original images. */
final class GuideImageAction {
    private GuideImageAction() {}

    static boolean canScrollForward(GuidePresenter.Page page) {
        return page == GuidePresenter.Page.WELCOME || page == GuidePresenter.Page.CAREER
                || page == GuidePresenter.Page.BIRTHDAY || page == GuidePresenter.Page.NAME;
    }

    private static final View.AccessibilityDelegate BUTTON = new View.AccessibilityDelegate() {
        @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(view, info);
            info.setClassName(Button.class.getName());
        }
    };

    static void describe(FrameLayout control, int art, boolean back) {
        int label = back ? R.string.guide_back : R.string.guide_next;
        if (art == R.drawable.guide_disagree) label = R.string.guide_terms_disagree_action;
        else if (art == R.drawable.guide_agree) label = R.string.guide_terms_agree_action;
        else if (art == R.drawable.guide_nav_confirm_back) label = R.string.guide_review_choices;
        else if (art == R.drawable.guide_nav_confirm_next) label = R.string.guide_finish_setup;
        control.setContentDescription(control.getResources().getText(label));
        control.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_YES);
        for (int i = 0; i < control.getChildCount(); i++) {
            control.getChildAt(i).setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }
        control.setAccessibilityDelegate(BUTTON);
    }
}
