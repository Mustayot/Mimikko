package com.android.launcher3.allapps;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** The original inline mode uses the same drawer header and does not create another app list. */
public final class DrawerBatchEntry {
    private final FrameLayout header;
    private final EditText field;
    private final View leading;
    private final Button clearSearch;
    private final int searchEndPadding;
    private final int clearWidth;
    private final Button action;
    private final Button folder;
    private final EditText folderName;
    private final boolean originalArt;
    private final LinearLayout selectionBar;
    private final TextView remaining;
    private final ImageView selectionMark;
    private final Button cancelAction;
    private final Runnable cancelSelection;
    private final Runnable confirmSelection;
    private Button confirmAction;
    private boolean selecting;
    private boolean folderSelecting;
    private boolean fieldEnabled;
    private int fieldVisibility;

    public static DrawerBatchEntry bind(View container, Runnable open, Runnable create,
            Runnable confirm, Runnable cancel) {
        if (!(container instanceof FrameLayout)) return null;
        FrameLayout header = (FrameLayout) container;
        Object existing = header.getTag(R.id.drawer_batch_action);
        if (existing instanceof DrawerBatchEntry) return (DrawerBatchEntry) existing;
        View child = header.findViewById(R.id.search_box_input);
        if (!(child instanceof EditText) || child.getParent() != header
                || !(child.getLayoutParams() instanceof FrameLayout.LayoutParams)) return null;

        DrawerBatchEntry bound = new DrawerBatchEntry(header, (EditText) child,
                open, create, confirm, cancel);
        header.setTag(R.id.drawer_batch_action, bound);
        return bound;
    }

    private DrawerBatchEntry(FrameLayout header, EditText input, Runnable open, Runnable create,
            Runnable confirm, Runnable cancel) {
        this.header = header;
        confirmSelection = confirm;
        field = input;
        leading = header.findViewById(R.id.drawer_search_leading);
        originalArt = field.getResources().getBoolean(R.bool.desktop_drawer_art);
        folder = new ModeButton(header.getContext());
        style(folder);
        folder.setId(R.id.desktop_create_folder);
        label(folder, R.string.desktop_create_folder, R.drawable.desktop_batch_folder,
                R.drawable.drawer_create_folder_mark);
        folder.setOnClickListener(view -> {
            if (!selecting && ownsAction(view)) create.run();
        });
        action = new ModeButton(header.getContext());
        style(action);
        action.setId(R.id.drawer_batch_action);
        label(action, R.string.drawer_batch_add, R.drawable.desktop_batch_apps,
                R.drawable.drawer_add_apps_mark);
        action.setOnClickListener(view -> {
            if (!selecting && ownsAction(view)) open.run();
        });
        int width = dp(header, originalArt ? 30 : 48);
        int buttonHeight = width;
        int gap = originalArt ? dp(header, 2) : 0;
        FrameLayout.LayoutParams fieldParams = (FrameLayout.LayoutParams) field.getLayoutParams();
        FrameLayout.LayoutParams actionParams = new FrameLayout.LayoutParams(
                width, buttonHeight, Gravity.END | Gravity.BOTTOM);
        // j9 ends in bu (batch_add_icon, mode 16) then a20 (right_icon, mode 4).
        actionParams.setMarginEnd(originalArt ? dp(header, 8) : fieldParams.getMarginEnd());
        actionParams.bottomMargin = Math.max(0,
                fieldParams.bottomMargin + (fieldParams.height - buttonHeight) / 2);
        FrameLayout.LayoutParams folderParams = new FrameLayout.LayoutParams(
                width, buttonHeight, Gravity.END | Gravity.BOTTOM);
        folderParams.setMarginEnd(actionParams.getMarginEnd() + width + gap);
        folderParams.bottomMargin = actionParams.bottomMargin;
        fieldParams.setMarginEnd(fieldParams.getMarginEnd() + 2 * width + gap);
        field.setLayoutParams(fieldParams);
        // Ordinary-search only. Leave one real query in the existing controller and use
        // its TextWatcher to clear results. Mode 4/16 cannot receive this action.
        searchEndPadding = field.getPaddingEnd();
        clearWidth = dp(header, 48);
        clearSearch = new Button(header.getContext(), null, android.R.attr.borderlessButtonStyle);
        style(clearSearch);
        clearSearch.setId(R.id.desktop_clear_search);
        clearSearch.setText("×");
        clearSearch.setTextSize(22);
        clearSearch.setTextColor(field.getCurrentTextColor());
        clearSearch.setContentDescription(header.getContext().getText(R.string.desktop_clear_search));
        clearSearch.setTooltipText(clearSearch.getContentDescription());
        clearSearch.setVisibility(View.GONE);
        clearSearch.setOnClickListener(view -> clearSearch());
        FrameLayout.LayoutParams clearParams = new FrameLayout.LayoutParams(
                clearWidth, buttonHeight, Gravity.END | Gravity.BOTTOM);
        clearParams.setMarginEnd(fieldParams.getMarginEnd());
        clearParams.bottomMargin = actionParams.bottomMargin;
        field.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence text, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence text, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable text) { updateClearSearch(); }
        });

        selectionBar = new LinearLayout(header.getContext());
        selectionBar.setOrientation(LinearLayout.HORIZONTAL);
        selectionBar.setGravity(Gravity.CENTER_VERTICAL);
        selectionBar.setVisibility(View.GONE);
        cancelAction = new ModeButton(header.getContext());
        style(cancelAction);
        cancelAction.setText(android.R.string.cancel);
        cancelAction.setOnClickListener(view -> {
            if (view.getParent() == selectionBar && selectionBar.getParent() == header
                    && isLiveAction(view)) cancelFromUser();
        });
        if (originalArt) cancelAction.setVisibility(View.GONE);
        cancelSelection = cancel;
        selectionBar.addView(cancelAction,
                new LinearLayout.LayoutParams(dp(header, 68), buttonHeight));
        selectionMark = new ImageView(header.getContext());
        if (originalArt) selectionMark.setScaleType(ImageView.ScaleType.FIT_XY);
        selectionMark.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        LinearLayout.LayoutParams markParams = new LinearLayout.LayoutParams(dp(header, 20), dp(header, 20));
        markParams.setMarginEnd(dp(header, 8));
        selectionBar.addView(selectionMark, markParams);
        remaining = new TextView(header.getContext());
        remaining.setTextColor(field.getCurrentTextColor());
        if (originalArt) {
            remaining.setTextColor(field.getHintTextColors());
            remaining.setPaddingRelative(dp(header, 8), 0, 0, 0);
        }
        remaining.setTextSize(14);
        remaining.setGravity(Gravity.CENTER_VERTICAL);
        remaining.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        selectionBar.addView(remaining,
                new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.MATCH_PARENT, 1));
        // Mode 16 edits a name, not a search term. A separate field avoids sending the title
        // to the search watcher or allowing an asynchronous filter to hide selected rows.
        folderName = new EditText(header.getContext());
        folderName.setId(R.id.desktop_folder_name);
        folderName.setSaveEnabled(false);
        folderName.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS
                | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        folderName.setSingleLine(true);
        folderName.setImeOptions(EditorInfo.IME_ACTION_DONE | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        folderName.setHint(R.string.desktop_folder_hint);
        folderName.setSelectAllOnFocus(true);
        folderName.setTextSize(14);
        folderName.setTextColor(field.getCurrentTextColor());
        folderName.setHintTextColor(field.getHintTextColors());
        folderName.setBackgroundResource(R.drawable.classic_drawer_search_box);
        folderName.setPaddingRelative(dp(header, 8), 0, dp(header, 8), 0);
        selectionBar.addView(folderName,
                new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.MATCH_PARENT, 1));
        FrameLayout.LayoutParams strip = new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, buttonHeight, Gravity.BOTTOM);
        strip.setMarginStart(originalArt ? dp(header, 8) : fieldParams.getMarginStart());
        strip.setMarginEnd(originalArt ? fieldParams.getMarginEnd() : actionParams.getMarginEnd() + width);
        strip.bottomMargin = actionParams.bottomMargin;
        header.addView(selectionBar, strip);
        header.addView(clearSearch, clearParams);
        header.addView(folder, folderParams);
        header.addView(action, actionParams);
        updateClearSearch();
    }

    private boolean canClearSearch() {
        return !selecting && field.isEnabled() && field.length() > 0;
    }

    private void clearSearch() {
        if (!canClearSearch()) return;
        field.requestFocus();
        field.setText("");
    }

    private void updateClearSearch() {
        boolean show = canClearSearch();
        clearSearch.setVisibility(show ? View.VISIBLE : View.GONE);
        int end = searchEndPadding + (show ? clearWidth : 0);
        if (field.getPaddingEnd() != end) {
            field.setPaddingRelative(field.getPaddingStart(), field.getPaddingTop(), end,
                    field.getPaddingBottom());
        }
    }

    public void enter(int capacity, boolean createFolder) {
        if (selecting) return;
        selecting = true;
        folderSelecting = createFolder;
        fieldEnabled = field.isEnabled();
        fieldVisibility = field.getVisibility();
        InputMethodManager keyboard = field.getContext().getSystemService(InputMethodManager.class);
        if (keyboard != null) keyboard.hideSoftInputFromWindow(field.getWindowToken(), 0);
        field.clearFocus();
        field.setText("");
        field.setEnabled(false);
        field.setVisibility(View.INVISIBLE);
        if (leading != null) leading.setVisibility(View.INVISIBLE);
        updateClearSearch();
        folder.setVisibility(View.INVISIBLE);
        selectionMark.setImageDrawable(createFolder
                ? icon(R.drawable.desktop_folder_mark, R.drawable.drawer_folder_name_mark)
                : icon(R.drawable.desktop_batch_mode, R.drawable.drawer_add_apps_mark));
        folderName.setVisibility(createFolder ? View.VISIBLE : View.GONE);
        remaining.setVisibility(createFolder ? View.GONE : View.VISIBLE);
        if (createFolder) folderName.setText(R.string.desktop_folder_default);
        showConfirmAction();
        selectionBar.setVisibility(View.VISIBLE);
        showRemaining(capacity, false);
        if (!originalArt) cancelAction.requestFocus();
    }

    public String folderTitle() {
        return folderName.getText().toString();
    }

    public void showRemaining(int count, boolean canConfirm) {
        remaining.setText(remaining.getResources().getQuantityString(
                R.plurals.drawer_batch_remaining, count, count));
        if (confirmAction != null) confirmAction.setEnabled(canConfirm);
    }

    private boolean ownsAction(View view) {
        return view.getParent() == header && isLiveAction(view);
    }

    private static boolean isLiveAction(View view) {
        return view.isAttachedToWindow() && view.isShown() && view.isEnabled()
                && view.getWindowVisibility() == View.VISIBLE && view.hasWindowFocus();
    }

    private static final class ModeButton extends Button {
        ModeButton(Context context) {
            super(context, null, android.R.attr.borderlessButtonStyle);
        }

        // View queues touch UP as PerformClick. Hiding a still-attached control
        // does not revoke that click. Remove it before the same control can enter
        // a new selection/search visit, without replacing native click dispatch.
        // Clear an unfinished press too: its later UP must not post a fresh click.
        private void retireInput() {
            cancelPendingInputEvents();
            setPressed(false);
        }

        @Override protected void onVisibilityChanged(View changed, int visibility) {
            super.onVisibilityChanged(changed, visibility);
            if (visibility != VISIBLE) retireInput();
        }

        @Override protected void onWindowVisibilityChanged(int visibility) {
            super.onWindowVisibilityChanged(visibility);
            if (visibility != VISIBLE) retireInput();
        }

        @Override public void onWindowFocusChanged(boolean hasWindowFocus) {
            super.onWindowFocusChanged(hasWindowFocus);
            if (!hasWindowFocus) retireInput();
        }
    }

    private void showConfirmAction() {
        // A posted View click resolves its listener at delivery. Never reuse the Add
        // target or a previous mode's Confirm for an action with a different meaning.
        Button visit = new Button(header.getContext(), null, android.R.attr.borderlessButtonStyle) {
            @Override protected void onVisibilityChanged(View changed, int visibility) {
                super.onVisibilityChanged(changed, visibility);
                if (visibility != VISIBLE && confirmAction == this) cancelSelection.run();
            }
        };
        style(visit);
        visit.setId(R.id.drawer_batch_action);
        label(visit, android.R.string.ok, R.drawable.desktop_batch_confirm,
                R.drawable.drawer_batch_confirm_mark);
        visit.setEnabled(false);
        visit.setOnClickListener(view -> {
            if (confirmAction == view && ownsAction(view)) confirmSelection.run();
        });
        visit.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) { }
            @Override public void onViewDetachedFromWindow(View view) {
                if (confirmAction == view) cancelSelection.run();
            }
        });
        boolean keepKeyboardFocus = originalArt && action.hasFocus() && !action.isInTouchMode();
        action.setVisibility(View.INVISIBLE);
        action.setId(View.NO_ID);
        confirmAction = visit;
        header.addView(visit, new FrameLayout.LayoutParams((FrameLayout.LayoutParams) action.getLayoutParams()));
        if (keepKeyboardFocus) visit.requestFocus();
    }

    private void retireConfirmAction() {
        Button old = confirmAction;
        confirmAction = null;
        if (old != null) {
            old.setId(View.NO_ID);
            old.setVisibility(View.GONE);
            // Retire immediately, but don't mutate ViewGroup children during its
            // visibility or detach traversal.
            header.post(() -> {
                if (old.getParent() == header) header.removeView(old);
            });
        }
        action.setId(R.id.drawer_batch_action);
        action.setVisibility(View.VISIBLE);
    }

    public void cancelFromUser() {
        if (!selecting) return;
        Button source = folderSelecting ? folder : action;
        boolean restoreFocus = canReturnFocus();
        cancelSelection.run();
        if (restoreFocus && !selecting && source.isShown() && canReturnFocus()) {
            source.requestFocus();
        }
    }

    private boolean canReturnFocus() {
        return field.isAttachedToWindow() && field.hasWindowFocus() && !action.isInTouchMode();
    }

    public void leave() {
        if (!selecting) return;
        selecting = false;
        folderSelecting = false;
        retireConfirmAction();
        if (folderName.hasFocus()) {
            InputMethodManager keyboard = field.getContext().getSystemService(InputMethodManager.class);
            if (keyboard != null) keyboard.hideSoftInputFromWindow(folderName.getWindowToken(), 0);
            folderName.clearFocus();
        }
        folderName.setText(null);
        selectionBar.setVisibility(View.GONE);
        folder.setVisibility(View.VISIBLE);
        field.setEnabled(fieldEnabled);
        field.setVisibility(fieldVisibility);
        if (leading != null) leading.setVisibility(fieldVisibility);
        updateClearSearch();
    }

    private void label(Button button, int text, int original, int ordinary) {
        Drawable mark = icon(original, ordinary);
        CharSequence label = button.getContext().getText(text);
        button.setText(mark == null ? label : null);
        button.setContentDescription(label);
        button.setTooltipText(label);
        button.setForeground(mark);
        button.setForegroundGravity(originalArt ? Gravity.FILL : Gravity.CENTER);
    }

    private Drawable icon(int original, int ordinary) {
        Drawable mark = field.getContext().getDrawable(originalArt ? original : ordinary);
        if (!originalArt && mark != null) mark.mutate().setTintList(field.getTextColors());
        return mark;
    }

    private static void style(Button button) {
        button.setTextSize(12);
        button.setAllCaps(false);
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setPadding(0, 0, 0, 0);
    }

    private static int dp(View host, int value) {
        return Math.round(value * host.getResources().getDisplayMetrics().density);
    }
}
