package org.mimikko.launcher.discover;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/** v1. Entries describe local payloads, not addresses or vendor entitlements. */
final class Catalog {
    enum Kind { WALLPAPER, NOTICE, NEWS, PICK, DAILY, ENTERTAINMENT, GAME, HELP, ABOUT, DEFAULT_HOME }

    enum Item {
        HARBOR("sky.harbor", Kind.WALLPAPER),
        HILLS("sky.hills", Kind.WALLPAPER),
        NOTICE("notice.offline", Kind.NOTICE),
        NEWS("news.night", Kind.NEWS),
        PICK("pick.harbor", Kind.PICK),
        TIDE("post.tide", Kind.DAILY),
        MIST("post.mist", Kind.DAILY),
        WINGS("post.wings", Kind.DAILY),
        ARCADE("play.arcade", Kind.ENTERTAINMENT),
        STARS("game.stars", Kind.GAME),
        GUIDE("help.quick", Kind.HELP),
        ABOUT("about.home", Kind.ABOUT),
        DEFAULT_HOME("guide.default", Kind.DEFAULT_HOME);

        final String id;
        final Kind kind;

        Item(String id, Kind kind) {
            this.id = id;
            this.kind = kind;
        }

        static Item wallpaper(String id) {
            for (Item item : values()) {
                if (item.kind == Kind.WALLPAPER && item.id.equals(id)) return item;
            }
            throw new IllegalArgumentException("Unknown wallpaper");
        }
    }

    static final class Page {
        final Item item;
        final String title;
        final String text;
        final boolean available;

        Page(Item item, String title, String text, boolean available) {
            if (title.trim().isEmpty() || text.trim().isEmpty()) {
                throw new IllegalArgumentException("Empty page");
            }
            this.item = item;
            this.title = title;
            this.text = text;
            this.available = available;
        }

        String shareText() {
            if (!available || item.kind != Kind.DAILY) {
                throw new IllegalStateException("Only local postcards may be sent");
            }
            return text;
        }
    }

    private final Map<Item, Page> pages = new EnumMap<>(Item.class);

    Catalog(int version, Page... source) {
        if (version != 1) throw new IllegalArgumentException("Unknown catalog");
        for (Page page : source) {
            if (pages.put(page.item, page) != null) throw new IllegalArgumentException("Duplicate page");
        }
        if (pages.size() != Item.values().length) throw new IllegalArgumentException("Incomplete catalog");
    }

    Page get(Item item) { return pages.get(item); }

    Page daily(LocalDate day) {
        List<Page> cards = find(Kind.DAILY, "");
        return cards.get((int) Math.floorMod(day.toEpochDay(), (long) cards.size()));
    }

    List<Page> find(Kind kind, String query) {
        String term = query.trim().toLowerCase(Locale.ROOT);
        List<Page> found = new ArrayList<>();
        for (Page page : pages.values()) {
            if (page.item.kind == kind && (page.title + " " + page.text)
                    .toLowerCase(Locale.ROOT).contains(term)) found.add(page);
        }
        return found;
    }

    /** One record for the active wallpaper and recent distinct selections. Empty means system. */
    static final class History {
        final Item active;
        final List<Item> recent;

        private History(Item active, List<Item> recent) {
            this.active = active;
            this.recent = Collections.unmodifiableList(recent);
        }

        static History read(String saved) {
            if (saved == null) return new History(null, Collections.emptyList());
            String[] fields = saved.split(",", -1);
            if (fields.length < 2 || !fields[0].equals("1")) {
                throw new IllegalArgumentException("Unknown selection format");
            }
            List<Item> recent = new ArrayList<>();
            for (int i = 2; i < fields.length; i++) {
                Item item = Item.wallpaper(fields[i]);
                if (recent.contains(item)) throw new IllegalArgumentException("Duplicate selection");
                recent.add(item);
            }
            Item active = fields[1].isEmpty() ? null : Item.wallpaper(fields[1]);
            if (active != null && (recent.isEmpty() || active != recent.get(0))) {
                throw new IllegalArgumentException("Inconsistent selection");
            }
            return new History(active, recent);
        }

        History apply(Page page) {
            if (page == null) return new History(null, recent);
            if (!page.available || page.item.kind != Kind.WALLPAPER) {
                throw new IllegalArgumentException("Wallpaper unavailable");
            }
            List<Item> next = new ArrayList<>(recent);
            next.remove(page.item);
            next.add(0, page.item);
            return new History(page.item, next);
        }

        String encode() {
            StringBuilder result = new StringBuilder("1,");
            if (active != null) result.append(active.id);
            for (Item item : recent) result.append(',').append(item.id);
            return result.toString();
        }
    }
}
