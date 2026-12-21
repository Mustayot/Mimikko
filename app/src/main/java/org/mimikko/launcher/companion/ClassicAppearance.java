package org.mimikko.launcher.companion;

import java.util.Objects;
import java.util.regex.Pattern;

/** The L3 servant → skin → color join. Labels, atlas order and voice profile are not identity. */
final class ClassicAppearance {
    private static final Pattern ID = Pattern.compile("[a-zA-Z0-9_-]{1,96}");
    final String servant;
    final String skin;
    final String color;

    ClassicAppearance(String servant, String skin, String color) {
        this.servant = checkedId(servant);
        this.skin = checkedId(skin);
        this.color = checkedId(color);
    }

    static String checkedId(String id) {
        if (id == null || !ID.matcher(id).matches()) throw new IllegalArgumentException("Classic ID");
        return id;
    }

    static String homePositionPrefix(String role) { return "classic_home:" + checkedId(role) + ":"; }

    String key() { return servant + ":" + skin + ":" + color; }

    @Override public boolean equals(Object other) {
        if (!(other instanceof ClassicAppearance)) return false;
        ClassicAppearance item = (ClassicAppearance) other;
        return servant.equals(item.servant) && skin.equals(item.skin) && color.equals(item.color);
    }

    @Override public int hashCode() { return Objects.hash(servant, skin, color); }
}
