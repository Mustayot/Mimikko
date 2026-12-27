package org.mimikko.launcher;

import android.support.v4.view.accessibility.AccessibilityNodeInfoCompat;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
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

    private static final View.AccessibilityDelegate WELCOME_NEXT = new View.AccessibilityDelegate() {
        @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(view, info);
            CharSequence next = view.getResources().getText(R.string.guide_next);
            if (info.isClickable()) {
                info.addAction(new AccessibilityNodeInfo.AccessibilityAction(
                        AccessibilityNodeInfo.ACTION_CLICK, next));
            }
            // The historical frame is a custom control. Its action has a name in all input
            // modes; for touch exploration expose the full spoken focus target and native role.
            AccessibilityManager accessibility = view.getContext().getSystemService(AccessibilityManager.class);
            if (accessibility != null && accessibility.isTouchExplorationEnabled()) {
                info.setClassName(Button.class.getName());
                info.setContentDescription(next);
            } else {
                AccessibilityNodeInfoCompat.wrap(info).setRoleDescription(
                        view.getResources().getText(R.string.guide_button_role));
            }
        }
    };

    static void describe(FrameLayout control, int art, boolean back) {
        // Keep the original Welcome frame and inert image children in their XML order.
        // Agreement, role and confirmation controls always publish their full semantic names.
        if (control.getId() == R.id.first_run_welcome_next) {
            control.setAccessibilityDelegate(WELCOME_NEXT);
            return;
        }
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
