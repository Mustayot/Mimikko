package org.mimikko.launcher.companion;

import android.view.View;

/** A local character or apparel entry on the owning My Assistant page, not a second renderer or catalog. */
public interface ClassicWardrobeEntry {
    enum Row { OUTFIT, COLOR, ASSISTANT, LANGUAGE, LEVEL, SALUTATION }

    /** Selected and presented original profile; never an inventory ID or an uncommitted trial. */
    final class Profile {
        public final String name;
        public final int level;

        public Profile(String name, int level) {
            this.name = name;
            this.level = level;
        }
    }

    default Profile currentProfile() { return null; }

    interface Owner {
        View source();
        boolean current();
        boolean leaveForApply();
    }

    /** Display a committed value even when no alternative can be selected. Never an ID or a trial. */
    default String currentLabel(Row row) { return null; }

    /** The originating Home can edit; a read-only foreground projection cannot. */
    default boolean offersAppearanceActions() { return true; }

    /** Only offer a voice change with named, prepared alternatives for this look. */
    default boolean hasVoiceChoices(Row row) { return false; }

    boolean openAppearance(Row row, Owner owner);
    void closeAppearance(Owner owner);
}
