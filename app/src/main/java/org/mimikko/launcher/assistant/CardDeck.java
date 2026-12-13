package org.mimikko.launcher.assistant;

import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/** Legacy development controls only. These keys do not participate in P9 resolution. */
final class CardDeck {
    enum Card { QUICK_MENU, CLOCK, WEATHER }
    enum State { EMPTY, CACHED, STALE }

    /** Local search index and synthetic readings. Not observations or forecasts. */
    enum City {
        BEIJING("Beijing 北京", 12), SHANGHAI("Shanghai 上海", 19),
        XIAN("Xi’an 西安", 14), WUHAN("Wuhan 武汉", 17),
        GUANGZHOU("Guangzhou 广州", 25), CHENGDU("Chengdu 成都", 16);

        final String label;
        final int sample;

        City(String label, int sample) {
            this.label = label;
            this.sample = sample;
        }

        private static String normalize(String query) {
            return query.toLowerCase(Locale.ROOT).replace("’", "").replace("'", "").replace(" ", "");
        }

        static List<City> search(String query) {
            List<City> found = new ArrayList<>();
            for (City city : values()) {
                if (normalize(city.label).contains(normalize(query))) found.add(city);
            }
            return found;
        }
    }

    static final long EXPIRES_MS = 60 * 60 * 1000;
    private final List<Card> cards = new ArrayList<>();
    private final Set<Card> hidden = EnumSet.noneOf(Card.class);
    private City city;
    private long sampledAt;
    private Object pending;

    CardDeck(String order, String cityName, long cachedAt) {
        if (order == null) {
            Collections.addAll(cards, Card.values());
        } else {
            for (String name : order.split(",")) {
                for (Card card : Card.values()) {
                    boolean invisible = name.equals("-" + card.name());
                    if (!cards.contains(card) && (invisible || name.equals(card.name()))) {
                        cards.add(card);
                        if (invisible) hidden.add(card);
                    }
                }
            }
        }
        if (cards.contains(Card.WEATHER)) {
            for (City choice : City.values()) {
                if (choice.name().equals(cityName)) {
                    city = choice;
                    sampledAt = cachedAt;
                }
            }
        }
    }

    String order() {
        List<String> names = new ArrayList<>();
        for (Card card : cards) names.add((visible(card) ? "" : "-") + card.name());
        return String.join(",", names);
    }

    List<Card> cards() { return Collections.unmodifiableList(cards); }
    boolean visible(Card card) { return cards.contains(card) && !hidden.contains(card); }

    void show(Card card) {
        if (!cards.contains(card)) cards.add(card);
        hidden.remove(card);
    }

    void hide(Card card) {
        if (card == Card.WEATHER) cancel();
        hidden.add(card);
    }

    void remove(Card card) {
        if (card == Card.WEATHER) select(null);
        cards.remove(card);
        hidden.remove(card);
    }

    void move(Card card, int delta) {
        int from = cards.indexOf(card);
        int to = from + delta;
        if (from >= 0 && to >= 0 && to < cards.size()) Collections.swap(cards, from, to);
    }

    City city() { return city; }
    long sampledAt() { return sampledAt; }

    void select(City next) {
        if (next != null && !visible(Card.WEATHER)) return;
        cancel();
        city = next;
        sampledAt = 0;
    }

    State state(long now) {
        if (city == null || sampledAt <= 0) return State.EMPTY;
        if (now < sampledAt || now - sampledAt >= EXPIRES_MS) return State.STALE;
        return State.CACHED;
    }

    void cancel() { pending = null; }

    Object request() {
        if (city == null || !visible(Card.WEATHER)) return null;
        pending = new Object();
        return pending;
    }

    boolean receive(Object request, long now) {
        // Object identity also rejects old requests after A -> B -> A, remove/re-add or rebind.
        if (request == null || request != pending) return false;
        cancel();
        sampledAt = now;
        return true;
    }
}
