package org.mimikko.launcher.planner;

import java.util.ArrayList;
import java.util.List;

/** Editable copy of the v19 todo document. The journal title is separate from row zero. */
final class TodoDocument {
    static final int ROW_LIMIT = -1, REPLY_LIMIT = -2;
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

    /** Snapshot the saved live model, independently of any normalized journal copy. */
    TodoDocument committed(String modelTitle) {
        title = modelTitle;
        return copy();
    }

    boolean sameEdits(TodoDocument other) {
        return sameEdits(other, title);
    }

    boolean sameEdits(TodoDocument other, String effectiveTitle) {
        if (!effectiveTitle.equals(other.title) || rows.size() != other.rows.size()) return false;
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

    /** The original Enter handler matches the entire active row, not the caret prefix.
     * It prepends entries in reverse order, so the first allocated ID (focus) is last. */
    int enter(int index, String[] rules) {
        String text = rows.get(index).content;
        for (String rule : rules) {
            String[] fields = rule.split("\\|", -1);
            if (fields.length < 3 || fields[1].isEmpty()) continue;
            String key = fields[1];
            boolean matched = ("contains".equals(fields[0]) && text.contains(key))
                    || ("prefix".equals(fields[0]) && text.startsWith(key))
                    || ("exact".equals(fields[0]) && text.equals(key));
            if (!matched) continue;
            int count = fields.length - 2;
            if (count > MAX_ROWS - rows.size()) return ROW_LIMIT;
            int remaining = MAX_CHARS;
            for (Row row : rows) remaining -= row.content.length();
            for (int i = 2; i < fields.length; i++) remaining -= fields[i].length();
            if (remaining < 0) return REPLY_LIMIT;
            for (int i = 2; i < fields.length; i++) {
                rows.add(index + i - 1, new Row(fields[i], false, 1));
            }
            return index + count;
        }
        return rows.size() < MAX_ROWS ? insertAfter(index) : ROW_LIMIT;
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

    /** Original JavaScript requestContent tests the concatenated rows with trim().
     * Keep that no-write result separate from stricter journal write validation. */
    boolean documentEmpty() {
        for (Row row : rows) {
            for (int i = 0; i < row.content.length(); i++) {
                char c = row.content.charAt(i);
                if (!(c >= 0x9 && c <= 0xd || c == 0x20 || c == 0xa0 || c == 0x1680
                        || c >= 0x2000 && c <= 0x200a || c == 0x2028 || c == 0x2029
                        || c == 0x202f || c == 0x205f || c == 0x3000 || c == 0xfeff)) return false;
            }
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
