package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;

/**
 * Bind one color from a single qualified classic pack, off the UI thread.
 * Input is a complete index of verified keys, not a directory: decoded JSON maps/lists
 * for the four documents and non-null handles for media. Never open a path from a row.
 * The owner must retain that same snapshot for the backend, not replace it in place.
 */
final class ClassicVariant {
    final ClassicGeometry geometry;
    final ClassicAppearance appearance;
    final String model;
    final String physics;
    final String hitAreas;
    final List<String> textures;
    private final List<ClassicActions.Row> rows = new ArrayList<>();

    static String settingKey(String skin, String color) {
        return ClassicGeometry.settingKey(skin, color);
    }

    ClassicVariant(Map<String, ?> pack, String skin, String color) {
        appearance = new ClassicAppearance(text(object(pack.get("meta.json")), "id"), skin, color);
        geometry = new ClassicGeometry(pack, skin, color);
        model = geometry.model;
        physics = geometry.physics;
        hitAreas = geometry.hitAreas;
        textures = geometry.textures;

        Map<String, Map<?, ?>> categories = new HashMap<>();
        Set<String> names = new HashSet<>();
        for (Object entry : list(pack.get("action_categories.json"))) {
            Map<?, ?> category = object(entry);
            if (categories.put(text(category, "id"), category) != null
                    || !names.add(text(category, "machineName"))) {
                throw new IllegalArgumentException("Ambiguous action category");
            }
        }
        for (Object entry : list(pack.get("actions.json"))) {
            Map<?, ?> row = object(entry);
            Map<?, ?> category = categories.get(text(row, "categoryId"));
            if (category == null || !appearance.servant.equals(text(row, "servantId"))) {
                throw new IllegalArgumentException("Unbound action");
            }
            String voice = track(pack, row.get("soundPath"), "sounds/", ".mimikko.ogg");
            String body = track(pack, row.get("motionPath"), "motions/", ".mimikko.mtn");
            String lip = null;
            if (body == null && voice == null) throw new IllegalArgumentException("Empty action");
            if (voice != null) {
                String stem = voice.substring("sounds/".length(), voice.length() - ".ogg".length());
                String key = "lipsync/" + stem + ".mtn";
                if (pack.containsKey(key)) lip = ClassicGeometry.require(pack, key);
            }
            ClassicSession.Order order = new ClassicSession.Order(
                    number(category, "priority"), number(row, "durMsec"), voice, lip, body,
                    number(row, "fadeInMsec"), number(row, "fadeOutMsec"),
                    voice != null && row.get("doc") instanceof String ? (String) row.get("doc") : null);
            Object salutation = row.get("salutation");
            if (!(salutation instanceof String)) throw new IllegalArgumentException("salutation");
            rows.add(new ClassicActions.Row(text(category, "machineName"), appearance.servant,
                    text(row, "language"), number(row, "level"), (String) salutation, order));
        }
    }

    ClassicActions actions(String language, int level, String nickname, Random random) {
        return new ClassicActions(rows, appearance.servant, language, level, nickname, random);
    }

    private static String track(Map<String, ?> pack, Object value, String dir, String suffix) {
        if (value == null || "".equals(value)) return null;
        return ClassicGeometry.require(pack, ClassicGeometry.local(value, dir, suffix));
    }

    private static Map<?, ?> object(Object value) {
        if (!(value instanceof Map)) throw new IllegalArgumentException("Expected object");
        return (Map<?, ?>) value;
    }

    private static List<?> list(Object value) {
        if (!(value instanceof List) || ((List<?>) value).isEmpty()) {
            throw new IllegalArgumentException("Expected nonempty list");
        }
        return (List<?>) value;
    }

    private static String text(Map<?, ?> fields, String key) {
        Object value = fields.get(key);
        if (!(value instanceof String) || ((String) value).isEmpty()) {
            throw new IllegalArgumentException(key);
        }
        return (String) value;
    }

    private static int number(Map<?, ?> fields, String key) {
        Object value = fields.get(key);
        if (value instanceof Integer || value instanceof Long || value instanceof String) {
            try {
                int number = Integer.parseInt(value.toString());
                if (number >= 0) return number;
            } catch (NumberFormatException invalid) {
                // Report only the field name, not private input.
            }
        }
        throw new IllegalArgumentException(key);
    }
}
