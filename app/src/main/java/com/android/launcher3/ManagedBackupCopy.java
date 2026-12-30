package com.android.launcher3;

import org.mimikko.launcher.planner.ManagedNotesArchive;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PushbackInputStream;
import java.nio.ByteBuffer;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

/**
 * Private maintained MMD9 envelope. One existing desktop copy (optional) and one ordinary
 * MNB1 Notes payload. This is not the legacy .shed format and is never an external document.
 */
final class ManagedBackupCopy {
    private static final int DESKTOP = DesktopSnapshot.BOTH | DesktopSnapshot.WALLPAPER;
    private static final int ALL = DESKTOP | DesktopSnapshot.NOTES;
    private static final int HEADER = 4 + 1 + 4 + 4;
    private static final int DIGEST = 32;
    private static final int MIN_NOTES_BYTES = 7 + DIGEST;
    final DesktopSnapshot desktop;
    final ManagedNotesArchive notes;
    final int sections;

    ManagedBackupCopy(DesktopSnapshot desktop, ManagedNotesArchive notes) throws IOException {
        if (desktop == null && notes == null
                || desktop != null && (desktop.sections == 0 || (desktop.sections & ~DESKTOP) != 0)) {
            throw new IOException("Invalid managed categories");
        }
        this.desktop = desktop;
        this.notes = notes;
        sections = (desktop == null ? 0 : desktop.sections) | (notes == null ? 0 : DesktopSnapshot.NOTES);
    }

    ManagedBackupCopy select(int selected) throws IOException {
        if (selected == 0 || (sections & selected) != selected) throw new IOException("Unavailable selection");
        if (selected == sections) return this;
        int scope = selected & DESKTOP;
        return new ManagedBackupCopy(scope == 0 ? null : desktop.select(scope),
                (selected & DesktopSnapshot.NOTES) == 0 ? null : notes);
    }

    byte[] encode() throws IOException {
        if (notes == null) return desktop.encode(); // The old seven scopes are byte-identical.
        byte[] d = desktop == null ? new byte[0] : desktop.encode();
        byte[] n = notes.encode();
        if (!validLengths(sections, d.length, n.length)) throw new IOException("Invalid private copy lengths");
        byte[] body = body(sections, d, n);
        return ByteBuffer.allocate(body.length + DIGEST).put(body).put(hash(body)).array();
    }

    private static boolean validLengths(int mask, int desktop, int notes) {
        return (mask & ~ALL) == 0 && (mask & DesktopSnapshot.NOTES) != 0
                && ((mask & DESKTOP) == 0 ? desktop == 0
                        : desktop >= 8 + DIGEST && desktop <= DesktopSnapshot.MAX_DESKTOP_COPY)
                && notes >= MIN_NOTES_BYTES && notes <= ManagedNotesArchive.MAX_BYTES;
    }

    /** Only an advisory shelf label. Never read the Notes payload here. */
    static int declaredSections(InputStream source, long size) throws IOException {
        DataInputStream in = new DataInputStream(source);
        int signature = in.readInt();
        if (signature != DesktopSnapshot.PRIVATE_NOTES_ENVELOPE) {
            return DesktopSnapshot.declaredSections(prefixed(signature, in), size);
        }
        int mask = in.readUnsignedByte(), desktop = in.readInt(), notes = in.readInt();
        return validLengths(mask, desktop, notes) && size == HEADER + (long) desktop + notes + DIGEST
                ? mask : 0;
    }

    /** Explicit private shelf inspection only. Ordinary readers reject MMD9 at its signature. */
    static ManagedBackupCopy read(InputStream source) throws IOException {
        DataInputStream in = new DataInputStream(source);
        int signature = in.readInt();
        if (signature != DesktopSnapshot.PRIVATE_NOTES_ENVELOPE) {
            return new ManagedBackupCopy(DesktopSnapshot.read(prefixed(signature, in)), null);
        }
        int mask = in.readUnsignedByte(), desktop = in.readInt(), notes = in.readInt();
        if (!validLengths(mask, desktop, notes)) throw new IOException("Invalid private copy lengths");
        byte[] d = new byte[desktop], n = new byte[notes], digest = new byte[DIGEST];
        readExact(in, d);
        readExact(in, n);
        readExact(in, digest);
        if (in.read() != -1 || !MessageDigest.isEqual(hash(body(mask, d, n)), digest)) {
            throw new IOException("Damaged private copy");
        }
        DesktopSnapshot child = null;
        if (desktop != 0) {
            child = DesktopSnapshot.read(new ByteArrayInputStream(d));
            if (child.sections != (mask & DESKTOP) || !Arrays.equals(d, child.encode())) {
                throw new IOException("Invalid private desktop child");
            }
        }
        return new ManagedBackupCopy(child, ManagedNotesArchive.decode(n));
    }

    private static InputStream prefixed(int signature, InputStream rest) throws IOException {
        PushbackInputStream source = new PushbackInputStream(rest, 4);
        source.unread(ByteBuffer.allocate(4).putInt(signature).array());
        return source;
    }

    private static byte[] body(int sections, byte[] desktop, byte[] notes) {
        return ByteBuffer.allocate(HEADER + desktop.length + notes.length)
                .putInt(DesktopSnapshot.PRIVATE_NOTES_ENVELOPE).put((byte) sections)
                .putInt(desktop.length).putInt(notes.length).put(desktop).put(notes).array();
    }

    private static void readExact(InputStream in, byte[] bytes) throws IOException {
        for (int done = 0; done < bytes.length;) {
            int count = in.read(bytes, done, bytes.length - done);
            if (count <= 0) throw new IOException("Incomplete private copy");
            done += count;
        }
    }

    private static byte[] hash(byte[] data) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(data);
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
