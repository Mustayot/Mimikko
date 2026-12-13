package org.mimikko.launcher.assistant;

import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumSet;
import java.util.List;
import java.util.Set;

/** Provisional v19 servicepage/b (manager), b$a (key) and a (adapter). Never a widget ID. */
final class ServiceGrid {
    static final String KEY = "sp_key_service_cards";
    private static final String DEFAULTS = "0-0, 1-0, 2-0, 2-1, 2-2, 2-3";

    // Catalog order: anF() sorts providers by type and preserves each provider's insertion order.
    enum Card {
        USER(0, 0, 1, null), DAILY(1, 0, 1, null),
        NEWS(2, 0, 2, "/information/newscenter"), WALLPAPER(2, 1, 2, "/wallpaper/main"),
        BANGUMI(2, 2, 2, "/bangumi/main"), SCHEDULE(2, 3, 2, "/schedule/alltasks"),
        GAMES(2, 4, 2, "/information/games");

        final int type;
        final int subType;
        final int perRow;
        final String route;

        Card(int type, int subType, int perRow, String route) {
            this.type = type;
            this.subType = subType;
            this.perRow = perRow;
            this.route = route;
        }

        String key() {
            return type + "-" + subType;
        }
    }

    private final EnumSet<Card> catalog = EnumSet.noneOf(Card.class);
    private final List<Card> selected = new ArrayList<>();
    final int columns;

    ServiceGrid(String saved, Set<Card> available) {
        catalog.addAll(available);
        int max = 1;
        for (Card card : catalog) max = Math.max(max, card.perRow);
        columns = max;
        resolve(saved == null ? DEFAULTS : saved);
    }

    private void resolve(String order) {
        // b.anD() parses *before* b.anC() resolves: valid but missing pairs still count.
        boolean parsed = false;
        for (String key : order.split(",")) {
            String[] pair = key.split("-");
            if (pair.length != 2) continue;
            int type, subType;
            try {
                type = Integer.parseInt(pair[0].trim());
                subType = Integer.parseInt(pair[1].trim());
            } catch (NumberFormatException invalidPreference) {
                // Unlike v19, never take down Home on a corrupt integer.
                continue;
            }
            parsed = true;
            for (Card card : catalog) {
                if (card.type == type && card.subType == subType) {
                    selected.add(card);
                    break;
                }
            }
        }
        if (!parsed) selected.addAll(catalog);
    }

    List<Card> added() {
        return Collections.unmodifiableList(selected);
    }

    List<Card> available() {
        List<Card> result = new ArrayList<>(catalog);
        result.removeAll(selected);
        return result;
    }

    String order() {
        List<String> keys = new ArrayList<>();
        for (Card card : selected) keys.add(card.key());
        return String.join(",", keys);
    }

    boolean add(Card card) {
        return catalog.contains(card) && !selected.contains(card) && selected.add(card);
    }

    boolean editable(int index) {
        return index >= 0 && index < selected.size() && selected.get(index) != Card.USER;
    }

    boolean remove(int index) {
        if (!editable(index)) return false;
        // ServiceCardEditActivity.lX removes the first equal model, not an arbitrary duplicate.
        selected.remove(selected.get(index));
        return true;
    }

    /** b.anE(): after saving the empty string, even the current editor re-queries the catalog. */
    void refreshIfEmpty() {
        if (selected.isEmpty()) resolve("");
    }

    boolean swap(int from, int to) {
        if (from == to || !editable(from) || !editable(to)) return false;
        // b.bc skips equal lists. Writing here could lose a temporarily unresolved provider.
        if (selected.get(from) == selected.get(to)) return false;
        Collections.swap(selected, from, to);
        return true;
    }

    int span(Card card) {
        // The trailing custom item has no provider and always occupies the whole row.
        return card == null || card.perRow <= 0 ? columns : columns / card.perRow;
    }

    List<Card> packed() {
        // a.anz(): fill a gap from farther ahead, but never mutate the user's editor order.
        List<Card> display = new ArrayList<>();
        int used = 0;
        Card filled = null;
        for (int i = 0; i < selected.size(); i++) {
            Card card = selected.get(i);
            if (card == filled) {
                filled = null;
                continue;
            }
            int next = used + span(card);
            if (next <= columns) {
                display.add(card);
                used = next == columns ? 0 : next;
                continue;
            }
            for (int j = i + 1; j < selected.size(); j++) {
                Card candidate = selected.get(j);
                if (used + span(candidate) <= columns) {
                    display.add(candidate);
                    filled = candidate;
                    break;
                }
            }
            display.add(card);
            used = 0;
        }
        return display;
    }
}
