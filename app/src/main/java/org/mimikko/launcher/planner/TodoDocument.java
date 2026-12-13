package org.mimikko.launcher.planner;

import java.util.ArrayList;
import java.util.List;

/** Editable copy of the v19 todo document. The journal title is separate from row zero. */
final class TodoDocument {
    static final int MAX_ROWS = 128;
    static final int MAX_CHARS = 65536;

    static final class Row {
        String content;
        boolean completed;
        int requiredRows;

        Row(String content, boolean completed, int requiredRows) {
            this.content = content;
            this.completed = completed;
            this.requiredRows = requiredRows;
        }
    }

    final List<Row> rows = new ArrayList<>();
    String title = "";
    int viewport;

    static TodoDocument empty() {
        TodoDocument doc = new TodoDocument();
        doc.rows.add(new Row("", false, 1));
        return doc;
    }

    static TodoDocument legacy(Reminder row) {
        if (row.kind != Reminder.Kind.TODO) throw new IllegalArgumentException();
        TodoDocument doc = new TodoDocument();
        doc.rows.add(new Row(row.text, row.state == Reminder.State.DONE, 1));
        return doc;
    }

    TodoDocument copy() {
        TodoDocument doc = new TodoDocument();
        doc.title = title;
        doc.viewport = viewport;
        for (Row row : rows) doc.rows.add(new Row(row.content, row.completed, row.requiredRows));
        return doc;
    }

    /** A pause can commit without closing the editor. Reopen would read this exact journal title. */
    TodoDocument committed(String resolvedTitle) {
        title = resolvedTitle;
        return copy();
    }

    boolean sameEdits(TodoDocument other) {
        if (!title.equals(other.title) || rows.size() != other.rows.size()) return false;
        for (int i = 0; i < rows.size(); i++) {
            Row a = rows.get(i), b = other.rows.get(i);
            if (!a.content.equals(b.content) || a.completed != b.completed) return false;
        }
        return true; // Ignore reflow alone, especially when opening a legacy text entry.
    }

    int insertAfter(int index) {
        if (rows.size() >= MAX_ROWS) throw new IllegalStateException();
        rows.add(index + 1, new Row("", false, 1));
        return index + 1;
    }

    int remove(int index) {
        rows.remove(index);
        if (rows.isEmpty()) rows.add(new Row("", false, 1));
        return Math.max(0, index - 1);
    }

    private static boolean whitespace(String text) {
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (!Character.isWhitespace(c) && !Character.isSpaceChar(c) && c != '\ufeff') return false;
        }
        return true;
    }

    boolean blank() {
        for (Row row : rows) if (!whitespace(row.content)) return false;
        return true;
    }

    String displayTitle() {
        if (blank()) throw new IllegalArgumentException();
        String name = title.isEmpty() ? rows.get(0).content : title;
        if (whitespace(name) || name.length() > 1024) throw new IllegalArgumentException();
        return name;
    }
}
