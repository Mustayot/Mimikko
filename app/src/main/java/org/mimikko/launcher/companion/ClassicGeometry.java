package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

/** Exact legacy model, atlas and geometry join, deliberately independent of playable actions. */
final class ClassicGeometry {
    private static final Pattern ID = Pattern.compile("[a-zA-Z0-9_-]+");
    private static final String BUILTIN_GEOMETRY = "assets/servants/servant_model";

    final String model, physics, hitAreas;
    final List<String> textures;

    static String settingKey(String skin, String color) {
        return "skins/" + id(skin) + "/" + id(color) + "/" + color + ".model.json";
    }

    ClassicGeometry(Map<String, ?> pack, String skin, String color) {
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

    static String require(Map<String, ?> pack, String key) {
        if (pack.get(key) == null) throw new IllegalArgumentException("Unresolved media binding");
        return key;
    }

    static String local(Object value, String dir, String suffix) {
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

}
