package com.android.launcher3;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.TextView;

import java.util.function.Consumer;

/** Committed Custom skin for the exact ordinary app-owned window, never a picker or external route. */
public final class PrivatePageSkin implements View.OnAttachStateChangeListener,
        ViewTreeObserver.OnWindowFocusChangeListener {
    private final Activity owner;
    private final View paper;
    private final SettingsThemeSurface surface;
    private ViewTreeObserver tree;
    private boolean enabled, active, closed;

    private PrivatePageSkin(Activity owner, Window window, View paper, View toolbar,
            Consumer<Integer> colors) {
        this.owner = owner;
        this.paper = paper;
        surface = SettingsThemeSurface.forPrivateBackground(owner, window, paper, toolbar,
                new SettingsThemeSurface.Chrome() {
                    @Override public int heading(int accent) { return RosterSkin.CUSTOM_TOOLBAR_COLOR; }
                    @Override public void color(int accent) { colors.accept(accent); }
                    @Override public void reset() { colors.accept(null); }
                });
        paper.addOnAttachStateChangeListener(this);
        if (paper.isAttachedToWindow()) onViewAttachedToWindow(paper);
    }

    /** Original MinePageFragment.aeq hides the fixed character header on Custom. */
    public static PrivatePageSkin mine(Activity owner) {
        View paper = owner.findViewById(R.id.local_mine_root);
        View toolbar = owner.findViewById(R.id.local_mine_toolbar);
        View scroll = owner.findViewById(R.id.local_mine_scroll);
        View header = owner.findViewById(R.id.local_mine_header_art);
        TextView guest = owner.findViewById(R.id.local_mine_guest_label);
        Drawable defaultScroll = scroll.getBackground();
        int defaultHeader = header.getVisibility();
        ColorStateList defaultGuest = guest.getTextColors();
        return new PrivatePageSkin(owner, owner.getWindow(), paper, toolbar, accent -> {
            if (accent == null) {
                scroll.setBackground(defaultScroll);
                header.setVisibility(defaultHeader);
                guest.setTextColor(defaultGuest);
            } else {
                scroll.setBackground(null);
                header.setVisibility(View.GONE);
                // This guest-only label is not an original account name; keep it readable
                // on the same lightened private paper instead of white over a hidden header.
                guest.setTextColor(0xff333333);
            }
        });
    }

    /** Existing local field rows receive the donor icons in the opt-in Classic art build. */
    public static PrivatePageSkin profile(Context context, Window window, View paper) {
        Activity owner = activity(context);
        if (owner == null || window == null) return null;
        View toolbar = paper.findViewById(R.id.launcher_info_toolbar);
        TextView[] rows = {
                paper.findViewById(R.id.launcher_info_name_icon_label),
                paper.findViewById(R.id.launcher_info_gender),
                paper.findViewById(R.id.launcher_info_region),
                paper.findViewById(R.id.launcher_info_career),
                paper.findViewById(R.id.launcher_info_birthday),
                paper.findViewById(R.id.launcher_info_introduction_icon_label)
        };
        boolean original = context.getResources().getBoolean(R.bool.private_skin_original_icons);
        if (original) {
            int[] art = {R.drawable.profile_name_icon, R.drawable.profile_gender_icon,
                    R.drawable.profile_region_icon, R.drawable.profile_career_icon,
                    R.drawable.profile_birthday_icon, R.drawable.profile_introduction_icon};
            for (int i = 0; i < rows.length; i++) marker(rows[i], art[i], 24, 24);
        }
        return new PrivatePageSkin(owner, window, paper, toolbar, accent -> {
            if (!original) return;
            for (TextView row : rows) row.setCompoundDrawableTintList(
                    ColorStateList.valueOf(accent == null ? 0xfff7657c : accent));
        });
    }

    /** Donor FeedbackActivity.o colors section marks, checked radio drawables and the commit. */
    static PrivatePageSkin feedback(Activity owner, View paper, View toolbar,
            TextView[] sections, CompoundButton[] categories, Button keep) {
        for (TextView label : sections) marker(label, R.drawable.feedback_section_marker, 3, 21);
        ColorStateList[] normal = new ColorStateList[categories.length];
        for (int i = 0; i < normal.length; i++) normal[i] = categories[i].getButtonTintList();
        ColorStateList normalKeep = keep.getBackgroundTintList();
        ColorStateList keepInk = keep.getTextColors();
        return new PrivatePageSkin(owner, owner.getWindow(), paper, toolbar, accent -> {
            for (TextView label : sections) label.setCompoundDrawableTintList(
                    ColorStateList.valueOf(accent == null ? 0xfff7657c : accent));
            for (int i = 0; i < categories.length; i++) {
                ColorStateList base = normal[i];
                if (accent == null) categories[i].setButtonTintList(base);
                else {
                    int unchecked = base == null ? 0xff777777 : base.getColorForState(
                            new int[]{android.R.attr.state_enabled, -android.R.attr.state_checked},
                            base.getDefaultColor());
                    int disabled = base == null ? 0xffaaaaaa : base.getColorForState(
                            new int[]{-android.R.attr.state_enabled}, base.getDefaultColor());
                    categories[i].setButtonTintList(new ColorStateList(
                            new int[][]{{-android.R.attr.state_enabled}, {android.R.attr.state_checked}, {}},
                            new int[]{disabled, accent, unchecked}));
                }
            }
            keep.setBackgroundTintList(accent == null ? normalKeep : ColorStateList.valueOf(accent));
            if (accent == null) keep.setTextColor(keepInk);
            else keep.setTextColor(Color.luminance(accent) > 0.179f ? Color.BLACK : Color.WHITE);
        });
    }

    private static void marker(TextView row, int drawable, int width, int height) {
        Drawable original = row.getContext().getDrawable(drawable);
        if (original == null) return;
        Drawable icon = original.mutate();
        float density = row.getResources().getDisplayMetrics().density;
        icon.setBounds(0, 0, Math.round(width * density), Math.round(height * density));
        row.setCompoundDrawablesRelative(icon, null, null, null);
        row.setCompoundDrawablePadding(Math.round(10 * density));
    }

    private static Activity activity(Context context) {
        for (int i = 0; i < 16 && context != null; i++) {
            if (context instanceof Activity) return (Activity) context;
            if (!(context instanceof ContextWrapper)) break;
            Context next = ((ContextWrapper) context).getBaseContext();
            if (next == context) break;
            context = next;
        }
        return null;
    }

    public void resume() {
        enabled = true;
        update();
    }

    public void pause() {
        enabled = false;
        update();
    }

    public void close() {
        if (closed) return;
        closed = true;
        pause();
        detachObserver();
        paper.removeOnAttachStateChangeListener(this);
        surface.close();
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (closed) return;
        detachObserver();
        tree = view.getViewTreeObserver();
        tree.addOnWindowFocusChangeListener(this);
        update();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        detachObserver();
        if (active) {
            active = false;
            surface.invalidate();
        }
    }

    private void detachObserver() {
        if (tree != null && tree.isAlive()) tree.removeOnWindowFocusChangeListener(this);
        tree = null;
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        if (!focused) {
            if (active) {
                active = false;
                surface.invalidate();
            }
        } else update();
    }

    private void update() {
        boolean wanted = enabled && !closed && !owner.isDestroyed() && !owner.isFinishing()
                && paper.isAttachedToWindow() && paper.hasWindowFocus();
        if (wanted == active) return;
        active = wanted;
        if (wanted) surface.resume();
        else surface.invalidate();
    }
}
