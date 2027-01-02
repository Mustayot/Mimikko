package com.android.launcher3;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;

import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/** App-private, current-profile widget pin receipts. Never store a system request or caller data. */
final class WidgetPinReceiptStore implements WidgetPinOwnership.Store {
    private static final Object LOCK = new Object();
    private static boolean quarantined;
    private final SharedPreferences prefs;

    WidgetPinReceiptStore(Context context) {
        prefs = context.getApplicationContext().getSharedPreferences(
                "accepted_widget_pins", Context.MODE_PRIVATE);
    }

    @Override public Map<Integer, WidgetPinOwnership.Receipt> read() {
        synchronized (LOCK) {
            if (quarantined) throw new IllegalStateException("Widget pin receipt write uncertain");
            Map<Integer, WidgetPinOwnership.Receipt> rows = new HashMap<>();
            for (Map.Entry<String, ?> entry : prefs.getAll().entrySet()) {
                int id = Integer.parseInt(entry.getKey());
                if (id <= 0 || !Integer.toString(id).equals(entry.getKey())
                        || !(entry.getValue() instanceof String)) throw new IllegalStateException();
                rows.put(id, decode(id, (String) entry.getValue()));
            }
            return rows;
        }
    }

    @Override public boolean replace(int id, WidgetPinOwnership.Receipt expected,
            WidgetPinOwnership.Receipt successor) {
        synchronized (LOCK) {
            if (id <= 0 || (expected != null && id != expected.id)
                    || (successor != null && id != successor.id)) return false;
            if (!Objects.equals(read().get(id), expected)) return false;
            String key = Integer.toString(id);
            // SharedPreferences may alter its process memory before a failed disk commit.
            // Restore the observed prior value; if its commit is also uncertain, no
            // later read, claim or sweep may rely on this process's receipt ledger.
            String before = expected == null ? null : encode(expected);
            String after = successor == null ? null : encode(successor);
            if (commit(key, after)) return true;
            if (!commit(key, before)) quarantined = true;
            return false;
        }
    }

    private boolean commit(String key, String value) {
        try {
            SharedPreferences.Editor edit = prefs.edit();
            if (value == null) edit.remove(key);
            else edit.putString(key, value);
            return edit.commit();
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private static String encode(WidgetPinOwnership.Receipt receipt) {
        ComponentName provider = ComponentName.unflattenFromString(receipt.provider);
        if (provider == null || !provider.flattenToString().equals(receipt.provider)
                || receipt.provider.indexOf('\n') >= 0) throw new IllegalArgumentException();
        String fields = receipt.provider + "\n" + receipt.profile + "\n"
                + receipt.spanX + "\n" + receipt.spanY + "\n" + receipt.phase.name();
        WidgetPinDestination d = receipt.destination;
        if (d == null) return "v1\n" + fields;
        String destination = fields + "\n" + d.screen + "\n" + d.cellX + "\n" + d.cellY
                + "\n" + d.columns + "\n" + d.rows;
        if (!d.isNewPage()) return "v2\n" + destination;
        StringBuilder order = new StringBuilder();
        for (long page : d.priorPages()) {
            if (order.length() != 0) order.append(',');
            order.append(page);
        }
        return "v3\n" + destination + "\n" + order;
    }

    private static WidgetPinOwnership.Receipt decode(int id, String raw) {
        String[] value = raw.split("\n", -1);
        boolean manual = value.length == 11 && "v2".equals(value[0]);
        boolean newPage = value.length == 12 && "v3".equals(value[0]);
        if (!manual && !newPage && (value.length != 6 || !"v1".equals(value[0]))) {
            throw new IllegalStateException();
        }
        int sx = Integer.parseInt(value[3]), sy = Integer.parseInt(value[4]);
        WidgetPinDestination destination = manual ? new WidgetPinDestination(
                Long.parseLong(value[6]), Integer.parseInt(value[7]), Integer.parseInt(value[8]),
                Integer.parseInt(value[9]), Integer.parseInt(value[10]), sx, sy) : null;
        if (newPage) {
            if (Long.parseLong(value[6]) != WidgetPinDestination.NEW_PAGE) throw new IllegalStateException();
            String[] ids = value[11].split(",", -1);
            if (ids.length > 1024) throw new IllegalStateException();
            java.util.List<Long> order = new java.util.ArrayList<>();
            for (String page : ids) order.add(Long.parseLong(page));
            destination = WidgetPinDestination.newPage(order, Integer.parseInt(value[7]),
                    Integer.parseInt(value[8]), Integer.parseInt(value[9]),
                    Integer.parseInt(value[10]), sx, sy);
        }
        WidgetPinOwnership.Receipt result = new WidgetPinOwnership.Receipt(id, value[1],
                Long.parseLong(value[2]), sx, sy,
                WidgetPinOwnership.Phase.valueOf(value[5]), destination);
        if (!encode(result).equals(raw)) throw new IllegalStateException();
        return result;
    }
}
