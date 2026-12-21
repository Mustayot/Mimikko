package org.mimikko.launcher.planner;

import android.content.Context;
import android.text.Editable;
import android.text.InputFilter;
import android.text.InputType;
import android.text.Layout;
import android.text.Spanned;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristics;
import android.text.TextWatcher;
import android.text.style.AlignmentSpan;
import android.text.style.CharacterStyle;
import android.text.style.ForegroundColorSpan;
import android.text.style.ParagraphStyle;
import android.text.style.RelativeSizeSpan;
import android.view.Gravity;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;

/** Edits plain characters in place. Only owned visual spans are regenerated, never a WebView. */
final class NoteField extends EditText {
    private static final int FLAGS = Spanned.SPAN_EXCLUSIVE_EXCLUSIVE;
    private final List<Object> drawn = new ArrayList<>();
    private NoteDocument draft;
    private int pending = -1, size, color;
    Runnable selectionChanged;

    NoteField(Context context, NoteDocument doc) {
        super(context);
        setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        setImeOptions(EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        setGravity(Gravity.TOP | Gravity.START);
        // Start is relative to each paragraph, not the interface locale. The stored
        // controls are physical left/center/right and are mapped per paragraph below.
        setTextAlignment(TEXT_ALIGNMENT_TEXT_START);
        setTextDirection(TEXT_DIRECTION_FIRST_STRONG_LTR);
        setBackgroundColor(0x00000000);
        setTextColor(NoteDocument.swatch(0));
        setTextSize(18);
        setLineSpacing(0, 1.25f);
        setFilters(new InputFilter[]{
                (source, start, end, dest, dstart, dend) -> {
                    if (end - start > NoteDocument.MAX_CHARS - (dest.length() - (dend - dstart))) {
                        // Never truncate a paste and then automatically save the truncated text.
                        post(() -> setError(context.getString(R.string.note_failed)));
                        return dest.subSequence(dstart, dend);
                    }
                    // Paste text literally; ignore URL, image, layout and other foreign formatting.
                    if (source instanceof Spanned) {
                        Spanned styled = (Spanned) source;
                        for (Object span : styled.getSpans(start, end, Object.class)) {
                            if ((span instanceof CharacterStyle || span instanceof ParagraphStyle)
                                    && (styled.getSpanFlags(span) & Spanned.SPAN_COMPOSING) == 0) {
                                return source.subSequence(start, end).toString();
                            }
                        }
                    }
                    return null;
                }});
        draft = doc;
        setText(doc.text);
        setSelection(0);
        addTextChangedListener(new Changes());
        drawStyles();
    }

    NoteDocument document() {
        if (!draft.text.contentEquals(getText())) throw new IllegalStateException();
        return draft;
    }

    private int start() {
        return Math.max(0, Math.min(getSelectionStart(), getSelectionEnd()));
    }

    private int end() {
        return Math.max(0, Math.max(getSelectionStart(), getSelectionEnd()));
    }

    int alignment() {
        return draft.alignAt(Math.min(start(), draft.text.length()));
    }

    private int selectedIndex() {
        int index = start() == end() ? start() - 1 : start();
        return Math.max(0, Math.min(index, draft.text.length() - 1));
    }

    int selectedSize() {
        if (pending >= 0) return size;
        return draft.text.isEmpty() ? 4 : draft.sizeAt(selectedIndex());
    }

    int selectedColor() {
        if (pending >= 0) return color;
        return draft.text.isEmpty() ? 0 : draft.colorIndexAt(selectedIndex());
    }

    void align() {
        draft = document().cycle(start(), end());
        drawStyles();
    }

    void size(int value) {
        if (start() == end()) {
            prepareCaret();
            size = value;
            selectionChanged.run();
        } else {
            draft = document().size(start(), end(), value);
            drawStyles();
        }
    }

    void color(int value) {
        if (start() == end()) {
            prepareCaret();
            color = value;
            selectionChanged.run();
        } else {
            draft = document().color(start(), end(), value);
            drawStyles();
        }
    }

    private void prepareCaret() {
        if (pending == start()) return;
        size = selectedSize();
        color = selectedColor();
        pending = start();
    }

    @Override protected void onSelectionChanged(int start, int end) {
        super.onSelectionChanged(start, end);
        if (start != end || start != pending) pending = -1;
        if (selectionChanged != null) selectionChanged.run();
    }

    // Register only after initialization: TextView itself has an onTextChanged hook
    // which may run before our constructor has initialized the document.
    private final class Changes implements TextWatcher {
        private int insertionSize, insertionColor;

        @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            // Capture the typing style before the IME moves the caret.
            if (start == pending && count == 0) {
                insertionSize = size;
                insertionColor = color;
            } else if (!draft.text.isEmpty() && start <= draft.text.length()) {
                int index = count == 0 ? Math.max(0, start - 1) : start;
                insertionSize = draft.sizeAt(index);
                insertionColor = draft.colorIndexAt(index);
            } else {
                insertionSize = 4;
                insertionColor = 0;
            }
        }

        @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
            pending = -1;
            if (!draft.text.contentEquals(s)) {
                draft = draft.input(s, start, before, count, insertionSize, insertionColor);
            }
        }

        @Override public void afterTextChanged(Editable s) {
            drawStyles();
        }
    }

    private void drawStyles() {
        Editable editable = getText();
        for (Object span : drawn) editable.removeSpan(span);
        drawn.clear();
        for (int i = 0; i < draft.text.length(); ) {
            int end = draft.styleEnd(i);
            if (draft.colorIndexAt(i) != 0) {
                apply(editable, new ForegroundColorSpan(draft.colorAt(i)), i, end);
            }
            if (draft.sizeAt(i) != 4) {
                apply(editable, new RelativeSizeSpan(draft.sizeAt(i) == 5 ? 24f / 18 : 32f / 18), i, end);
            }
            i = end;
        }
        int line = 0;
        StaticLayout directions = null;
        for (int i = 0; i < draft.text.length(); ) {
            int newline = draft.text.indexOf('\n', i);
            int end = newline == -1 ? draft.text.length() : newline + 1;
            int alignment = draft.block(line++);
            Layout.Alignment direction = Layout.Alignment.ALIGN_CENTER;
            if (alignment != NoteDocument.CENTER) {
                if (directions == null) {
                    // Measure the same current text as the editable layout, which may not
                    // have reflowed yet. Do not guess the platform's bidi behavior from
                    // Java's Bidi or an SDK level (e.g. an embedded CR isn't always a break).
                    // Width affects wrapping, not the measured paragraph direction.
                    directions = StaticLayout.Builder.obtain(editable, 0, editable.length(),
                                    getPaint(), 1 << 20)
                            .setTextDirection(TextDirectionHeuristics.FIRSTSTRONG_LTR)
                            .build();
                }
                boolean rtl = directions.getParagraphDirection(directions.getLineForOffset(i))
                        == Layout.DIR_RIGHT_TO_LEFT;
                direction = (alignment == NoteDocument.RIGHT) != rtl
                        ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
            }
            if (direction != Layout.Alignment.ALIGN_NORMAL) {
                apply(editable, new AlignmentSpan.Standard(direction), i, end);
            }
            i = end;
        }
        if (selectionChanged != null) selectionChanged.run();
    }

    private void apply(Editable editable, Object span, int start, int end) {
        editable.setSpan(span, start, end, FLAGS);
        drawn.add(span);
    }
}
