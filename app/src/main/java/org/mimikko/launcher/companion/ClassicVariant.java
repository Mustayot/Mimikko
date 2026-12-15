package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Bind one color from a single qualified classic pack, off the UI thread.
 * Input is a complete index of verified keys, not a directory: decoded JSON maps/lists
 * for the four documents and non-null handles for media. Never open a path from a row.
 * The owner must retain that same snapshot for the backend, not replace it in place.
 */
final class ClassicVariant {
    private static final Pattern ID = Pattern.compile("[a-zA-Z0-9_-]+");
    private static final String BUILTIN_GEOMETRY = "assets/servants/servant_model";
    final ClassicAppearance appearance;
    final String model;
    final String physics;
    final String hitAreas;
    final List<String> textures;
    private final List<ClassicActions.Row> rows = new ArrayList<>();

    static String settingKey(String skin, String color) {
        return "skins/" + id(skin) + "/" + id(color) + "/" + color + ".model.json";
    }

    ClassicVariant(Map<String, ?> pack, String skin, String color) {
        appearance = new ClassicAppearance(text(object(pack.get("meta.json")), "id"), skin, color);
        String root = "skins/" + id(skin) + "/";
        String palette = root + id(color) + "/";
        Map<?, ?> setting = object(pack.get(settingKey(skin, color)));
        model = shared(pack, setting, "model", root, skin + ".moc");
        physics = geometry(pack, setting, "physics", root, skin + ".physics.json",
                BUILTIN_GEOMETRY + ".physics.json");
        hitAreas = geometry(pack, setting, "hit_areas", root, skin + ".hitarea.json",
                BUILTIN_GEOMETRY + ".hitarea.json");
        List<String> slots = new ArrayList<>();
        for (Object slot : list(setting.get("textures"))) {
            slots.add(require(pack, palette + local(slot, "textures/", ".png")));
        }
        if (slots.size() > 16) throw new IllegalArgumentException("Unsupported atlas count");
        textures = Collections.unmodifiableList(slots);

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
                if (pack.containsKey(key)) lip = require(pack, key);
            }
            ClassicSession.Order order = new ClassicSession.Order(
                    number(category, "priority"), number(row, "durMsec"), voice, lip, body,
                    number(row, "fadeInMsec"), number(row, "fadeOutMsec"));
            Object salutation = row.get("salutation");
            if (!(salutation instanceof String)) throw new IllegalArgumentException("salutation");
            rows.add(new ClassicActions.Row(text(category, "machineName"), appearance.servant,
                    text(row, "language"), number(row, "level"), (String) salutation, order));
        }
    }

    ClassicActions actions(String language, int level, String nickname, Random random) {
        return new ClassicActions(rows, appearance.servant, language, level, nickname, random);
    }

    private static String geometry(Map<String, ?> pack, Map<?, ?> setting, String field,
            String root, String name, String originalDefault) {
        // The L3 helper supplies a built-in geometry file if the setting does not name one.
        // Only accept the exact default from the same pinned snapshot. A declared but missing,
        // malformed or unpinned field is an incomplete export, not an invitation to substitute.
        if (!setting.containsKey(field)) return require(pack, originalDefault);
        return shared(pack, setting, field, root, name);
    }

    private static String shared(Map<String, ?> pack, Map<?, ?> setting, String field,
            String root, String name) {
        if (!("../" + name).equals(setting.get(field))) throw new IllegalArgumentException(field);
        return require(pack, root + name);
    }

    private static String require(Map<String, ?> pack, String key) {
        if (pack.get(key) == null) throw new IllegalArgumentException("Unresolved media binding");
        return key;
    }

    private static String track(Map<String, ?> pack, Object value, String dir, String suffix) {
        if (value == null || "".equals(value)) return null;
        return require(pack, local(value, dir, suffix));
    }

    private static String local(Object value, String dir, String suffix) {
        if (!(value instanceof String)) throw new IllegalArgumentException(dir);
        String key = (String) value;
        if (!key.startsWith(dir) || !key.endsWith(suffix)
                || key.length() <= dir.length() + suffix.length()) {
            throw new IllegalArgumentException("Unexpected " + dir + "binding");
        }
        id(key.substring(dir.length(), key.length() - suffix.length()));
        return key;
    }

    private static String id(String id) {
        if (id == null || !ID.matcher(id).matches()) throw new IllegalArgumentException("Identifier");
        return id;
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
