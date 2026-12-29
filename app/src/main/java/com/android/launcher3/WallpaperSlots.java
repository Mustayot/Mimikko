package com.android.launcher3;

import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Objects;
import java.util.function.Predicate;

/** Local M234 slot state. Selection is pure; storage and Android acknowledge effects separately. */
final class WallpaperSlots {
    static final int COUNT = 7;
    static final int MAX_RECORD_BYTES = 2048;
    private static final String MAGIC = "MWS1";
    private static final String WEEKLY_MAGIC = "MWS2";
    private static final String ROTATING_MAGIC = "MWS3";
    private static final ZoneId ORIGINAL_WEEK = ZoneId.of("Asia/Shanghai");

    enum Mode { OFF, WEEKLY, ROTATING }

    final long generation;
    final Mode mode;
    final int cursor;
    final boolean automaticWeekly, automaticRotating;
    private final String[] slots;

    private WallpaperSlots(long generation, Mode mode, int cursor, String[] slots,
            boolean automatic) {
        if (generation < 0 || cursor < -1 || cursor >= COUNT || slots.length != COUNT * 2
                || (automatic && mode == Mode.OFF)) {
            throw new IllegalArgumentException();
        }
        for (String id : slots) if (id != null && !validId(id)) throw new IllegalArgumentException();
        this.generation = generation;
        this.mode = Objects.requireNonNull(mode);
        this.cursor = cursor;
        this.slots = slots;
        automaticWeekly = automatic && mode == Mode.WEEKLY;
        automaticRotating = automatic && mode == Mode.ROTATING;
    }

    static WallpaperSlots empty() {
        return new WallpaperSlots(0, Mode.OFF, -1, new String[2 * COUNT], false);
    }

    static boolean validId(String id) {
        return id != null && id.matches("[a-f0-9]{32}");
    }

    private static int offset(Mode deck, int slot) {
        if (deck == null || deck == Mode.OFF || slot < 0 || slot >= COUNT) throw new IllegalArgumentException();
        return slot + (deck == Mode.WEEKLY ? 0 : COUNT);
    }

    String get(Mode deck, int slot) {
        return slots[offset(deck, slot)];
    }

    boolean references(String id) {
        if (!validId(id)) return false;
        for (String photo : slots) if (id.equals(photo)) return true;
        return false;
    }

    WallpaperSlots replace(Mode deck, int slot, String id) {
        int index = offset(deck, slot);
        if (Objects.equals(slots[index], id)) return this;
        String[] updated = slots.clone();
        updated[index] = id;
        return new WallpaperSlots(Math.incrementExact(generation), mode, cursor, updated, automaticWeekly || automaticRotating);
    }

    WallpaperSlots mode(Mode chosen) {
        if (mode == chosen) return this;
        return new WallpaperSlots(Math.incrementExact(generation), chosen, cursor, slots, false);
    }

    WallpaperSlots automaticWeekly(boolean enabled) {
        return automatic(Mode.WEEKLY, enabled);
    }

    WallpaperSlots automaticRotating(boolean enabled) {
        return automatic(Mode.ROTATING, enabled);
    }

    private WallpaperSlots automatic(Mode deck, boolean enabled) {
        if (mode != deck) {
            if (enabled) throw new IllegalStateException();
            return this;
        }
        if (enabled == (automaticWeekly || automaticRotating)) return this;
        return new WallpaperSlots(Math.incrementExact(generation), mode, cursor, slots, enabled);
    }

    static LocalDate shanghaiDate(Instant now) {
        return now.atZone(ORIGINAL_WEEK).toLocalDate();
    }

    static int weekday(Instant now) {
        return shanghaiDate(now).getDayOfWeek().getValue() - 1;
    }

    int next(Instant now, Predicate<String> readable) {
        if (mode == Mode.WEEKLY) {
            int day = weekday(now);
            String id = get(mode, day);
            return id != null && readable.test(id) ? day : -1;
        }
        if (mode == Mode.ROTATING) {
            // bmo.hG is a cursor; it inspects up to six of the seven slots.
            for (int jump = 1; jump < COUNT; jump++) {
                int index = (cursor + jump) % COUNT;
                String id = get(mode, index);
                if (id != null && readable.test(id)) return index;
            }
        }
        return -1;
    }

    WallpaperSlots rotated(int slot) {
        if (mode != Mode.ROTATING || get(mode, slot) == null) throw new IllegalStateException();
        return new WallpaperSlots(Math.incrementExact(generation), mode, slot, slots, automaticRotating);
    }

    byte[] encode() {
        String magic = automaticWeekly ? WEEKLY_MAGIC : automaticRotating ? ROTATING_MAGIC : MAGIC;
        StringBuilder row = new StringBuilder(magic).append('\n').append(generation).append('\n')
                .append(mode.name()).append('\n').append(cursor).append('\n');
        for (String id : slots) row.append(id == null ? "-" : id).append('\n');
        return row.toString().getBytes(StandardCharsets.US_ASCII);
    }

    static WallpaperSlots decode(byte[] bytes) {
        if (bytes == null || bytes.length > MAX_RECORD_BYTES) throw new IllegalArgumentException();
        String[] lines = new String(bytes, StandardCharsets.US_ASCII).split("\\n", -1);
        if (lines.length != 2 * COUNT + 5 || (!MAGIC.equals(lines[0])
                && !WEEKLY_MAGIC.equals(lines[0]) && !ROTATING_MAGIC.equals(lines[0]))
                || !lines[lines.length - 1].isEmpty()
                || !lines[1].matches("0|[1-9][0-9]{0,18}") || !lines[3].matches("-1|[0-6]")) {
            throw new IllegalArgumentException();
        }
        String[] slots = new String[COUNT * 2];
        for (int i = 0; i < slots.length; i++) slots[i] = "-".equals(lines[4 + i]) ? null : lines[4 + i];
        Mode mode = Mode.valueOf(lines[2]);
        if ((WEEKLY_MAGIC.equals(lines[0]) && mode != Mode.WEEKLY)
                || (ROTATING_MAGIC.equals(lines[0]) && mode != Mode.ROTATING)) {
            throw new IllegalArgumentException();
        }
        return new WallpaperSlots(Long.parseLong(lines[1]), mode, Integer.parseInt(lines[3]),
                slots, !MAGIC.equals(lines[0]));
    }
}
