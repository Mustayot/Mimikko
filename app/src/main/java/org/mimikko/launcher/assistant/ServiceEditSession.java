package org.mimikko.launcher.assistant;

import org.mimikko.launcher.assistant.ServiceGrid.Card;

import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumMap;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** One M147 visit: stable row identity, L3 write-through edits, and revocable picker choices. */
final class ServiceEditSession {
    static final class Row {
        static final long TITLE = -3;
        static final long ADDED_LABEL = -2;
        static final long AVAILABLE_LABEL = -4;

        final long id;
        final Card card;
        final boolean added;

        private Row(long id, Card card, boolean added) {
            this.id = id;
            this.card = card;
            this.added = added;
        }

        Row withStatus(boolean isAdded) {
            return added == isAdded ? this : new Row(id, card, isAdded);
        }

        boolean editable() {
            return card != null && added && card != Card.USER;
        }
    }

    static final class Move {
        private final Row from, to;
        private final long revision;

        private Move(Row from, Row to, long revision) {
            this.from = from;
            this.to = to;
            this.revision = revision;
        }
    }

    private final ServiceGrid grid;
    private final Consumer<String> persist;
    private final BooleanSupplier ownsVisit;
    private final List<Row> added = new ArrayList<>();
    private final EnumMap<Card, Row> available = new EnumMap<>(Card.class);
    private long nextId = 1;
    private long revision;
    private boolean open = true;

    ServiceEditSession(ServiceGrid grid, Consumer<String> persist, BooleanSupplier ownsVisit) {
        this.grid = grid;
        this.persist = persist;
        this.ownsVisit = ownsVisit;
        for (Card card : grid.added()) added.add(new Row(nextId++, card, true));
        for (Card card : grid.available()) available.put(card, new Row(nextId++, card, false));
    }

    List<Row> rows() {
        List<Row> list = new ArrayList<>();
        list.add(new Row(Row.TITLE, null, false));
        list.add(new Row(Row.ADDED_LABEL, null, false));
        list.addAll(added);
        list.add(new Row(Row.AVAILABLE_LABEL, null, false));
        list.addAll(available.values());
        return list;
    }

    Row toggle(Row row) {
        if (!canEdit() || row == null || row.card == null) return null;
        if (!row.added) {
            if (available.get(row.card) != row || !grid.add(row.card)) return null;
            available.remove(row.card);
            Row moved = row.withStatus(true);
            added.add(moved);
            changed(grid.order());
            return moved;
        }
        int requested = added.indexOf(row);
        if (requested == -1 || !row.editable()) return null;
        // L3 lX removes the first equal model, even if the clicked row is a later duplicate.
        int firstEqual = grid.added().indexOf(row.card);
        if (!grid.remove(requested)) return null;
        Row removed = added.remove(firstEqual);
        String encoded = grid.order();
        Row focus = row == removed ? null : row;
        if (focus == null) {
            for (Row remaining : added) {
                if (remaining.card == removed.card) {
                    focus = remaining;
                    break;
                }
            }
        }
        if (focus == null) {
            focus = removed.withStatus(false);
            available.put(removed.card, focus);
        }
        if (added.isEmpty()) {
            // In L3 anE, an empty saved order re-resolves the available provider catalog.
            grid.refreshIfEmpty();
            for (Card card : grid.added()) {
                Row promoted = available.remove(card).withStatus(true);
                added.add(promoted);
                if (card == removed.card) focus = promoted;
            }
        }
        changed(encoded);
        return focus;
    }

    boolean swap(Row first, Row second) {
        if (!canEdit() || first == null || second == null) return false;
        int from = added.indexOf(first);
        int to = added.indexOf(second);
        if (!grid.swap(from, to)) return false;
        Collections.swap(added, from, to);
        changed(grid.order());
        return true;
    }

    Move choice(Row row, int step) {
        if (!canEdit() || row == null || Math.abs(step) != 1 || !row.editable()) return null;
        int from = added.indexOf(row);
        int to = from + step;
        if (from < 0 || to < 0 || to >= added.size()) return null;
        Row peer = added.get(to);
        if (!peer.editable() || row.card == peer.card) return null;
        return new Move(row, peer, revision);
    }

    boolean commit(Move move) {
        return move != null && move.revision == revision && swap(move.from, move.to);
    }

    void close() {
        open = false;
    }

    private boolean canEdit() {
        return open && ownsVisit.getAsBoolean();
    }

    private void changed(String encoded) {
        revision++;
        persist.accept(encoded);
    }
}
