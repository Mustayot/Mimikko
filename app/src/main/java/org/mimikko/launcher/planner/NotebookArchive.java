package org.mimikko.launcher.planner;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** MNB1, a standalone local Notes copy. Never decode legacy .shed or DesktopSnapshot here. */
final class NotebookArchive {
    static final int MAX_BYTES = 2 * 1024 * 1024;
    static final int ITEM_LIMIT = 128;
    static final int FOLDER = 0, MEMO = 1, CHECKLIST = 2;
    // Wire discriminator only: older readers reject this row instead of silently
    // losing it; archives without an erased Memo remain byte-for-byte MNB1.
    private static final int ERASED_MEMO = 3;
    private static final int MAGIC = 0x4d4e4201;
    private static final int NOTES = 8;
    private static final int HASH_BYTES = 32;
    private static final int MAX_ROWS = ITEM_LIMIT + FolderIndex.LIMIT;
    private static final int TITLE_BYTES = 4096;
    private static final int DOCUMENT_BYTES = 384 * 1024;
    static final int MAX_DEPTH = 32;

    static final class Task {
        final String text;
        final boolean done;

        Task(String text, boolean done) {
            if (text == null || text.length() > TodoDocument.MAX_CHARS || text.indexOf(0) >= 0) {
                throw new IllegalArgumentException();
            }
            this.text = text;
            this.done = done;
        }
    }

    static final class Entry {
        final int kind, parent;
        final String title, memo;
        final boolean erased;
        final List<Task> tasks;

        private Entry(int kind, int parent, String title, String memo, List<Task> tasks) {
            this(kind, parent, title, memo, tasks, false);
        }

        private Entry(int kind, int parent, String title, String memo, List<Task> tasks, boolean erased) {
            if (title == null || (!erased && title.trim().isEmpty()) || title.length() > 1024 || title.indexOf(0) >= 0) {
                throw new IllegalArgumentException();
            }
            this.kind = kind;
            this.parent = parent;
            this.title = title;
            this.memo = memo;
            this.tasks = tasks;
            this.erased = erased;
        }

        static Entry folder(int parent, String title) {
            return new Entry(FOLDER, parent, title, null, Collections.emptyList());
        }

        static Entry memo(int parent, String title, String document) {
            if (title == null || title.trim().isEmpty() || document == null) throw new IllegalArgumentException();
            NoteDocument note = NoteDocument.decode(document);
            if (note.title().isEmpty() || !note.encode().equals(document)) throw new IllegalArgumentException();
            return new Entry(MEMO, parent, title, document, Collections.emptyList());
        }

        static Entry erasedMemo(int parent, String title, String document) {
            if (!erasedTitle(title) || document == null) throw new IllegalArgumentException();
            NoteDocument note = NoteDocument.decode(document);
            if (!note.title().isEmpty() || !document.equals(note.encode())) throw new IllegalArgumentException();
            return new Entry(MEMO, parent, title, document, Collections.emptyList(), true);
        }

        // The first segment is the original signed integer (including overflow).
        // A later move can append the existing nonblank resolver's positive suffix.
        private static boolean erasedTitle(String title) {
            if (title == null || title.length() > 1024) return false;
            int start = 0;
            try {
                while (start < title.length()) {
                    if (title.charAt(start) != '(') return false;
                    int end = title.indexOf(')', start + 1);
                    if (end < 0) return false;
                    String digits = title.substring(start + 1, end);
                    if (start == 0) {
                        if (!Integer.toString(Integer.parseInt(digits)).equals(digits)) return false;
                    } else {
                        long suffix = Long.parseLong(digits);
                        if (suffix <= 0 || !Long.toString(suffix).equals(digits)) return false;
                    }
                    start = end + 1;
                }
                return true;
            } catch (NumberFormatException invalid) {
                return false;
            }
        }

        static Entry checklist(int parent, String title, List<Task> tasks) {
            if (tasks == null || tasks.isEmpty() || tasks.size() > TodoDocument.MAX_ROWS) {
                throw new IllegalArgumentException();
            }
            int chars = 0;
            TodoDocument checklist = new TodoDocument();
            checklist.title = title;
            for (Task task : tasks) {
                if (task == null || (chars += task.text.length()) > TodoDocument.MAX_CHARS) {
                    throw new IllegalArgumentException();
                }
                checklist.rows.add(new TodoDocument.Row(task.text, task.done, 1));
            }
            checklist.displayTitle(); // Same blank/title checks as the maintained editor.
            return new Entry(CHECKLIST, parent, title, null, Collections.unmodifiableList(new ArrayList<>(tasks)));
        }
    }

    final List<Entry> entries;
    final int folders, memos, checklists, maxDepth;

    NotebookArchive(List<Entry> entries) {
        if (entries == null || entries.isEmpty() || entries.size() > MAX_ROWS) throw new IllegalArgumentException();
        List<Entry> copy = new ArrayList<>(entries);
        int[] roots = new int[copy.size() + 1];
        int[] depth = new int[roots.length];
        Set<String> foldersByParent = new HashSet<>();
        int folderCount = 0, memoCount = 0, checkCount = 0, deepest = 0;
        for (int i = 1; i <= copy.size(); i++) {
            Entry entry = copy.get(i - 1);
            if (entry == null) throw new IllegalArgumentException();
            int parent = entry.parent;
            if (parent == Notebook.MEMOS || parent == Notebook.CHECKLISTS) {
                roots[i] = parent;
                depth[i] = 1;
            } else if (parent > 0 && parent < i && copy.get(parent - 1).kind == FOLDER) {
                roots[i] = roots[parent];
                depth[i] = depth[parent] + 1;
            } else {
                throw new IllegalArgumentException();
            }
            if (depth[i] > MAX_DEPTH) throw new IllegalArgumentException();
            deepest = Math.max(deepest, depth[i]);
            if (entry.kind == FOLDER) {
                if (!foldersByParent.add(parent + "\n" + entry.title)) throw new IllegalArgumentException();
                folderCount++;
            } else if (entry.kind == MEMO && roots[i] == Notebook.MEMOS) {
                memoCount++;
            } else if (entry.kind == CHECKLIST && roots[i] == Notebook.CHECKLISTS) {
                checkCount++;
            } else {
                throw new IllegalArgumentException();
            }
        }
        if (folderCount > FolderIndex.LIMIT || memoCount + checkCount > ITEM_LIMIT) {
            throw new IllegalArgumentException();
        }
        this.entries = Collections.unmodifiableList(copy);
        folders = folderCount;
        memos = memoCount;
        checklists = checkCount;
        maxDepth = deepest;
    }

    byte[] encode() throws IOException {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream() {
            @Override public synchronized void write(int value) {
                guard(1);
                super.write(value);
            }

            @Override public synchronized void write(byte[] buffer, int offset, int length) {
                guard(length);
                super.write(buffer, offset, length);
            }

            private void guard(int length) {
                if (length < 0 || length > MAX_BYTES - HASH_BYTES - size()) throw new IllegalArgumentException();
            }
        };
        try (DataOutputStream output = new DataOutputStream(bytes)) {
            output.writeInt(MAGIC);
            output.writeByte(NOTES);
            output.writeShort(entries.size());
            for (Entry entry : entries) {
                output.writeByte(entry.erased ? ERASED_MEMO : entry.kind);
                output.writeShort(entry.parent);
                writeText(output, entry.title, TITLE_BYTES);
                if (entry.kind == MEMO) writeText(output, entry.memo, DOCUMENT_BYTES);
                if (entry.kind == CHECKLIST) {
                    output.writeShort(entry.tasks.size());
                    for (Task task : entry.tasks) {
                        output.writeByte(task.done ? 1 : 0);
                        writeText(output, task.text, DOCUMENT_BYTES);
                    }
                }
            }
        } catch (IllegalArgumentException tooLarge) {
            throw new IOException("Unsupported Notes backup size", tooLarge);
        }
        byte[] body = bytes.toByteArray();
        byte[] result = Arrays.copyOf(body, body.length + HASH_BYTES);
        System.arraycopy(hash(body, body.length), 0, result, body.length, HASH_BYTES);
        return result;
    }

    static NotebookArchive read(InputStream input) throws IOException {
        byte[] bytes = bounded(input);
        int length = bytes.length - HASH_BYTES;
        if (length < 7 || !MessageDigest.isEqual(hash(bytes, length),
                Arrays.copyOfRange(bytes, length, bytes.length))) throw new IOException("Invalid Notes backup");
        try (DataInputStream in = new DataInputStream(new ByteArrayInputStream(bytes, 0, length))) {
            if (in.readInt() != MAGIC || in.readUnsignedByte() != NOTES) throw new IOException("Unsupported Notes backup");
            int count = in.readUnsignedShort();
            if (count == 0 || count > MAX_ROWS) throw new IOException("Invalid Notes record count");
            List<Entry> entries = new ArrayList<>();
            for (int i = 0; i < count; i++) {
                int kind = in.readUnsignedByte();
                int parent = in.readShort();
                String title = readText(in, TITLE_BYTES);
                if (kind == FOLDER) entries.add(Entry.folder(parent, title));
                else if (kind == MEMO) entries.add(Entry.memo(parent, title, readText(in, DOCUMENT_BYTES)));
                else if (kind == ERASED_MEMO) entries.add(Entry.erasedMemo(parent, title, readText(in, DOCUMENT_BYTES)));
                else if (kind == CHECKLIST) {
                    int rows = in.readUnsignedShort();
                    if (rows == 0 || rows > TodoDocument.MAX_ROWS) throw new IOException("Invalid checklist size");
                    List<Task> tasks = new ArrayList<>();
                    int chars = 0;
                    for (int j = 0; j < rows; j++) {
                        int done = in.readUnsignedByte();
                        if (done > 1) throw new IOException("Invalid checklist state");
                        String text = readText(in, DOCUMENT_BYTES);
                        if ((chars += text.length()) > TodoDocument.MAX_CHARS) throw new IOException("Checklist too large");
                        tasks.add(new Task(text, done == 1));
                    }
                    entries.add(Entry.checklist(parent, title, tasks));
                } else throw new IOException("Unsupported Notes record");
            }
            if (in.read() != -1) throw new IOException("Extra Notes data");
            return new NotebookArchive(entries);
        } catch (IllegalArgumentException invalid) {
            throw new IOException("Invalid Notes records", invalid);
        }
    }

    private static byte[] bounded(InputStream source) throws IOException {
        if (source == null) throw new IOException("Missing Notes document");
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int count;
        while ((count = source.read(buffer)) != -1) {
            if (count == 0 || count > MAX_BYTES - bytes.size()) throw new IOException("Notes backup too large");
            bytes.write(buffer, 0, count);
        }
        return bytes.toByteArray();
    }

    private static void writeText(DataOutputStream output, String value, int max) throws IOException {
        ByteBuffer encoded = StandardCharsets.UTF_8.newEncoder().encode(CharBuffer.wrap(value));
        if (encoded.remaining() > max) throw new IOException("Unsupported Notes field size");
        byte[] bytes = new byte[encoded.remaining()];
        encoded.get(bytes);
        output.writeInt(bytes.length);
        output.write(bytes);
    }

    private static String readText(DataInputStream input, int max) throws IOException {
        int size = input.readInt();
        if (size < 0 || size > max || size > input.available()) throw new IOException("Invalid Notes field size");
        byte[] field = new byte[size];
        input.readFully(field);
        return StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(field)).toString();
    }

    private static byte[] hash(byte[] bytes, int size) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            digest.update(bytes, 0, size);
            return digest.digest();
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
