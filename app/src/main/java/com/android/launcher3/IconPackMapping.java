package com.android.launcher3;

import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

import java.io.IOException;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.function.ToIntFunction;

/** Bounded appfilter interpretation of pack-local drawable names. */
final class IconPackMapping {
    private static final String COMPONENT_PREFIX = "ComponentInfo{";
    private static final int MAX_TOKENS = 160_000;
    private static final int MAX_LOOKUPS = 32_768;
    private static final int MAX_DEPTH = 16;
    private static final int MAX_ATTRIBUTES = 64;
    private static final int DAYS = 31;

    final int background;
    final int mask;
    final int overlay;
    final float scale;
    private final Map<String, Integer> icons;
    private final Map<String, int[]> calendars;

    private IconPackMapping(ParseState state) {
        icons = state.icons;
        calendars = state.calendars;
        background = state.background;
        mask = state.mask;
        overlay = state.overlay;
        scale = state.scale;
    }

    static IconPackMapping parse(XmlPullParser parser, ToIntFunction<String> ids)
            throws IOException, XmlPullParserException {
        ParseState state = new ParseState(ids);
        int tokens = 0;
        boolean sawRoot = false;
        for (int event; (event = parser.nextToken()) != XmlPullParser.END_DOCUMENT; ) {
            if (++tokens > MAX_TOKENS || parser.getDepth() > MAX_DEPTH
                    || event == XmlPullParser.DOCDECL) throw new IOException("Unsupported appfilter");
            if (event != XmlPullParser.START_TAG) continue;
            if (parser.getAttributeCount() > MAX_ATTRIBUTES) {
                throw new IOException("Unsupported appfilter");
            }
            if (parser.getDepth() == 1) {
                if (sawRoot) throw new IOException("Unsupported appfilter");
                sawRoot = true;
            }
            state.add(parser);
        }
        if (!sawRoot) throw new IOException("Missing appfilter");
        IconPackSystemAliases.extend(state.icons, state.calendars);
        return new IconPackMapping(state);
    }

    int staticIcon(String component) {
        Integer id = icons.get(component);
        return id == null ? 0 : id;
    }

    int calendarIcon(String component, int day) {
        int[] calendar = calendars.get(component);
        return calendar != null && day > 0 && day <= DAYS ? calendar[day - 1] : 0;
    }

    boolean hasLayers() {
        return background != 0 || overlay != 0 || mask != 0;
    }

    boolean hasIcons() {
        return !icons.isEmpty();
    }

    boolean hasCalendars() {
        return !calendars.isEmpty();
    }

    Set<String> calendarComponents() {
        return new HashSet<>(calendars.keySet());
    }

    private static String component(String input) {
        if (input == null || input.length() <= COMPONENT_PREFIX.length() + 3
                || input.length() > 512 || !input.startsWith(COMPONENT_PREFIX)
                || !input.endsWith("}")) return null;
        String flat = input.substring(COMPONENT_PREFIX.length(), input.length() - 1);
        int sep = flat.indexOf('/');
        if (sep < 1 || sep == flat.length() - 1 || sep != flat.lastIndexOf('/')) return null;
        String pkg = flat.substring(0, sep);
        String cls = flat.substring(sep + 1);
        if (cls.startsWith(".")) cls = pkg + cls;
        if (!binaryName(pkg, false) || !binaryName(cls, true)) return null;
        return pkg + "/" + cls;
    }

    private static boolean binaryName(String name, boolean allowInnerClass) {
        boolean first = true;
        for (int i = 0; i < name.length(); ) {
            int code = name.codePointAt(i);
            i += Character.charCount(code);
            if (code == '.') {
                if (first) return false;
                first = true;
            } else {
                if (code == '$' && !allowInnerClass) return false;
                if (first ? !Character.isJavaIdentifierStart(code)
                        : !Character.isJavaIdentifierPart(code)) return false;
                if (Character.isIdentifierIgnorable(code)) return false;
                first = false;
            }
        }
        return !first;
    }

    private static boolean drawableName(String name) {
        if (name == null || name.isEmpty() || name.length() > 160) return false;
        for (int i = 0; i < name.length(); i++) {
            char c = name.charAt(i);
            if (!(c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c == '_'
                    || i > 0 && c >= '0' && c <= '9')) return false;
        }
        return true;
    }

    private static final class ParseState {
        final Map<String, Integer> icons = new HashMap<>();
        final Map<String, int[]> calendars = new HashMap<>();
        final Map<String, Integer> lookup = new HashMap<>();
        final ToIntFunction<String> ids;
        int background;
        int mask;
        int overlay;
        float scale = 1f;

        ParseState(ToIntFunction<String> ids) {
            this.ids = ids;
        }

        int resolve(String name) throws IOException {
            if (!drawableName(name)) return 0;
            Integer known = lookup.get(name);
            if (known != null) return known;
            if (lookup.size() == MAX_LOOKUPS) throw new IOException("Too many icon references");
            int id = ids.applyAsInt(name);
            lookup.put(name, id);
            return id;
        }

        void add(XmlPullParser tag) throws IOException {
            String first = tag.getAttributeCount() == 0 ? null : tag.getAttributeValue(0);
            switch (tag.getName()) {
                case "item": {
                    String key = component(tag.getAttributeValue(null, "component"));
                    if (key == null) return;
                    int id = resolve(tag.getAttributeValue(null, "drawable"));
                    if (id != 0) icons.put(key, id);
                    break;
                }
                case "calendar": {
                    String key = component(tag.getAttributeValue(null, "component"));
                    String prefix = tag.getAttributeValue(null, "prefix");
                    if (key == null || !drawableName(prefix)) return;
                    int[] dateIcons = new int[DAYS];
                    for (int i = 0; i < DAYS; i++) {
                        int id = resolve(prefix + (i + 1));
                        if (id == 0) return;
                        dateIcons[i] = id;
                    }
                    calendars.put(key, dateIcons);
                    break;
                }
                case "scale":
                    if (first != null && first.length() <= 32) {
                        try {
                            float value = Float.parseFloat(first);
                            if (value > 0f && value <= 4f) scale = value;
                        } catch (NumberFormatException ignored) {
                            // A malformed optional scale does not replace the last valid value.
                        }
                    }
                    break;
                case "iconback":
                    background = resolve(first);
                    break;
                case "iconmask":
                    mask = resolve(first);
                    break;
                case "iconupon":
                    overlay = resolve(first);
                    break;
                default:
                    break;
            }
        }
    }
}
