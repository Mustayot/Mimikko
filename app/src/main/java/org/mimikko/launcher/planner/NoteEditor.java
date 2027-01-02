package org.mimikko.launcher.planner;

import android.app.Activity;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.FrameLayout;
import android.view.ViewGroup;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Native path for ordinary writable notes. The historical bridge and HTML are not loaded. */
final class NoteEditor {
    private static final int[] ALIGN = {R.string.note_left, R.string.note_center, R.string.note_right};
    private static final int[] SIZE = {
            R.string.note_format_small, R.string.note_format_medium, R.string.note_format_large};
    private static final int[] SAMPLE_SP = {18, 24, 32};
    private final Activity activity;
    private final Planner planner;
    private final NoteField field;
    private final View initialFocus;
    private OpeningKeyboard openingKeyboard;
    private final NotebookEditorDialog dialog;
    private final NoteFormattingDock dock;
    private final View colorPanel;
    private final View sizePanel;
    private final Button colorAction;
    private final Button sizeAction;
    private final Button alignment;
    private final List<Swatch> swatches = new ArrayList<>();
    private final List<Button> sizes = new ArrayList<>();
    private NoteDocument saved;
    private final FolderIndex.Folder folder;
    private final NotebookLockIndex.Visit visit;
    private Reminder item;
    private enum Panel { NONE, COLORS, SIZES }

    NoteEditor(Activity activity, Planner planner, Reminder item, FolderIndex.Folder folder,
            NotebookLockIndex.Visit visit) {
        this.folder = folder;
        this.visit = visit;
        this.activity = activity;
        this.planner = planner;
        this.item = item;
        saved = item == null ? NoteDocument.plain("") : planner.readNote(item, visit);
        field = new NoteField(activity, saved);
        View layout = LayoutInflater.from(activity).inflate(R.layout.note_editor_layout, null);
        // f0 gives the document one transparent, weighted scrolling surface.
        // EditText already scrolls the caret and selection when constrained to this viewport.
        FrameLayout surface = layout.findViewById(R.id.note_document_surface);
        NotebookPaper.paint(NotebookPaper.preferences(activity), surface);
        surface.addView(field, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        // Reopening a populated note is a reading visit. A tap or keyboard traversal may edit it.
        initialFocus = saved.text.isEmpty() ? field : layout;

        colorPanel = layout.findViewById(R.id.note_color_panel);
        sizePanel = layout.findViewById(R.id.note_size_panel);
        colorAction = layout.findViewById(R.id.note_show_colors);
        sizeAction = layout.findViewById(R.id.note_show_sizes);
        alignment = layout.findViewById(R.id.note_alignment);
        colorAction.setOnClickListener(v -> toggle(Panel.COLORS));
        sizeAction.setOnClickListener(v -> toggle(Panel.SIZES));
        alignment.setOnClickListener(v -> format(field::align));
        dock = new NoteFormattingDock(layout, field, layout.findViewById(R.id.note_format_dock),
                () -> showPanel(Panel.NONE));
        fillColors(layout.findViewById(R.id.note_color_choices));
        fillSizes(layout.findViewById(R.id.note_size_choices));
        field.selectionChanged = this::updateSelection;
        updateSelection();
        field.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence text, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence text, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable text) { showPanel(Panel.NONE); }
        });
        dialog = new NotebookEditorDialog(activity, layout, R.string.note_editor_new_heading, item, this::save);
        // f0 and f3 use the same SimpleToolbar. Reuse its secure native equivalent.
        View toolbar = LayoutInflater.from(activity).inflate(R.layout.todo_editor_toolbar, null);
        TextView heading = toolbar.findViewById(R.id.todo_editor_heading);
        if (item == null || item.text.isEmpty()) heading.setText(R.string.note_editor_new_heading);
        else heading.setText(item.text);
        dialog.bindToolbar(toolbar, toolbar.findViewById(R.id.todo_editor_back));
        NotePreviewEntry.bind(heading, activity, planner, folder, () -> this.item, visit,
                () -> dialog.isShowing() && field.document().same(saved), dialog::dismiss);
    }

    private void fillColors(LinearLayout row) {
        for (int i = 0; i < NoteDocument.paletteSize(); i++) {
            int index = i;
            int color = NoteDocument.swatch(i);
            Swatch swatch = new Swatch(color);
            swatch.setContentDescription(activity.getString(R.string.note_swatch,
                    String.format(Locale.ROOT, "#%06X", color & 0xffffff)));
            swatch.setOnClickListener(v -> format(() -> field.color(index)));
            row.addView(swatch, dp(48), dp(48));
            swatches.add(swatch);
        }
    }

    private void fillSizes(LinearLayout row) {
        for (int i = 0; i < SIZE.length; i++) {
            int size = 4 + i;
            Button choice = (Button) LayoutInflater.from(activity)
                    .inflate(R.layout.note_format_size_choice, row, false);
            choice.setText(SIZE[i]);
            choice.setTextSize(SAMPLE_SP[i]);
            choice.setOnClickListener(v -> format(() -> field.size(size)));
            row.addView(choice);
            sizes.add(choice);
        }
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }

    private void toggle(Panel requested) {
        if (!dock.actionable()) return;
        View requestedPanel = requested == Panel.COLORS ? colorPanel : sizePanel;
        showPanel(requestedPanel.getVisibility() == View.VISIBLE ? Panel.NONE : requested);
    }

    private void showPanel(Panel requested) {
        boolean colors = requested == Panel.COLORS;
        boolean textSize = requested == Panel.SIZES;
        colorPanel.setVisibility(colors ? View.VISIBLE : View.GONE);
        sizePanel.setVisibility(textSize ? View.VISIBLE : View.GONE);
        colorAction.setSelected(colors);
        sizeAction.setSelected(textSize);
    }

    private void updateSelection() {
        alignment.setText(ALIGN[field.alignment()]);
        for (int i = 0; i < swatches.size(); i++) swatches.get(i).setSelected(i == field.selectedColor());
        for (int i = 0; i < sizes.size(); i++) sizes.get(i).setSelected(i + 4 == field.selectedSize());
    }

    /** L3 CircleColorView: 0.6 and 0.8 of kg; a larger native target surrounds the dot. */
    private final class Swatch extends Button {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

        Swatch(int color) {
            super(activity, null, android.R.attr.borderlessButtonStyle);
            paint.setColor(color);
            setFocusable(true);
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float x = getWidth() / 2f;
            float y = getHeight() / 2f;
            int radius = dp(12);
            paint.setStyle(Paint.Style.FILL);
            canvas.drawCircle(x, y, radius * .6f, paint);
            if (isSelected()) {
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(dp(1));
                canvas.drawCircle(x, y, radius * .8f, paint);
            }
        }

        @Override public void setSelected(boolean selected) {
            super.setSelected(selected);
            invalidate();
        }
    }

    private void format(Runnable change) {
        if (!dock.actionable()) return;
        try {
            change.run();
            field.requestFocus();
        } catch (IllegalArgumentException | IllegalStateException invalid) {
            field.setError(activity.getString(R.string.note_failed));
        }
    }

    void show(Runnable closed) {
        retireOpeningKeyboard();
        configureOpeningKeyboard();
        dock.start();
        dialog.showEditor(() -> {
            retireOpeningKeyboard();
            dock.stop();
            closed.run();
        });
        if (dialog.getWindow() != null) {
            dialog.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        }
        initialFocus.requestFocus();
        if (initialFocus == field && dialog.isShowing()) {
            Window window = dialog.getWindow();
            if (window != null) {
                OpeningKeyboard request = new OpeningKeyboard(window);
                openingKeyboard = request;
                request.start();
            }
        }
    }

    private void retireOpeningKeyboard() {
        OpeningKeyboard previous = openingKeyboard;
        openingKeyboard = null;
        if (previous != null) previous.stop();
    }

    private final class OpeningKeyboard implements ViewTreeObserver.OnWindowFocusChangeListener,
            View.OnAttachStateChangeListener {
        private final Window window;
        private final Runnable show = this::showKeyboard;
        private ViewTreeObserver tree;
        private boolean posted;

        OpeningKeyboard(Window window) {
            this.window = window;
        }

        void start() {
            field.addOnAttachStateChangeListener(this);
            // Dialog.show() can return before ViewRoot attaches the decor on its first traversal.
            if (field.isAttachedToWindow()) observeWindow();
        }

        private void observeWindow() {
            if (openingKeyboard != this || tree != null) return;
            ViewTreeObserver current = field.getViewTreeObserver();
            if (!current.isAlive()) {
                retireOpeningKeyboard();
                return;
            }
            tree = current;
            tree.addOnWindowFocusChangeListener(this);
            if (field.hasWindowFocus()) onWindowFocusChanged(true);
        }

        void stop() {
            if (posted) field.removeCallbacks(show);
            if (tree != null && tree.isAlive()) tree.removeOnWindowFocusChangeListener(this);
            field.removeOnAttachStateChangeListener(this);
        }

        @Override public void onWindowFocusChanged(boolean focused) {
            if (openingKeyboard != this) return;
            if (!focused) {
                if (posted) retireOpeningKeyboard();
                return;
            }
            if (posted) return;
            if (!field.hasFocus()) {
                retireOpeningKeyboard();
                return;
            }
            // ViewRoot finishes handing focus to the IME after giving the view its callback.
            posted = true;
            if (!field.post(show)) retireOpeningKeyboard();
        }

        private void showKeyboard() {
            if (openingKeyboard != this) return;
            retireOpeningKeyboard();
            if (!dialog.isShowing() || dialog.getWindow() != window || activity.isFinishing()
                    || activity.isDestroyed() || !field.isAttachedToWindow()
                    || !field.hasWindowFocus() || !field.hasFocus() || !field.isShown()
                    || field.getWindowVisibility() != View.VISIBLE) return;
            try {
                InputMethodManager keyboard = activity.getSystemService(InputMethodManager.class);
                if (keyboard != null) keyboard.showSoftInput(field, 0);
            } catch (RuntimeException unavailable) {
                // A platform keyboard failure does not close or edit the Memo.
            }
        }

        @Override public void onViewAttachedToWindow(View view) {
            observeWindow();
        }

        @Override public void onViewDetachedFromWindow(View view) {
            if (openingKeyboard == this) retireOpeningKeyboard();
        }
    }

    private void configureOpeningKeyboard() {
        if (dialog.getWindow() != null) {
            int opening = initialFocus == field ? WindowManager.LayoutParams.SOFT_INPUT_STATE_UNSPECIFIED
                    : WindowManager.LayoutParams.SOFT_INPUT_STATE_HIDDEN;
            dialog.getWindow().setSoftInputMode(opening | WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }
    }

    boolean onPause() {
        retireOpeningKeyboard();
        return !dialog.isShowing() || save();
    }

    boolean showing() {
        return dialog.isShowing();
    }

    void dismiss() {
        retireOpeningKeyboard();
        dock.stop();
        dialog.dismiss();
    }

    private boolean save() {
        try {
            NoteDocument draft = field.document();
            if (draft.same(saved)) return true;
            if (item == null && draft.title().isEmpty()) {
                field.setError(activity.getString(R.string.note_empty));
                return false;
            }
            item = visit == null ? planner.saveNote(item, draft, folder)
                    : planner.saveNote(item, draft, folder, visit);
            saved = draft;
            return true;
        } catch (Planner.StaleEdit stale) {
            field.setError(activity.getString(R.string.note_stale));
        } catch (RuntimeException failed) {
            field.setError(activity.getString(R.string.note_failed));
        }
        return false;
    }
}
