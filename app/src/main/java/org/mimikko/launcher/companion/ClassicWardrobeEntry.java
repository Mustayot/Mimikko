package org.mimikko.launcher.companion;

import android.view.View;

import java.util.function.BooleanSupplier;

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

    /** Read-only checked row identity; no dialog, request or apply action. */
    interface VoiceBookmark { Row row(); }

    /** Read-only installed outfit card and grid bookmark; never an apply capability. */
    interface OutfitBookmark {}

    interface Owner {
        View source();
        boolean current();
        boolean leaveForApply();

        /** The ordinary profile's still-owned Services view after leaving for a role, appearance or voice trial. */
        default View homeProfileReturnSource() { return null; }

        /** The exact Color trial committed and its closed profile may return. Home supplies no reset. */
        default void colorApplied(BooleanSupplier reset) {}

        /** A failed ordinary palette returned to its previously committed Home profile. */
        default void homeColorApplyFailed() {}

        /** A failed dedicated palette trial returned to its previously committed, presented role. */
        default void colorApplyFailed(BooleanSupplier reset) {}

        /** The ordinary Home trial committed; reopen only the original owned Services profile. */
        default void homeVoiceApplied() {}

        /** A failed ordinary voice trial can return only on the previous committed Home frame. */
        default void homeVoiceApplyFailed() {}

        /** An ordinary installed role committed; reopen the same Services profile and its roster. */
        default void homeRoleApplied(int rosterScroll) {}

        /** A failed ordinary role trial returned to the old roster and reading position. */
        default void homeRoleApplyFailed(int rosterScroll) {}

        /** The ordinary outfit committed without a cue and its own Home frame was shown. */
        default void homeQuietOutfitApplied() {}

        /** An ordinary outfit failed after departure and the previously committed Home role is shown again. */
        default void homeOutfitApplyFailed() {}

        /** The dedicated page's exact voice trial committed; only its closed profile may return. */
        default void voiceApplied(BooleanSupplier reset) {}

        /** A failed dedicated voice trial proved the previous committed role again. */
        default void voiceApplyFailed(BooleanSupplier reset) {}

        /** A committed dedicated outfit returns after its shown frame finds the dress-up cue disabled. */
        default void outfitApplied(BooleanSupplier reset) {}

        /** A failed dedicated outfit trial returned its previous committed, presented role. */
        default void outfitApplyFailed(BooleanSupplier reset) {}

        /** A committed dedicated role switch may return only to its exact native chooser. */
        default void roleApplied(BooleanSupplier reset, int rosterScroll) {}

        /** A failed dedicated role switch may reopen its roster on the previous committed role only. */
        default void roleApplyFailed(BooleanSupplier reset, int rosterScroll) {}

        /** One visit's unpersisted native chooser viewport. */
        default int roleChooserScroll() { return 0; }

        /** One explicitly reopened voice row on the same covered M122 visit. */
        default VoiceBookmark voiceBookmark() { return null; }

        /** The one explicitly reopened Outfit row of this covered M122 visit. */
        default OutfitBookmark outfitBookmark() { return null; }
    }

    /** Display a committed value even when no alternative can be selected. Never an ID or a trial. */
    default String currentLabel(Row row) { return null; }

    /** Home may additionally offer status and preparation when no original is ready. */
    default boolean offersAppearanceActions() { return true; }

    /** Other owners can authorize an individual role action without borrowing Home. */
    default boolean offersAppearanceActions(Row row) { return offersAppearanceActions(); }

    /** Only offer a voice change with named, prepared alternatives for this look. */
    default boolean hasVoiceChoices(Row row) { return false; }

    boolean openAppearance(Row row, Owner owner);
    /** An open passive roster may bookmark its viewport, never a selection or apply request. */
    default int rosterScrollForReturn(Owner owner) { return -1; }

    /** A passive checked installed package only, never an in-flight trial. */
    default VoiceBookmark voiceBookmarkForReturn(Owner owner) { return null; }

    /** Revalidate a passive voice identity without consuming it or authorizing an apply. */
    default boolean acceptsVoiceBookmark(VoiceBookmark bookmark) { return false; }

    default OutfitBookmark outfitBookmarkForReturn(Owner owner) { return null; }

    /** Only an admitted current visit can retain the opaque passive bookmark. */
    default boolean acceptsOutfitBookmark(OutfitBookmark bookmark) { return false; }

    void closeAppearance(Owner owner);
}
