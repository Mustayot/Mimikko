package org.mimikko.launcher.companion;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Random;
import java.util.function.IntSupplier;
import java.util.function.Supplier;

/** L3 ResumeUtils: one return per Home foreground interval, not per surface or focus change. */
final class ClassicReturn {
    private static final DateTimeFormatter DATE = DateTimeFormatter
            .ofPattern("uuuu年MM月dd日", Locale.ROOT).withResolverStyle(ResolverStyle.STRICT);
    private final Random random;
    private long lastPause;
    private long lastNotice;
    private boolean foreground;
    private Visit pending;
    private boolean hadFrame;

    static final class Visit {
        final ZonedDateTime wallTime;
        final long elapsed;

        Visit(ZonedDateTime wallTime, long elapsed) {
            this.wallTime = wallTime;
            this.elapsed = elapsed;
        }
    }

    ClassicReturn(Random random) {
        this.random = random;
    }

    void resume(long elapsed, boolean muted, Supplier<ZonedDateTime> wallClock) {
        if (foreground) return;
        foreground = true;
        // ResumeUtils samples this visit before the character manager resumes.
        if (!muted && Math.abs(elapsed - lastPause) >= 150) {
            pending = new Visit(wallClock.get(), elapsed);
        }
    }

    boolean pause(long elapsed) {
        if (!foreground) return false;
        foreground = false;
        pending = null;
        lastPause = elapsed;
        boolean record = hadFrame;
        hadFrame = false;
        return record;
    }

    // Only the current visible L3 owner can consume the event. A missing row is not a retry.
    Visit takeFrame() {
        if (!foreground) return null;
        hadFrame = true;
        Visit take = pending;
        pending = null;
        return take;
    }

    String choose(ZonedDateTime now, long previousResume, long pause, Supplier<String> birthday,
            Supplier<String> career, IntSupplier optionalFlags, long elapsed) {
        if (ClassicActionTiming.sleeping(now.toLocalTime())) return null;
        ZonedDateTime previous = Instant.ofEpochMilli(previousResume).atZone(now.getZone());
        // The original compares DAY_OF_YEAR, not elapsed days or the year.
        if (previous.getDayOfYear() != now.getDayOfYear() || previous.getHour() < 6) {
            return birthday(now, birthday.get()) ? "birthday" : "morning_resume";
        }
        float hours = (now.toInstant().toEpochMilli() - pause) * 1f / 60f / 60f / 1000f;
        if (hours > 1f && hours <= 3f) return "resume_short";
        if (hours > 5f) return "resume_long";
        // ResumeUtils consults the optional M126 mask and career only after the ordinary cues.
        int flags = optionalFlags.getAsInt();
        if (flags == 0) return null;
        List<String> choices = pool(now.toLocalTime(), career.get(), flags);
        if (choices.isEmpty()) return null;
        int draw = random.nextInt(1000);
        if (elapsed - lastNotice <= 10_000 || draw >= 250) return null;
        lastNotice = elapsed;
        return choices.get(draw % choices.size());
    }

    private static boolean birthday(ZonedDateTime now, String birthday) {
        if (birthday == null) return false;
        try {
            LocalDate date = LocalDate.parse(birthday, DATE);
            return date.getMonth() == now.getMonth() && date.getDayOfMonth() == now.getDayOfMonth();
        } catch (DateTimeParseException unavailable) {
            return false;
        }
    }

    // L3 timepiece_{freelancer,homework,work} (xml/z, a0, a1). Source order and
    // repeated codes matter because the probability draw also selects the row.
    static List<String> pool(LocalTime local, String career, int flags) {
        List<String> all = new ArrayList<>(), active = new ArrayList<>();
        if ((flags & 8) != 0) {
            add(all, active, local, "ban_update", 11, 30, 14, 30);
            add(all, active, local, "ban_update", 18, 0, 21, 0);
        }
        if ((flags & 1) != 0) {
            if ("STUDENT".equals(career)) add(all, active, local, "random_homework", 18, 0, 22, 0);
            if ("OFFICE".equals(career)) add(all, active, local, "random_work", 18, 0, 22, 0);
        }
        if ((flags & 32) != 0) {
            add(all, active, local, "outdoor", 11, 30, 20, 0);
            add(all, active, local, "buy", 11, 30, 20, 0);
            add(all, active, local, "eat", 11, 30, 20, 0);
        }
        if ((flags & 16) != 0) add(all, active, local, "birthday_friend", 11, 30, 12, 30);
        if ((flags & 2) != 0) {
            add(all, active, local, "schedule", 0, 0, 23, 59);
            add(all, active, local, "random_ask", 0, 0, 23, 59);
        }
        if ((flags & 8) != 0) add(all, active, local, "random_cute", 0, 0, 23, 59);
        return active.isEmpty() ? all : active;
    }

    private static void add(List<String> all, List<String> active, LocalTime local, String name,
            int h1, int m1, int h2, int m2) {
        all.add(name);
        if (new ClassicActionTiming.Band(LocalTime.of(h1, m1), LocalTime.of(h2, m2), name)
                .matches(local)) active.add(name);
    }
}
