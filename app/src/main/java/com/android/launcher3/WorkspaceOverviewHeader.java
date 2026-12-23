package com.android.launcher3;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Toast;

import com.android.launcher3.dragndrop.DragLayer;

import java.util.function.BooleanSupplier;

/** L3 iw: the Overview header is distinct from the horizontal bottom row and BottomPage. */
final class WorkspaceOverviewHeader extends FrameLayout {
    private final BooleanSupplier overview, actionsAvailable;
    private final ViewTreeObserver.OnPreDrawListener refresh = this::update;
    private final LinearLayout normal;
    private final Button home;
    private final View roleInsertBefore;
    private Button role;
    private int roleLabel;
    private Runnable roleAction;
    private final ImageButton help, settings;
    private final ImageView remove;
    private static final int UNMAPPED = -1, IN_TARGET = 0, BELOW_TARGET = 1;
    private final boolean originalArt;
    private final Rect pageBounds = new Rect(), targetBounds = new Rect();
    private CellLayout dropPage;
    private boolean approachedFromBelow;
    private ViewTreeObserver observed;
    private boolean shown;
    private int motion;

    WorkspaceOverviewHeader(Context context, boolean originalArt, BooleanSupplier overview,
            BooleanSupplier actionsAvailable, Runnable chooseHome, Runnable openSystemSettings) {
        super(context);
        this.overview = overview;
        this.originalArt = originalArt;
        this.actionsAvailable = actionsAvailable;
        setClipChildren(false);
        setVisibility(GONE);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        normal = new LinearLayout(context);
        normal.setGravity(Gravity.CENTER_VERTICAL);

        help = icon(originalArt ? R.drawable.desktop_bottom_help_mark : android.R.drawable.ic_menu_help,
                R.string.desktop_bottom_help);
        normal.addView(help, buttonParams());

        FrameLayout center = new FrameLayout(context);
        home = new Button(context, null, android.R.attr.borderlessButtonStyle);
        home.setTextSize(12);
        home.setText(R.string.overview_home_set);
        home.setAllCaps(false);
        home.setTypeface(Typeface.create("sans-serif-condensed", Typeface.NORMAL));
        home.setMinWidth(dp(80));
        home.setGravity(Gravity.CENTER);
        home.setPadding(dp(10), dp(4), dp(10), dp(4));
        if (getResources().getConfiguration().fontScale <= 1.3f) {
            home.setCompoundDrawablesRelativeWithIntrinsicBounds(null, context.getDrawable(originalArt
                    ? R.drawable.desktop_overview_home_mark : R.drawable.desktop_overview_home_outline),
                    null, null);
        }
        center.addView(home, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT,
                Gravity.CENTER));
        normal.addView(center, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1));

        settings = icon(originalArt ? R.drawable.desktop_bottom_system_mark
                : android.R.drawable.ic_menu_preferences, R.string.desktop_bottom_system);
        bindActions(chooseHome, openSystemSettings);
        normal.addView(settings, buttonParams());
        roleInsertBefore = settings;
        addView(normal, new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        remove = new ImageView(context);
        remove.setImageResource(originalArt ? R.drawable.desktop_overview_delete_mark
                : android.R.drawable.ic_menu_delete);
        remove.setScaleType(ImageView.ScaleType.CENTER);
        remove.setContentDescription(context.getText(R.string.overview_remove_page));
        remove.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        remove.setVisibility(INVISIBLE);
        addView(remove, new LayoutParams(dp(56), ViewGroup.LayoutParams.MATCH_PARENT, Gravity.CENTER));
        setWallpaperDarkMarks(false);
    }

    void setWallpaperDarkMarks(boolean dark) {
        // L3 TopMenuBar.dV uses the original light-mode color (#444) over light wallpaper.
        int foreground = dark ? 0xff444444 : Color.WHITE;
        ColorStateList text = new ColorStateList(new int[][]{
                new int[]{-android.R.attr.state_enabled, -android.R.attr.state_selected},
                new int[]{android.R.attr.state_selected},
                new int[0]}, new int[]{dark ? 0x80444444 : 0x80ffffff,
                dark ? foreground : 0xffffcee3, foreground});
        home.setTextColor(text);
        if (role != null) role.setTextColor(text);
        home.setCompoundDrawableTintList(dark || !originalArt ? text : null);
        remove.setImageTintList(dark ? text : null);
        if (dark || !originalArt) {
            help.setColorFilter(foreground);
            settings.setColorFilter(foreground);
        } else {
            help.clearColorFilter();
            settings.clearColorFilter();
        }
    }

    private void bindActions(Runnable chooseHome, Runnable openSystemSettings) {
        help.setOnClickListener(view -> openHelp());
        home.setOnClickListener(view -> {
            if (canActivate(view)) chooseHome.run();
        });
        settings.setOnClickListener(view -> {
            if (canActivate(view)) openSystemSettings.run();
        });
    }

    private boolean canActivate(View action) {
        return shown && overview.getAsBoolean() && actionsAvailable.getAsBoolean()
                && action.isShown() && action.hasWindowFocus()
                && getAlpha() > 0f && dropPage == null;
    }

    private void openHelp() {
        if (!canActivate(help)) return;
        if (!LauncherHelpActivity.open(getContext())) {
            Toast.makeText(getContext(), R.string.tool_unavailable, Toast.LENGTH_SHORT).show();
        }
    }

    void setCompanionAction(int label, Runnable action) {
        roleLabel = label;
        roleAction = action;
        bindCompanionAction();
    }

    private void bindCompanionAction() {
        if (role != null) normal.removeView(role);
        role = null;
        Runnable action = roleAction;
        if (!shown || action == null) return;
        Button button = new Button(getContext(), null, android.R.attr.borderlessButtonStyle);
        button.setText(roleLabel);
        button.setTextSize(12);
        button.setAllCaps(false);
        button.setTextColor(home.getTextColors());
        role = button;
        normal.addView(button, normal.indexOfChild(roleInsertBefore),
                new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                        ViewGroup.LayoutParams.MATCH_PARENT));
        button.setOnClickListener(view -> {
            if (view == role && canActivate(view)) action.run();
        });
    }

    Button homeButton() {
        return home;
    }

    void showTarget(boolean dragging) {
        normal.setVisibility(dragging ? GONE : VISIBLE);
        remove.setVisibility(dragging ? VISIBLE : INVISIBLE);
        if (!dragging) {
            dropPage = null;
            approachedFromBelow = false;
        }
        setTargetActive(false);
    }

    void setTargetActive(boolean active) {
        remove.setAlpha(active ? 1f : 0.65f);
        remove.setSelected(active);
    }

    void captureDropPage(DragLayer layer, CellLayout page) {
        showTarget(true);
        dropPage = page;
        approachedFromBelow = dropPosition(layer, page) == BELOW_TARGET;
    }

    boolean ownsDropPage(CellLayout page) {
        return page != null && dropPage == page;
    }

    boolean hitsTarget(DragLayer layer, CellLayout page) {
        if (!ownsDropPage(page)) return false;
        int current = dropPosition(layer, page);
        if (current == UNMAPPED) approachedFromBelow = false;
        else if (current == BELOW_TARGET) approachedFromBelow = true;
        return approachedFromBelow && current == IN_TARGET;
    }

    private int dropPosition(DragLayer layer, CellLayout page) {
        if (!overview.getAsBoolean() || getParent() != layer || !remove.isShown()
                || getAlpha() <= 0f || !page.isAttachedToWindow()
                || page.getWindowToken() != getWindowToken()) return UNMAPPED;
        View content = page.getShortcutsAndWidgets();
        if (content.getParent() != page || !content.isAttachedToWindow()) return UNMAPPED;
        layer.getDescendantRectRelativeToSelf(content, pageBounds);
        layer.getDescendantRectRelativeToSelf(remove, targetBounds);
        if (pageBounds.isEmpty() || targetBounds.isEmpty()) return UNMAPPED;
        // L3 TopMenuBar.t uses the translated shortcuts container, not the finger or the outer page.
        return (pageBounds.centerY() * 2L) / 5 <= targetBounds.centerY() ? IN_TARGET : BELOW_TARGET;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        observed = getViewTreeObserver();
        observed.addOnPreDrawListener(refresh);
    }

    @Override protected void onDetachedFromWindow() {
        if (observed != null && observed.isAlive()) observed.removeOnPreDrawListener(refresh);
        observed = null;
        motion++;
        animate().cancel();
        setVisibility(GONE);
        shown = false;
        bindCompanionAction();
        showTarget(false);
        super.onDetachedFromWindow();
    }

    private boolean update() {
        boolean visible = overview.getAsBoolean();
        if (shown == visible) return true;
        shown = visible;
        bindCompanionAction();
        int ticket = ++motion;
        boolean wasVisible = getVisibility() == VISIBLE;
        int offset = getHeight() > 0 ? getHeight() : dp(56);
        animate().cancel();
        if (!visible) showTarget(false);
        if (!ValueAnimator.areAnimatorsEnabled()) {
            setAlpha(1f);
            setTranslationY(0f);
            setVisibility(visible ? VISIBLE : GONE);
        } else if (visible) {
            if (!wasVisible) {
                setAlpha(0f);
                setTranslationY(-offset);
            }
            setVisibility(VISIBLE);
            animate().alpha(1f).translationY(0f).setDuration(200L).start();
        } else {
            animate().alpha(0f).translationY(-offset).setDuration(200L).withEndAction(() -> {
                if (ticket == motion && !shown) setVisibility(GONE);
            }).start();
        }
        return true;
    }

    private LinearLayout.LayoutParams buttonParams() {
        return new LinearLayout.LayoutParams(dp(56), ViewGroup.LayoutParams.MATCH_PARENT);
    }

    private ImageButton icon(int drawable, int description) {
        ImageButton icon = new ImageButton(getContext(), null, android.R.attr.borderlessButtonStyle);
        icon.setImageResource(drawable);
        icon.setScaleType(ImageView.ScaleType.CENTER);
        icon.setContentDescription(getContext().getText(description));
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) icon.setTooltipText(icon.getContentDescription());
        return icon;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}
