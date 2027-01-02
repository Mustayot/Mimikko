package com.android.launcher3;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/** Selective local copies. Never deserialize intents, profile serials, host IDs or provider content. */
final class DesktopSnapshot {
    static final int CLASSIC = 1;
    static final int DOCK_TINT = 2;
    static final int REVERSE = 4;
    static final int FAST_SCROLL = 8;
    static final int TOOLS_FIRST = 16;
    static final int HIDE_BIRD = 32;
    static final int WARM = 64;
    static final int FLOAT = 128;
    static final int DOCK = -1;
    static final int LIMIT = 512;
    static final int HOME = 1;
    static final int SETTINGS = 2;
    static final int BOTH = HOME | SETTINGS;
    static final int WALLPAPER = 4;
    static final int NOTES = 8;
    static final int PRIVATE_NOTES_ENVELOPE = 0x4d4d4409;
    private static final int MANAGED_MIXED = 0x4d4d4404;
    private static final int PRESENT_SETTINGS = 0x4d4d4405;
    private static final int MIXED_WITH_OPTIONS = 0x4d4d4406;
    private static final int LAB_SETTINGS = 0x4d4d4407;
    private static final int MIXED_WITH_LAB = 0x4d4d4408;
    private static final int WEBP_IMAGE = 0x4d4d440a;
    private static final int WEBP_MIXED = 0x4d4d440b;
    private static final int MENU_SETTINGS = 0x4d4d440c;
    private static final int MIXED_WITH_MENU = 0x4d4d440d;
    private static final int WEBP_WITH_MENU = 0x4d4d440e;
    private static final int GRID_SETTINGS = 0x4d4d440f;
    private static final int MIXED_WITH_GRID = 0x4d4d4410;
    private static final int WEBP_WITH_GRID = 0x4d4d4411;
    private static final int REPEATED_PINS = 0x4d4d4412;
    private static final int MIXED_REPEATED = 0x4d4d4413;
    private static final int WEBP_REPEATED = 0x4d4d4414;
    private static final int IMAGE_FILE = 0x4d4d4403;
    private static final int MAX_IMAGE = 2 * 1024 * 1024;
    private static final int FULL = 0x4d4d4401;
    private static final int PARTIAL = 0x4d4d4402;
    private static final int DIGEST = 32;
    private static final int LEGACY_MAX_BYTES = 17 + LIMIT * (DIGEST + 3) + DIGEST;
    private static final int MENU_MAX_BYTES = 21 + LIMIT * (DIGEST + 3) + DIGEST;
    private static final int MAX_BYTES = 22 + LIMIT * (DIGEST + 3) + DIGEST;
    static final int MAX_DESKTOP_COPY = 12 + MAX_BYTES + 8 + MAX_IMAGE + 2 * DIGEST;

    /** Fixed wire bits; absent means leave the destination alone, not reset to a default. */
    static final class Options {
        static final int ICON = 1, LABEL = 2, COLUMNS = 4, EFFECT = 8, COMPANION_SCROLL = 16;
        static final int WALLPAPER_SCROLL = 32, LIGHT_WALLPAPER = 64;
        static final int MENU_VERSION = 128, MENU_SPEED = 256, MENU_LABELS = 512;
        private static final int LAB = WALLPAPER_SCROLL | LIGHT_WALLPAPER;
        static final int MENU = MENU_VERSION | MENU_SPEED | MENU_LABELS;
        static final int ALL = 31 | LAB | MENU, LAST = MENU_LABELS;
        static final Options EMPTY = new Options(0, new int[10]);
        final int mask;
        private final int[] values;

        private Options(int mask, int[] values) {
            this.mask = mask;
            this.values = values;
        }

        int value(int bit, int fallback) {
            return (mask & bit) == 0 ? fallback : values[Integer.numberOfTrailingZeros(bit)];
        }

        Options with(int bit, int value) {
            boolean valid;
            switch (bit) {
                case ICON: case LABEL: valid = value >= 75 && value <= 125; break;
                case COLUMNS: valid = value >= 3 && value <= 5; break;
                case EFFECT: valid = (value >= 0 && value <= 4) || value == 7 || value == 8; break;
                case MENU_SPEED: valid = value >= 0 && value <= 2; break;
                case MENU_VERSION: case MENU_LABELS:
                case COMPANION_SCROLL: case WALLPAPER_SCROLL: case LIGHT_WALLPAPER:
                    valid = value == 0 || value == 1;
                    break;
                default: valid = false;
            }
            if (!valid) throw new IllegalArgumentException("Invalid desktop option");
            int[] copy = values.clone();
            copy[Integer.numberOfTrailingZeros(bit)] = value;
            return new Options(mask | bit, copy);
        }
    }

    static final class Spot {
        final int page, x, y;
        final String fingerprint;

        Spot(String component, int page, int x, int y) {
            this(hash(component.getBytes(StandardCharsets.UTF_8)), page, x, y);
        }

        /** Local review/assignment key: digest and exact coordinate, never a native row ID. */
        String key() {
            return fingerprint + (char) (page - DOCK) + (char) x + (char) y;
        }

        private Spot(byte[] digest, int page, int x, int y) {
            this.fingerprint = new String(digest, StandardCharsets.ISO_8859_1);
            this.page = page;
            this.x = x;
            this.y = y;
        }
    }

    // ISO-8859-1 digest chars compare as unsigned bytes; the coordinate order is page,x,y.
    static final Comparator<Spot> SPOT_ORDER = Comparator.comparing((Spot spot) -> spot.fingerprint)
            .thenComparingInt(spot -> spot.page).thenComparingInt(spot -> spot.x)
            .thenComparingInt(spot -> spot.y);

    final int sections;
    final Options options;
    final int flags;
    // Zero means absent, not the original default choice. The six wire IDs are fixed.
    final int gridId;
    final boolean needsWidgets;
    private byte[] wallpaper;
    final Map<String, Spot> spots = new LinkedHashMap<>();

    DesktopSnapshot(int flags, boolean needsWidgets) {
        this(BOTH, flags, needsWidgets, Options.EMPTY);
    }

    DesktopSnapshot(int flags, boolean needsWidgets, Options options) {
        this(BOTH, flags, needsWidgets, options, 0);
    }

    DesktopSnapshot(int flags, boolean needsWidgets, Options options, int gridId) {
        this(BOTH, flags, needsWidgets, options, gridId);
    }

    private DesktopSnapshot(int sections, int flags, boolean needsWidgets, Options options) {
        this(sections, flags, needsWidgets, options, 0);
    }

    private DesktopSnapshot(int sections, int flags, boolean needsWidgets, Options options, int gridId) {
        if (gridId < 0 || gridId > 6 || (gridId != 0 && (sections & SETTINGS) == 0)) {
            throw new IllegalArgumentException("Invalid selected desktop grid");
        }
        this.gridId = gridId;
        this.options = options;
        this.sections = sections;
        this.flags = flags;
        this.needsWidgets = needsWidgets;
    }

    static DesktopSnapshot wallpaper(byte[] pixels) throws IOException {
        WallpaperImageFormat.of(pixels, MAX_IMAGE);
        DesktopSnapshot file = new DesktopSnapshot(WALLPAPER, 0, false, Options.EMPTY);
        file.wallpaper = pixels.clone();
        return file;
    }

    byte[] wallpaperBytes() throws IOException {
        if (wallpaper == null) throw new IOException("No wallpaper in this copy");
        return wallpaper.clone();
    }

    boolean includes(int section) {
        return (sections & section) == section;
    }

    // A widget reminder is advice, not transferable state.
    int restorableSections(Set<String> matchedPositions) {
        return Collections.disjoint(spots.keySet(), matchedPositions) ? sections & ~HOME : sections;
    }

    DesktopSnapshot select(int selected) throws IOException {
        if (selected == 0 || !includes(selected)) throw new IOException("Unavailable selection");
        if (selected == sections) return this;
        boolean home = (selected & HOME) != 0;
        DesktopSnapshot subset = new DesktopSnapshot(selected, (selected & SETTINGS) != 0 ? flags : 0,
                home && needsWidgets, (selected & SETTINGS) != 0 ? options : Options.EMPTY,
                (selected & SETTINGS) != 0 ? gridId : 0);
        if (home) subset.spots.putAll(spots);
        if ((selected & WALLPAPER) != 0) subset.wallpaper = wallpaper;
        return subset;
    }

    static DesktopSnapshot combine(DesktopSnapshot desktop, DesktopSnapshot image) throws IOException {
        if (desktop.sections == 0 || (desktop.sections & ~BOTH) != 0 || image.sections != WALLPAPER) {
            throw new IOException("Invalid managed categories");
        }
        DesktopSnapshot result = new DesktopSnapshot(desktop.sections | WALLPAPER,
                desktop.flags, desktop.needsWidgets, desktop.options, desktop.gridId);
        result.spots.putAll(desktop.spots);
        result.wallpaper = image.wallpaper;
        return result;
    }

    void add(Spot spot) throws IOException {
        if (!includes(HOME) || spots.size() >= LIMIT
                || spot.page < DOCK || spot.page > 127 || spot.x < 0 || spot.x > 63
                || spot.y < 0 || spot.y > 63 || (spot.page == DOCK && spot.y != 0)) {
            throw new IOException("Invalid position");
        }
        for (Spot other : spots.values()) {
            if (other.page == spot.page && other.x == spot.x && other.y == spot.y) {
                throw new IOException("Duplicate position");
            }
        }
        spots.put(spot.key(), spot);
    }

    boolean repeatedPins() {
        Set<String> seen = new HashSet<>();
        for (Spot spot : spots.values()) if (!seen.add(spot.fingerprint)) return true;
        return false;
    }

    byte[] encode() throws IOException {
        if (includes(WALLPAPER) && sections != WALLPAPER) {
            byte[] desktop = select(sections & BOTH).encode();
            byte[] image = select(WALLPAPER).encode();
            boolean webp = ByteBuffer.wrap(image).getInt() == WEBP_IMAGE;
            int envelope = repeatedPins() ? (webp ? WEBP_REPEATED : MIXED_REPEATED)
                    : gridId != 0 ? (webp ? WEBP_WITH_GRID : MIXED_WITH_GRID)
                    : (options.mask & Options.MENU) != 0
                    ? (webp ? WEBP_WITH_MENU : MIXED_WITH_MENU)
                    : webp ? WEBP_MIXED : (options.mask & Options.LAB) != 0 ? MIXED_WITH_LAB
                    : options.mask != 0 ? MIXED_WITH_OPTIONS : MANAGED_MIXED;
            byte[] body = mixedBody(envelope, desktop, image);
            return ByteBuffer.allocate(body.length + DIGEST).put(body).put(hash(body)).array();
        }
        if (sections == WALLPAPER) {
            byte[] body = imageBody(imageVersion(wallpaper), wallpaper);
            return ByteBuffer.allocate(body.length + DIGEST).put(body).put(hash(body)).array();
        }
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        DataOutputStream out = new DataOutputStream(bytes);
        if (flags < 0 || flags > 255 || spots.size() > LIMIT || (!includes(HOME) && !spots.isEmpty())) {
            throw new IOException("Invalid snapshot");
        }
        boolean repeated = repeatedPins();
        int signature = repeated ? REPEATED_PINS : gridId != 0 ? GRID_SETTINGS : (options.mask & Options.MENU) != 0 ? MENU_SETTINGS
                : (options.mask & Options.LAB) != 0 ? LAB_SETTINGS
                : options.mask != 0 ? PRESENT_SETTINGS : sections == BOTH ? FULL : PARTIAL;
        out.writeInt(signature);
        if (repeated || gridId != 0 || options.mask != 0 || sections != BOTH) out.writeByte(sections);
        if (repeated || gridId != 0 || options.mask != 0) {
            if (repeated || signature == MENU_SETTINGS || signature == GRID_SETTINGS) out.writeShort(options.mask);
            else out.writeByte(options.mask);
            for (int bit = 1; bit <= Options.LAST; bit <<= 1) {
                if ((options.mask & bit) != 0) out.writeByte(options.value(bit, 0));
            }
        }
        if (repeated || signature == GRID_SETTINGS) out.writeByte(gridId);
        out.writeByte(flags);
        out.writeBoolean(needsWidgets);
        out.writeShort(spots.size());
        List<Spot> ordered = new ArrayList<>(spots.values());
        if (repeated) ordered.sort(SPOT_ORDER);
        for (Spot spot : ordered) {
            out.write(spot.fingerprint.getBytes(StandardCharsets.ISO_8859_1));
            out.writeByte(spot.page);
            out.writeByte(spot.x);
            out.writeByte(spot.y);
        }
        out.write(hash(bytes.toByteArray()));
        return bytes.toByteArray();
    }

    /** A bounded list label only, never proof the record can be restored or shared. */
    static int declaredSections(InputStream source, long size) throws IOException {
        DataInputStream in = new DataInputStream(source);
        int signature = in.readInt(), extra = 0;
        if (signature == IMAGE_FILE || signature == WEBP_IMAGE) return size >= 12 + DIGEST && size <= 8 + MAX_IMAGE + DIGEST ? WALLPAPER : 0;
        if (isMixed(signature)) {
            int envelope = signature;
            int desktopSize = in.readInt(), imageSize = in.readInt();
            if (desktopSize < 8 + DIGEST || desktopSize > MAX_BYTES || imageSize < 12 + DIGEST
                    || imageSize > 8 + MAX_IMAGE + DIGEST || size != 12L + desktopSize + imageSize + DIGEST) return 0;
            extra = WALLPAPER;
            size = desktopSize;
            signature = in.readInt();
            if (!matchesEnvelope(envelope, signature)) return 0;
        }
        if (size < 8 + DIGEST || size > ((signature == GRID_SETTINGS || signature == REPEATED_PINS) ? MAX_BYTES : signature == MENU_SETTINGS
                ? MENU_MAX_BYTES : LEGACY_MAX_BYTES)) return 0;
        if (signature == FULL) return BOTH | extra;
        if (signature == REPEATED_PINS) {
            int desktop = in.readUnsignedByte();
            return (desktop == HOME || desktop == BOTH)
                    && size >= 12 + 2 * (DIGEST + 3) + DIGEST ? desktop | extra : 0;
        }
        if (signature == PRESENT_SETTINGS || signature == LAB_SETTINGS || signature == MENU_SETTINGS
                || signature == GRID_SETTINGS) {
            int desktop = in.readUnsignedByte();
            return (desktop == BOTH || desktop == SETTINGS) && size >= (signature == GRID_SETTINGS || signature == MENU_SETTINGS ? 12 : 11) + DIGEST ? desktop | extra : 0;
        }
        if (signature != PARTIAL) return 0;
        int desktop = in.readUnsignedByte();
        return desktop == HOME || desktop == SETTINGS ? desktop | extra : 0;
    }

    static DesktopSnapshot read(InputStream source) throws IOException {
        DataInputStream wire = new DataInputStream(source);
        int signature = wire.readInt();
        // An ordinary/external desktop reader must not consume a private Notes payload.
        if (signature == PRIVATE_NOTES_ENVELOPE) throw new IOException("Private Notes copy");
        if (isMixed(signature)) return readMixed(wire, signature);
        if (signature == IMAGE_FILE || signature == WEBP_IMAGE) return readImage(wire, signature);
        byte[] data = new byte[MAX_BYTES + 1];
        ByteBuffer.wrap(data).putInt(signature);
        int size = Integer.BYTES;
        while (size < data.length) {
            int count = source.read(data, size, data.length - size);
            if (count < 0) break;
            if (count == 0) throw new IOException("No data");
            size += count;
        }
        if (size < 8 + DIGEST || size > MAX_BYTES
                || !Arrays.equals(hash(Arrays.copyOf(data, size - DIGEST)),
                        Arrays.copyOfRange(data, size - DIGEST, size))) {
            throw new IOException("Damaged snapshot");
        }
        DataInputStream in = new DataInputStream(new ByteArrayInputStream(data, 0, size - DIGEST));
        int version = in.readInt();
        int sections = BOTH;
        Options options = Options.EMPTY;
        int gridId = 0;
        if (version == PRESENT_SETTINGS || version == LAB_SETTINGS || version == MENU_SETTINGS
                || version == GRID_SETTINGS || version == REPEATED_PINS) {
            sections = in.readUnsignedByte();
            int mask = version == MENU_SETTINGS || version == GRID_SETTINGS || version == REPEATED_PINS ? in.readUnsignedShort() : in.readUnsignedByte();
            int canonical = (mask & Options.MENU) != 0 ? MENU_SETTINGS
                    : (mask & Options.LAB) != 0 ? LAB_SETTINGS : PRESENT_SETTINGS;
            if ((version == REPEATED_PINS
                    ? sections != BOTH && (sections != HOME || mask != 0)
                    : sections != BOTH && sections != SETTINGS)
                    || (mask & ~Options.ALL) != 0
                    || (version != GRID_SETTINGS && version != REPEATED_PINS
                            && (mask == 0 || version != canonical))) {
                throw new IOException("Invalid extended settings scope");
            }
            try {
                for (int bit = 1; bit <= Options.LAST; bit <<= 1) {
                    if ((mask & bit) != 0) options = options.with(bit, in.readUnsignedByte());
                }
            } catch (IllegalArgumentException malformed) {
                throw new IOException("Invalid extended setting", malformed);
            }
            if (version == GRID_SETTINGS || version == REPEATED_PINS) {
                gridId = in.readUnsignedByte();
                if ((version == GRID_SETTINGS && gridId < 1) || gridId > 6
                        || (sections == HOME && gridId != 0)) throw new IOException("Invalid selected desktop grid");
            }
        } else if (version == PARTIAL) {
            sections = in.readUnsignedByte();
            if (sections != HOME && sections != SETTINGS) throw new IOException("Bad selection");
        } else if (version != FULL) {
            throw new IOException("Unsupported version");
        }
        int flags = in.readUnsignedByte();
        int widgets = in.readUnsignedByte();
        int entries = in.readUnsignedShort();
        if (widgets > 1 || entries > LIMIT || entries * (DIGEST + 3) != in.available()) {
            throw new IOException("Bad header");
        }
        if ((sections == HOME && flags != 0) || (sections == SETTINGS && (entries != 0 || widgets != 0))) {
            throw new IOException("Unexpected section");
        }
        DesktopSnapshot result = new DesktopSnapshot(sections, flags, widgets == 1, options, gridId);
        Set<String> seen = new HashSet<>();
        Spot previous = null;
        boolean repeated = false;
        for (int i = 0; i < entries; i++) {
            byte[] digest = new byte[DIGEST];
            in.readFully(digest);
            Spot spot = new Spot(digest, in.readByte(), in.readUnsignedByte(), in.readUnsignedByte());
            boolean same = !seen.add(spot.fingerprint);
            repeated |= same;
            if ((version != REPEATED_PINS && same) || (version == REPEATED_PINS && previous != null
                    && SPOT_ORDER.compare(previous, spot) >= 0)) throw new IOException("Invalid repeated positions");
            result.add(spot);
            previous = spot;
        }
        if (version == REPEATED_PINS && !repeated) throw new IOException("Noncanonical repeated copy");
        return result;
    }

    private static boolean isMixed(int version) {
        return version == MIXED_REPEATED || version == WEBP_REPEATED
                || version == MIXED_WITH_GRID || version == WEBP_WITH_GRID
                || version == MIXED_WITH_MENU || version == WEBP_WITH_MENU || version == WEBP_MIXED || version == MANAGED_MIXED || version == MIXED_WITH_OPTIONS || version == MIXED_WITH_LAB;
    }

    private static boolean matchesEnvelope(int envelope, int desktop) {
        if (envelope == MIXED_REPEATED || envelope == WEBP_REPEATED) return desktop == REPEATED_PINS;
        if (envelope == MIXED_WITH_GRID || envelope == WEBP_WITH_GRID) return desktop == GRID_SETTINGS;
        if (envelope == MIXED_WITH_MENU || envelope == WEBP_WITH_MENU) return desktop == MENU_SETTINGS;
        if (envelope == WEBP_MIXED) return desktop == FULL || desktop == PARTIAL
                || desktop == LAB_SETTINGS || desktop == PRESENT_SETTINGS;
        if (envelope == MIXED_WITH_LAB) return desktop == LAB_SETTINGS;
        if (envelope == MIXED_WITH_OPTIONS) return desktop == PRESENT_SETTINGS;
        return envelope == MANAGED_MIXED && (desktop == FULL || desktop == PARTIAL);
    }

    private static byte[] mixedBody(int version, byte[] desktop, byte[] image) {
        return ByteBuffer.allocate(12 + desktop.length + image.length).putInt(version)
                .putInt(desktop.length).putInt(image.length).put(desktop).put(image).array();
    }

    private static DesktopSnapshot readMixed(DataInputStream source, int envelope) throws IOException {
        int d = source.readInt(), i = source.readInt();
        if (d < 8 + DIGEST || d > MAX_BYTES || i < 12 + DIGEST || i > 8 + MAX_IMAGE + DIGEST) {
            throw new IOException("Invalid managed record lengths");
        }
        byte[] desktop = new byte[d], image = new byte[i], checksum = new byte[DIGEST];
        readExact(source, desktop);
        readExact(source, image);
        readExact(source, checksum);
        int version = ByteBuffer.wrap(desktop).getInt();
        if (!matchesEnvelope(envelope, version)
                || ByteBuffer.wrap(image).getInt() != ((envelope == WEBP_MIXED || envelope == WEBP_WITH_MENU || envelope == WEBP_WITH_GRID || envelope == WEBP_REPEATED) ? WEBP_IMAGE : IMAGE_FILE)
                || source.read() != -1 || !Arrays.equals(checksum, hash(mixedBody(envelope, desktop, image)))) {
            throw new IOException("Invalid mixed backup");
        }
        return combine(read(new ByteArrayInputStream(desktop)), read(new ByteArrayInputStream(image)));
    }

    private static int imageVersion(byte[] bytes) throws IOException {
        return WallpaperImageFormat.of(bytes, MAX_IMAGE) == WallpaperImageFormat.WEBP ? WEBP_IMAGE : IMAGE_FILE;
    }

    private static byte[] imageBody(int version, byte[] pixels) {
        return ByteBuffer.allocate(2 * Integer.BYTES + pixels.length)
                .putInt(version).putInt(pixels.length).put(pixels).array();
    }

    private static DesktopSnapshot readImage(DataInputStream source, int version) throws IOException {
        int length = source.readInt();
        if (length < 4 || length > MAX_IMAGE) throw new IOException("Invalid wallpaper size");
        byte[] pixels = new byte[length];
        byte[] digest = new byte[DIGEST];
        readExact(source, pixels);
        readExact(source, digest);
        if (source.read() != -1 || version != imageVersion(pixels) || !Arrays.equals(hash(imageBody(version, pixels)), digest)) {
            throw new IOException("Damaged wallpaper copy");
        }
        return wallpaper(pixels);
    }

    private static void readExact(InputStream source, byte[] bytes) throws IOException {
        for (int read = 0; read < bytes.length;) {
            int count = source.read(bytes, read, bytes.length - read);
            if (count <= 0) throw new IOException("Incomplete wallpaper copy");
            read += count;
        }
    }

    private static byte[] hash(byte[] body) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(body);
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
