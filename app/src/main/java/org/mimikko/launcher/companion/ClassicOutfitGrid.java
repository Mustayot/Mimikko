package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.BaseAdapter;
import android.widget.Checkable;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.TextView;

import com.android.launcher3.R;

/** AppearanceList local rows. No network, placeholder costume, image lookup by label or Save on tap. */
final class ClassicOutfitGrid extends BaseAdapter {
    private final ClassicWardrobe.OutfitPick pick;

    private ClassicOutfitGrid(ClassicWardrobe.OutfitPick pick) { this.pick = pick; }

    static ReadingGrid create(Context context, ClassicWardrobe.OutfitPick pick) {
        ReadingGrid grid = new ReadingGrid(context);
        int gap = dp(context, 10);
        grid.setNumColumns(3);
        grid.setPadding(gap, 0, gap, gap);
        grid.setVerticalSpacing(gap);
        grid.setHorizontalSpacing(gap);
        grid.setChoiceMode(GridView.CHOICE_MODE_SINGLE);
        grid.setSelector(R.drawable.classic_outfit_action_feedback);
        grid.setDrawSelectorOnTop(true);
        grid.setAdapter(new ClassicOutfitGrid(pick));
        // The donor marks the committed outfit without moving the opening viewport.
        grid.setItemChecked(pick.checked(), true);
        grid.setOnItemClickListener((parent, cell, position, id) -> pick.checkRow(position));
        return grid;
    }

    private static int dp(Context context, int size) {
        return Math.round(size * context.getResources().getDisplayMetrics().density);
    }

    @Override public int getCount() { return pick.size(); }
    @Override public ClassicWardrobe.Choice getItem(int position) { return pick.card(position); }
    @Override public long getItemId(int position) { return position; }

    @Override public View getView(int position, View recycled, ViewGroup parent) {
        Card card = recycled instanceof Card ? (Card) recycled : new Card(parent.getContext());
        card.bind(getItem(position), position == pick.checked());
        return card;
    }

    /** Only a restored reading anchor installs a callback; ordinary native input still dispatches unchanged. */
    static final class ReadingGrid extends GridView {
        private Runnable readingInput;

        ReadingGrid(Context context) { super(context); }

        void readingInput(Runnable callback) { readingInput = callback; }

        private void retireReading() {
            Runnable callback = readingInput;
            if (callback != null) callback.run();
        }

        @Override public boolean dispatchTouchEvent(MotionEvent event) {
            retireReading();
            return super.dispatchTouchEvent(event);
        }

        @Override public boolean dispatchKeyEvent(KeyEvent event) {
            if (event.getAction() == KeyEvent.ACTION_DOWN) retireReading();
            return super.dispatchKeyEvent(event);
        }

        @Override public boolean dispatchGenericMotionEvent(MotionEvent event) {
            if (event.getActionMasked() == MotionEvent.ACTION_SCROLL) retireReading();
            return super.dispatchGenericMotionEvent(event);
        }

        @Override public boolean performAccessibilityAction(int action, Bundle arguments) {
            retireReading();
            return super.performAccessibilityAction(action, arguments);
        }

        @Override protected void onDetachedFromWindow() {
            retireReading();
            super.onDetachedFromWindow();
        }
    }

    /** gu: square cover, end-bottom indicator and one centered label; the whole cell is one target. */
    private static final class Card extends LinearLayout implements Checkable {
        private final ImageView cover;
        private final ImageView mark;
        private boolean checked;
        private final TextView label;

        Card(Context context) {
            super(context);
            setOrientation(VERTICAL);
            setMinimumHeight(dp(context, 48));
            FrameLayout tile = new FrameLayout(context);
            cover = new ImageView(context) {
                @Override protected void onMeasure(int widthSpec, int heightSpec) {
                    int side = MeasureSpec.getSize(widthSpec);
                    setMeasuredDimension(side, side);
                }
            };
            cover.setScaleType(ImageView.ScaleType.CENTER);
            tile.addView(cover, LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            mark = new ImageView(context);
            mark.setImageResource(R.drawable.classic_outfit_choice_indicator);
            mark.setScaleType(ImageView.ScaleType.FIT_CENTER);
            tile.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            tile.addView(mark);
            addView(tile, LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            label = new TextView(context);
            label.setSingleLine(true);
            label.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            label.setGravity(Gravity.CENTER);
            label.setTextSize(14);
            label.setTextColor(0xff333333);
            label.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            LayoutParams title = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            title.topMargin = dp(context, 6);
            addView(label, title);
        }

        void bind(ClassicWardrobe.Choice choice, boolean checked) {
            Drawable image = null;
            if (choice.coverRes != 0) {
                try {
                    image = getContext().getDrawable(choice.coverRes);
                } catch (Resources.NotFoundException missing) {
                    // Unlike the model, absent display art does not invalidate an exact selection.
                }
            }
            cover.setImageDrawable(image);
            // gu's square is part of the card geometry, not conditional on a loaded image.
            // An unavailable cover stays empty and preserves the original row pitch.
            cover.setVisibility(image == null ? INVISIBLE : VISIBLE);
            int size = dp(getContext(), 13);
            FrameLayout.LayoutParams placement = new FrameLayout.LayoutParams(
                    size, size, Gravity.BOTTOM | Gravity.END);
            placement.bottomMargin = dp(getContext(), 7);
            placement.setMarginEnd(placement.bottomMargin);
            mark.setLayoutParams(placement);
            label.setText(choice.outfit);
            setContentDescription(choice.outfit);
            setChecked(checked);
        }

        @Override public void setChecked(boolean checked) {
            this.checked = checked;
            mark.setImageState(checked ? new int[]{android.R.attr.state_checked} : new int[0], true);
            label.setSelected(checked);
        }

        @Override public boolean isChecked() { return checked; }
        @Override public void toggle() { setChecked(!isChecked()); }

        @Override public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setClassName(RadioButton.class.getName());
            info.setCheckable(true);
            info.setChecked(isChecked());
        }
    }
}
