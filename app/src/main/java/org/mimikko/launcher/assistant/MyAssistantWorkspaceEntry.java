package org.mimikko.launcher.assistant;

import android.content.Context;
import android.view.View;

import java.util.function.BooleanSupplier;

import org.mimikko.launcher.assistant.MyAssistantRoute.ResetReceipt;
import org.mimikko.launcher.companion.ClassicWardrobeEntry;

/** Opens the existing offline Assistant on the originating local page, not off-screen P9. */
public final class MyAssistantWorkspaceEntry {
    /** Navigation only: no dialog, draft, renderer lease or preference value. */
    public enum ReturnPage {
        PROFILE, SETTINGS, REMINDERS, RULES, ROSTER, VOICE_DRAFT, OUTFIT_DRAFT;

        boolean includesSettings() { return this == SETTINGS || this == REMINDERS; }
    }

    /** In-process configuration reading position only; no settings values or owning views. */
    public static final class ReadingPosition {
        private final int settings, reminders;

        private ReadingPosition(int settings, int reminders) {
            this.settings = settings;
            this.reminders = reminders;
        }
    }

    private static final BooleanSupplier RESET_UNAVAILABLE = () -> false;

    private final Context home;
    private MyAssistantRoute route;
    private View coveredSurface;
    private boolean coveredRules;
    private ResetReceipt coveredResetReceipt;
    private int coveredRosterScroll = -1;
    private ClassicWardrobeEntry.VoiceBookmark coveredVoice;
    private ClassicWardrobeEntry.OutfitBookmark coveredOutfit;
    private int coveredSettingsScroll, coveredProfileScroll, coveredReminderScroll;

    public MyAssistantWorkspaceEntry(Context home) {
        this.home = home;
    }

    public boolean open(View page) {
        return mount(page, null, null, ReturnPage.PROFILE, 0, 0, 0);
    }

    public boolean openForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset) {
        return mount(page, profile, reset == null ? RESET_UNAVAILABLE : reset, ReturnPage.PROFILE, 0, 0, 0);
    }

    public boolean reopenForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset,
            ReturnPage destination) {
        // Like the original local Rules dialog, this step survives a cover of
        // its existing view only. An Activity recreation keeps just M122.
        if (destination == ReturnPage.RULES && (!coveredRules || page != coveredSurface)) {
            destination = ReturnPage.PROFILE;
        }
        if (destination == ReturnPage.ROSTER && (page != coveredSurface || coveredRosterScroll < 0)) {
            destination = ReturnPage.PROFILE;
        }
        if (destination == ReturnPage.VOICE_DRAFT && (page != coveredSurface || coveredVoice == null
                || profile == null || !profile.acceptsVoiceBookmark(coveredVoice))) {
            destination = ReturnPage.PROFILE;
        }
        if (destination == ReturnPage.OUTFIT_DRAFT && (page != coveredSurface || coveredOutfit == null
                || profile == null || !profile.acceptsOutfitBookmark(coveredOutfit))) {
            destination = ReturnPage.PROFILE;
        }
        // An unavailable M128 reset is still M128, never the Home reset path.
        int scroll = destination != null && destination.includesSettings() && page == coveredSurface
                ? coveredSettingsScroll : 0;
        int reminders = destination == ReturnPage.REMINDERS && page == coveredSurface
                ? coveredReminderScroll : 0;
        return mount(page, profile, reset == null ? RESET_UNAVAILABLE : reset, destination, scroll,
                page == coveredSurface ? coveredProfileScroll : 0, reminders);
    }

    private boolean mount(View page, ClassicWardrobeEntry profile, BooleanSupplier foregroundReset,
            ReturnPage destination, int scroll, int profileScroll, int reminderScroll) {
        if (destination == null || page == null || !page.isAttachedToWindow() || !page.isShown()
                || !page.hasWindowFocus()) return false;
        ResetReceipt restoreReceipt = destination == ReturnPage.SETTINGS && page == coveredSurface
                && foregroundReset != null && coveredResetReceipt != null && coveredResetReceipt.stillApplies()
                        ? coveredResetReceipt : null;
        int rosterScroll = destination == ReturnPage.ROSTER ? coveredRosterScroll : -1;
        ClassicWardrobeEntry.VoiceBookmark voice = destination == ReturnPage.VOICE_DRAFT && page == coveredSurface
                ? coveredVoice : null;
        ClassicWardrobeEntry.OutfitBookmark outfit = destination == ReturnPage.OUTFIT_DRAFT && page == coveredSurface
                ? coveredOutfit : null;
        dispose();
        route = new MyAssistantRoute(home, page, profile, foregroundReset);
        route.restoreVoiceBookmark(voice);
        route.restoreOutfitBookmark(outfit);
        try {
            route.open(destination, scroll, profileScroll, reminderScroll, rosterScroll, restoreReceipt);
            return true;
        } catch (RuntimeException unavailable) {
            dispose();
            return false;
        }
    }

    public ReadingPosition configurationReadingPosition(ReturnPage destination) {
        if (route != null || coveredSurface == null || destination == null || !destination.includesSettings()) {
            return null;
        }
        int reminders = destination == ReturnPage.REMINDERS ? coveredReminderScroll : 0;
        return coveredSettingsScroll > 0 || reminders > 0
                ? new ReadingPosition(coveredSettingsScroll, reminders) : null;
    }

    /** Only the Activity's matching, consumed configuration bookmark can seed these offsets. */
    public void restoreConfigurationReadingPosition(View page, ReturnPage destination, ReadingPosition position) {
        if (position == null || route != null || coveredSurface != null || page == null
                || !page.isAttachedToWindow() || !page.isShown() || !page.hasWindowFocus()
                || destination == null || !destination.includesSettings()) return;
        coveredSurface = page;
        coveredSettingsScroll = position.settings;
        coveredReminderScroll = destination == ReturnPage.REMINDERS ? position.reminders : 0;
    }

    public ReturnPage pauseForReturn() {
        if (route == null) return null; // An earlier cover can still be waiting for focus.
        ReturnPage destination = route.returnPage();
        ClassicWardrobeEntry.VoiceBookmark voice = destination == ReturnPage.PROFILE
                ? route.voiceBookmarkForReturn() : null;
        if (voice != null) destination = ReturnPage.VOICE_DRAFT;
        ClassicWardrobeEntry.OutfitBookmark outfit = destination == ReturnPage.PROFILE
                ? route.outfitBookmarkForReturn() : null;
        if (outfit != null) destination = ReturnPage.OUTFIT_DRAFT;
        int scroll = destination != null && destination.includesSettings() ? route.settingsScrollForReturn() : 0;
        int profileScroll = destination != null ? route.profileScrollForReturn() : 0;
        int reminders = destination == ReturnPage.REMINDERS ? route.reminderScrollForReturn() : 0;
        boolean rules = destination == ReturnPage.RULES;
        ResetReceipt receipt = destination == ReturnPage.SETTINGS ? route.resetReceiptForReturn() : null;
        int rosterScroll = destination == ReturnPage.ROSTER ? route.rosterScrollForReturn() : -1;
        View origin = rules || receipt != null || voice != null || outfit != null || rosterScroll >= 0 || scroll > 0
                || profileScroll > 0 || reminders > 0 ? route.source() : null;
        dispose();
        coveredSurface = origin;
        coveredRules = rules;
        coveredRosterScroll = rosterScroll;
        coveredVoice = voice;
        coveredOutfit = outfit;
        coveredResetReceipt = receipt;
        coveredSettingsScroll = scroll;
        coveredProfileScroll = profileScroll;
        coveredReminderScroll = reminders;
        return destination;
    }

    public void dispose() {
        coveredSurface = null;
        coveredRules = false;
        coveredRosterScroll = -1;
        coveredVoice = null;
        coveredOutfit = null;
        coveredResetReceipt = null;
        coveredSettingsScroll = coveredProfileScroll = coveredReminderScroll = 0;
        MyAssistantRoute previous = route;
        route = null;
        if (previous != null) previous.dispose();
    }
}
