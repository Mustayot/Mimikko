package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.CompoundButton;
import android.widget.ScrollView;
import android.widget.Toast;
import android.widget.TextView;

import com.android.launcher3.R;
import com.android.launcher3.PrivatePageSkin;

import org.mimikko.launcher.assistant.MyAssistantWorkspaceEntry.ReturnPage;
import org.mimikko.launcher.companion.ClassicReadiness;
import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import org.mimikko.launcher.companion.CompanionDisplayControls;
import org.mimikko.launcher.companion.CompanionRandomNoticeControls;
import org.mimikko.launcher.companion.CompanionVoiceControls;

import java.util.function.BooleanSupplier;

/** M122 profile and M123 Settings on their owning Home or dedicated Assistant route. */
final class MyAssistantRoute implements View.OnAttachStateChangeListener {
    private final Context context;
    private final View servicePage;
    private ClassicWardrobeEntry wardrobe;
    private BooleanSupplier foregroundReset;
    private ClassicWardrobeEntry.Owner appearance, profileReturn;
    private ClassicWardrobeEntry.VoiceBookmark coveredVoice;
    private ClassicWardrobeEntry.OutfitBookmark coveredOutfit;
    private ScrollView profileViewport;
    private Runnable removeProfileScroll;
    private int pendingProfileScroll;
    private ViewTreeObserver menuTree;
    private ViewTreeObserver.OnWindowFocusChangeListener refreshRows;
    private Runnable refreshMenu;
    private AlertDialog menu;
    private PrivatePageSkin menuSkin, settingsSkin;
    private AlertDialog settings;
    private AlertDialog settingsOnFocus;
    private AlertDialog roleChooserOnFocus;
    private int pendingRosterScroll;
    private boolean remindersPending;
    private ResetReceipt resetReceipt;
    private int pendingReminderScroll;
    private Runnable removeSettingsChildObserver;
    private ScrollView settingsViewport;
    private int pendingSettingsScroll;
    private ViewTreeObserver settingsScrollTree;
    private ViewTreeObserver.OnPreDrawListener restoreSettingsScroll;
    private AlertDialog rules;
    private AlertDialog rulesOnFocus;
    private CompanionVoiceControls voiceControls;
    private CompanionDisplayControls displayControls;
    private CompanionRandomNoticeControls randomNoticeControls;
    private AlertDialog resetNotice;
    private boolean disposed;

    /** Navigation only. This never retains the capability to write a role's position. */
    static final class ResetReceipt {
        private final String selectedRole = ClassicReadiness.selectedHomeRole();

        boolean stillApplies() {
            // Missing published readiness is not evidence of a replacement. An independently
            // prepared Assistant has no published Home selection; a new Home role supersedes it.
            String current = ClassicReadiness.selectedHomeRole();
            return current == null || current.equals(selectedRole);
        }
    }

    MyAssistantRoute(Context context, View servicePage) {
        this(context, servicePage, null);
    }

    MyAssistantRoute(Context context, View servicePage, ClassicWardrobeEntry wardrobe) {
        this(context, servicePage, wardrobe, null);
    }

    MyAssistantRoute(Context context, View servicePage, ClassicWardrobeEntry wardrobe,
            BooleanSupplier foregroundReset) {
        this.context = context;
        this.foregroundReset = foregroundReset;
        this.wardrobe = wardrobe;
        this.servicePage = servicePage;
        servicePage.addOnAttachStateChangeListener(this);
    }

    void open() { open(ReturnPage.PROFILE, 0, 0, 0, -1, null); }

    ResetReceipt resetReceiptForReturn() {
        return resetReceipt != null && (resetNotice == null || resetNotice.isShowing())
                && resetReceipt.stillApplies() ? resetReceipt : null;
    }

    void open(ReturnPage destination, int settingsScroll, int profileOffset, int reminderOffset,
            int rosterOffset, ResetReceipt receipt) {
        if (disposed || menu != null || !servicePage.isAttachedToWindow()) return;
        resetReceipt = receipt;
        profileReturn = null;
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant, null);
        profileViewport = content.findViewById(R.id.my_assistant_screen_scroll);
        AlertDialog prompt = new AlertDialog.Builder(context).setView(content).create();
        menu = prompt;
        settingsOnFocus = destination.includesSettings() ? prompt : null;
        rulesOnFocus = destination == ReturnPage.RULES ? prompt : null;
        roleChooserOnFocus = rosterOffset >= 0 ? prompt : null;
        pendingRosterScroll = Math.max(0, rosterOffset);
        remindersPending = destination == ReturnPage.REMINDERS;
        pendingReminderScroll = remindersPending ? reminderOffset : 0;
        pendingSettingsScroll = destination.includesSettings() ? settingsScroll : 0;
        content.findViewById(R.id.my_assistant_screen_back).setOnClickListener(v -> {
            if (interactiveParent(prompt) && v.isAttachedToWindow() && v.hasWindowFocus()) close();
        });
        View settingsRow = content.findViewById(R.id.my_assistant_settings);
        TextView settingsTitle = settingsRow.findViewById(R.id.my_assistant_data_title);
        settingsTitle.setText(R.string.my_assistant_settings);
        settingsRow.setContentDescription(settingsTitle.getText());
        settingsRow.setOnClickListener(v -> {
            // A queued native click must not replace a chooser that now owns the window.
            if (v.isAttachedToWindow() && v.isShown() && v.isEnabled() && v.hasWindowFocus()) {
                openSettings(prompt);
            }
        });
        prompt.setOnDismissListener(v -> {
            if (menu == prompt) close();
        });
        View rulesRow = content.findViewById(R.id.my_assistant_exchange_rules);
        rulesRow.setOnClickListener(v -> {
            if (v.isAttachedToWindow() && v.isShown() && v.isEnabled() && v.hasWindowFocus()) openRules(prompt);
        });
        content.findViewById(R.id.my_assistant_exchange)
                .setOnClickListener(v -> { if (v.hasWindowFocus()) requestExchange(prompt); });
        Runnable[] fields = {
                field(prompt, content, R.id.my_assistant_role, R.string.classic_role_current,
                        ClassicWardrobeEntry.Row.ASSISTANT),
                field(prompt, content, R.id.my_assistant_outfit, R.string.classic_wardrobe_outfit,
                        ClassicWardrobeEntry.Row.OUTFIT),
                field(prompt, content, R.id.my_assistant_color, R.string.classic_wardrobe_color,
                        ClassicWardrobeEntry.Row.COLOR),
                field(prompt, content, R.id.my_assistant_level, R.string.classic_voice_level,
                        ClassicWardrobeEntry.Row.LEVEL),
                field(prompt, content, R.id.my_assistant_language, R.string.classic_voice_language,
                        ClassicWardrobeEntry.Row.LANGUAGE),
                field(prompt, content, R.id.my_assistant_salutation, R.string.classic_voice_salutation,
                        ClassicWardrobeEntry.Row.SALUTATION)
        };
        renderProfile(content);
        for (Runnable field : fields) field.run();
        Runnable refreshIfFocused = () -> {
            if (!interactiveParent(prompt) || !content.isAttachedToWindow() || !content.hasWindowFocus()) return;
            renderProfile(content);
            for (Runnable field : fields) field.run();
            openBookmarkedSettings(prompt, content);
            openBookmarkedRules(prompt, content, rulesRow);
            openBookmarkedRoleChooser(prompt, content);
        };
        refreshMenu = refreshIfFocused;
        refreshRows = focused -> {
            if (focused) refreshIfFocused.run();
        };
        prompt.show();
        if (refreshRows != null && ownsParent(prompt)) {
            Window window = prompt.getWindow();
            menuSkin = PrivatePageSkin.assistantProfile(context, window, content);
            if (menuSkin != null) menuSkin.resume();
            if (window != null) window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT);
            menuTree = content.getViewTreeObserver();
            menuTree.addOnWindowFocusChangeListener(refreshRows);
            restoreProfileViewport(prompt, profileViewport, profileOffset);
            // The initial dialog-focus notification can precede listener registration.
            openBookmarkedSettings(prompt, content);
            openBookmarkedRules(prompt, content, rulesRow);
            openBookmarkedRoleChooser(prompt, content);
        }
    }

    private void restoreProfileViewport(AlertDialog parent, ScrollView viewport, int offset) {
        if (viewport == null || offset <= 0) return;
        pendingProfileScroll = offset;
        ViewTreeObserver tree = viewport.getViewTreeObserver();
        ViewTreeObserver.OnPreDrawListener listener = () -> {
            if (pendingProfileScroll <= 0 || !ownsParent(parent) || profileViewport != viewport
                    || !viewport.isAttachedToWindow()) return true;
            clearProfileScroll();
            viewport.scrollTo(0, offset);
            return true;
        };
        removeProfileScroll = () -> {
            ViewTreeObserver current = tree.isAlive() ? tree : viewport.getViewTreeObserver();
            if (current.isAlive()) current.removeOnPreDrawListener(listener);
        };
        tree.addOnPreDrawListener(listener);
    }

    private void clearProfileScroll() {
        pendingProfileScroll = 0;
        Runnable remove = removeProfileScroll;
        removeProfileScroll = null;
        if (remove != null) remove.run();
    }

    ReturnPage returnPage() {
        if (menu == null || !ownsParent(menu)) return null;
        if (settingsOnFocus == menu || settings != null && settings.isShowing()) {
            return remindersPending || randomNoticeControls != null && randomNoticeControls.hasOpenDialog()
                    ? ReturnPage.REMINDERS : ReturnPage.SETTINGS;
        }
        if (foregroundReset != null && (rulesOnFocus == menu || rules != null && rules.isShowing())) {
            return ReturnPage.RULES;
        }
        return rosterScrollForReturn() >= 0 ? ReturnPage.ROSTER : ReturnPage.PROFILE;
    }

    ClassicWardrobeEntry.VoiceBookmark voiceBookmarkForReturn() {
        if (foregroundReset == null || menu == null || !interactiveParent(menu) || wardrobe == null) return null;
        if (appearance != null) return wardrobe.voiceBookmarkForReturn(appearance);
        return wardrobe.acceptsVoiceBookmark(coveredVoice) ? coveredVoice : null;
    }

    void restoreVoiceBookmark(ClassicWardrobeEntry.VoiceBookmark bookmark) {
        if (foregroundReset != null && menu == null && !disposed && wardrobe != null
                && wardrobe.acceptsVoiceBookmark(bookmark)) coveredVoice = bookmark;
    }

    ClassicWardrobeEntry.OutfitBookmark outfitBookmarkForReturn() {
        if (foregroundReset == null || menu == null || !interactiveParent(menu) || wardrobe == null) return null;
        if (appearance != null) return wardrobe.outfitBookmarkForReturn(appearance);
        return wardrobe.acceptsOutfitBookmark(coveredOutfit) ? coveredOutfit : null;
    }

    void restoreOutfitBookmark(ClassicWardrobeEntry.OutfitBookmark bookmark) {
        if (foregroundReset != null && menu == null && !disposed && wardrobe != null
                && wardrobe.acceptsOutfitBookmark(bookmark)) coveredOutfit = bookmark;
    }

    int rosterScrollForReturn() {
        if (foregroundReset == null || menu == null || !interactiveParent(menu) || wardrobe == null) return -1;
        if (roleChooserOnFocus == menu) return pendingRosterScroll;
        return appearance == null ? -1 : wardrobe.rosterScrollForReturn(appearance);
    }

    View source() { return servicePage; }

    int profileScrollForReturn() {
        if (foregroundReset == null || profileViewport == null) return 0;
        return pendingProfileScroll > 0 ? pendingProfileScroll : profileViewport.getScrollY();
    }

    int settingsScrollForReturn() {
        if (foregroundReset == null) return 0; // This bookmark belongs to M128 only.
        if (pendingSettingsScroll > 0) return pendingSettingsScroll;
        return settingsViewport == null ? 0 : settingsViewport.getScrollY();
    }

    int reminderScrollForReturn() {
        if (foregroundReset == null) return 0;
        if (remindersPending) return pendingReminderScroll;
        return randomNoticeControls == null ? 0 : randomNoticeControls.scrollForReturn();
    }

    private void openBookmarkedSettings(AlertDialog parent, View content) {
        if (settingsOnFocus != parent || !interactiveParent(parent)
                || !content.isAttachedToWindow() || !content.hasWindowFocus()) return;
        openSettings(parent);
    }

    private void openBookmarkedRules(AlertDialog parent, View content, View row) {
        if (rulesOnFocus != parent || !interactiveParent(parent)
                || !content.isAttachedToWindow() || !content.hasWindowFocus()
                || !row.isAttachedToWindow() || !row.isShown() || !row.isEnabled() || !row.hasWindowFocus()) return;
        openRules(parent);
    }

    private void openBookmarkedRoleChooser(AlertDialog parent, View content) {
        if (roleChooserOnFocus != parent || !interactiveParent(parent)
                || !content.isAttachedToWindow() || !content.hasWindowFocus()) return;
        roleChooserOnFocus = null;
        int scroll = pendingRosterScroll;
        pendingRosterScroll = 0;
        View role = content.findViewById(R.id.my_assistant_role);
        // Re-read the roster through the current profile, never reuse the old
        // picker or any action tied to its previously presented binding.
        if (role.isEnabled() && role.isShown()) openAppearance(parent, role, ClassicWardrobeEntry.Row.ASSISTANT, scroll);
    }

    private boolean ownsParent(AlertDialog parent) {
        return !disposed && menu == parent && parent.isShowing() && servicePage.isAttachedToWindow();
    }

    private boolean interactiveParent(AlertDialog parent) {
        return ownsParent(parent) && settings == null && rules == null;
    }

    private void refreshAfterChild(AlertDialog parent) {
        // Android may restore focus before delivering OnDismiss. Reconsider the same
        // visible parent once its exact child is cleared, without waiting for another focus event.
        if (interactiveParent(parent) && refreshMenu != null) refreshMenu.run();
    }

    private void renderProfile(View content) {
        boolean source = originalSource();
        ClassicWardrobeEntry.Profile profile = source ? wardrobe.currentProfile() : null;
        TextView name = content.findViewById(R.id.my_assistant_profile_name);
        if (profile != null && profile.name != null) {
            name.setText(profile.name);
        } else if (profile != null) {
            name.setText(R.string.classic_role_current);
        } else {
            name.setText(wardrobe != null && !source ? R.string.my_assistant_source_unconfigured
                    : R.string.my_assistant_unprepared);
        }
        TextView level = content.findViewById(R.id.my_assistant_profile_level);
        // Official M122 starts a signed-out visit at Lv 1. This is presentation,
        // not a reason to reset the installed voice package or award progression.
        level.setText(profile != null ? context.getString(R.string.my_assistant_profile_level, 1) : "");
        level.setVisibility(profile != null ? View.VISIBLE : View.GONE);
        // The original logged-out branch displays an empty reward record, not the separate
        // development bird's progression or an invented response from the former service.
        content.findViewById(R.id.my_assistant_guest_rewards)
                .setVisibility(profile != null ? View.VISIBLE : View.GONE);
    }

    private boolean originalSource() {
        return wardrobe != null && ClassicReadiness.hasOriginalSource();
    }

    private void requestExchange(AlertDialog parent) {
        if (!interactiveParent(parent) || !originalSource() || wardrobe.currentProfile() == null) return;
        coveredVoice = null;
        coveredOutfit = null;
        Toast.makeText(context, R.string.my_assistant_exchange_unavailable, Toast.LENGTH_SHORT).show();
    }

    private void openRules(AlertDialog parent) {
        if (!interactiveParent(parent)) return;
        coveredVoice = null;
        coveredOutfit = null;
        rulesOnFocus = null;
        AlertDialog prompt = new AlertDialog.Builder(context)
                .setTitle(R.string.my_assistant_exchange_rules_title)
                .setMessage(R.string.my_assistant_exchange_rules_body)
                .setNegativeButton(R.string.my_assistant_exchange_rules_ack, null)
                .create();
        rules = prompt;
        closeAppearance();
        if (!ownsParent(parent) || rules != prompt) return;
        prompt.setOnDismissListener(v -> {
            if (rules != prompt) return;
            rules = null;
            refreshAfterChild(parent);
        });
        prompt.show();
    }

    // The donor ListItem keeps the label separate from the observed value.
    private Runnable field(AlertDialog parent, View content, int id, int label, ClassicWardrobeEntry.Row row) {
        View target = content.findViewById(id);
        TextView title = target.findViewById(R.id.my_assistant_data_title);
        TextView valueView = target.findViewById(R.id.my_assistant_data_value);
        View arrow = target.findViewById(R.id.my_assistant_data_arrow);
        title.setText(label);
        boolean voice = voiceRow(row);
        return () -> {
            boolean available = originalSource();
            String value = available ? wardrobe.currentLabel(row) : null;
            boolean canOpen = available && wardrobe.offersAppearanceActions(row)
                    && (!voice || wardrobe.hasVoiceChoices(row));
            valueView.setText(value == null ? "" : value);
            valueView.setVisibility(value == null ? View.GONE : View.VISIBLE);
            target.setContentDescription(value == null ? title.getText() : title.getText() + "\n" + value);
            target.setVisibility(canOpen || value != null ? View.VISIBLE : View.GONE);
            target.setOnClickListener(canOpen ? v -> openAppearance(parent, v, row) : null);
            target.setClickable(canOpen);
            target.setFocusable(canOpen);
            target.setEnabled(canOpen);
            arrow.setVisibility(canOpen ? View.VISIBLE : View.INVISIBLE);
        };
    }

    private static boolean voiceRow(ClassicWardrobeEntry.Row row) {
        return row == ClassicWardrobeEntry.Row.LANGUAGE || row == ClassicWardrobeEntry.Row.LEVEL
                || row == ClassicWardrobeEntry.Row.SALUTATION;
    }

    private void openAppearance(AlertDialog parent, View row, ClassicWardrobeEntry.Row choice) {
        openAppearance(parent, row, choice, 0);
    }

    private void openAppearance(AlertDialog parent, View row, ClassicWardrobeEntry.Row choice, int rosterScroll) {
        ClassicWardrobeEntry route = wardrobe;
        if (route == null) return;
        ClassicWardrobeEntry.VoiceBookmark prior = coveredVoice;
        ClassicWardrobeEntry.OutfitBookmark priorOutfit = coveredOutfit;
        coveredVoice = null;
        coveredOutfit = null; // Exactly one explicitly reopened row can consume the passive check.
        ClassicWardrobeEntry.Owner owner = new ClassicWardrobeEntry.Owner() {
            private int profileOffset;
            private ClassicWardrobeEntry.VoiceBookmark restoredVoice = prior;
            private ClassicWardrobeEntry.OutfitBookmark restoredOutfit = priorOutfit;

            @Override public View source() { return row; }
            @Override public int roleChooserScroll() { return rosterScroll; }
            @Override public ClassicWardrobeEntry.VoiceBookmark voiceBookmark() {
                ClassicWardrobeEntry.VoiceBookmark bookmark = restoredVoice;
                restoredVoice = null;
                return bookmark != null && bookmark.row() == choice ? bookmark : null;
            }

            @Override public ClassicWardrobeEntry.OutfitBookmark outfitBookmark() {
                ClassicWardrobeEntry.OutfitBookmark bookmark = restoredOutfit;
                restoredOutfit = null;
                return choice == ClassicWardrobeEntry.Row.OUTFIT ? bookmark : null;
            }

            @Override public boolean current() {
                return wardrobe == route && interactiveParent(parent) && originalSource()
                        && route.offersAppearanceActions(choice) && row.isAttachedToWindow();
            }

            @Override public boolean leaveForApply() {
                if (appearance != this || !current()) return false;
                boolean returnToProfile = choice == ClassicWardrobeEntry.Row.COLOR || voiceRow(choice)
                        || choice == ClassicWardrobeEntry.Row.OUTFIT || choice == ClassicWardrobeEntry.Row.ASSISTANT;
                if (returnToProfile && profileViewport != null) {
                    profileOffset = pendingProfileScroll > 0 ? pendingProfileScroll : profileViewport.getScrollY();
                }
                close(returnToProfile ? this : null);
                return true;
            }

            private boolean canReturnProfile() {
                return profileReturn == this && !disposed && menu == null && wardrobe == route && originalSource()
                        && servicePage.isAttachedToWindow() && servicePage.isShown() && servicePage.hasWindowFocus()
                        && route.currentProfile() != null;
            }

            @Override public View homeProfileReturnSource() {
                return foregroundReset == null
                        && (choice == ClassicWardrobeEntry.Row.COLOR || choice == ClassicWardrobeEntry.Row.OUTFIT
                            || choice == ClassicWardrobeEntry.Row.ASSISTANT || voiceRow(choice))
                        && canReturnProfile() ? servicePage : null;
            }

            @Override public void homeVoiceApplied() { returnAfterHomeVoice(); }

            @Override public void homeVoiceApplyFailed() { returnAfterHomeVoice(); }

            private void returnAfterHomeVoice() {
                if (foregroundReset == null && voiceRow(choice)) returnAfterApply(null);
            }

            @Override public void homeRoleApplied(int scroll) { returnAfterHomeRole(scroll); }

            @Override public void homeRoleApplyFailed(int scroll) { returnAfterHomeRole(scroll); }

            private void returnAfterHomeRole(int scroll) {
                if (foregroundReset == null && choice == ClassicWardrobeEntry.Row.ASSISTANT) {
                    returnAfterApply(null, Math.max(0, scroll));
                }
            }

            @Override public void homeQuietOutfitApplied() { returnAfterHomeOutfit(); }

            @Override public void homeOutfitApplyFailed() { returnAfterHomeOutfit(); }

            private void returnAfterHomeOutfit() {
                if (foregroundReset == null && choice == ClassicWardrobeEntry.Row.OUTFIT) returnAfterApply(null);
            }

            @Override public void colorApplied(BooleanSupplier reset) {
                if (choice == ClassicWardrobeEntry.Row.COLOR) returnAfterApply(reset);
            }

            @Override public void homeColorApplyFailed() {
                if (foregroundReset == null && choice == ClassicWardrobeEntry.Row.COLOR) returnAfterApply(null);
            }

            @Override public void colorApplyFailed(BooleanSupplier reset) {
                if (foregroundReset != null && choice == ClassicWardrobeEntry.Row.COLOR) returnAfterApply(reset);
            }

            @Override public void voiceApplied(BooleanSupplier reset) { returnAfterVoice(reset); }

            @Override public void voiceApplyFailed(BooleanSupplier reset) { returnAfterVoice(reset); }

            private void returnAfterVoice(BooleanSupplier reset) {
                if (foregroundReset != null && voiceRow(choice)) returnAfterApply(reset);
            }

            @Override public void outfitApplied(BooleanSupplier reset) { returnAfterOutfit(reset); }

            @Override public void outfitApplyFailed(BooleanSupplier reset) { returnAfterOutfit(reset); }

            private void returnAfterOutfit(BooleanSupplier reset) {
                if (foregroundReset != null && choice == ClassicWardrobeEntry.Row.OUTFIT) returnAfterApply(reset);
            }

            @Override public void roleApplied(BooleanSupplier reset, int scroll) { returnAfterRole(reset, scroll); }

            @Override public void roleApplyFailed(BooleanSupplier reset, int scroll) { returnAfterRole(reset, scroll); }

            private void returnAfterRole(BooleanSupplier reset, int scroll) {
                if (foregroundReset != null && choice == ClassicWardrobeEntry.Row.ASSISTANT) {
                    returnAfterApply(reset, Math.max(0, scroll));
                }
            }

            private void returnAfterApply(BooleanSupplier reset) { returnAfterApply(reset, -1); }

            private void returnAfterApply(BooleanSupplier reset, int scroll) {
                boolean current = canReturnProfile();
                if (profileReturn == this) profileReturn = null;
                if (!current) return;
                // Only M128's reset capability was retired with the replaced view.
                if (foregroundReset != null) foregroundReset = reset == null ? () -> false : reset;
                try {
                    open(ReturnPage.PROFILE, 0, profileOffset, 0, scroll, null);
                } catch (RuntimeException unavailable) {
                    close(); // The commitment is unaffected if the dialog cannot be recreated.
                }
            }
        };
        if (owner.current() && row.hasWindowFocus()
                && route.openAppearance(choice, owner)) {
            if (owner.current()) {
                rulesOnFocus = null;
                appearance = owner;
            } else route.closeAppearance(owner);
        }
    }

    private void openSettings(AlertDialog parent) {
        if (!interactiveParent(parent)) return;
        coveredVoice = null;
        coveredOutfit = null;
        if (settingsOnFocus == parent) settingsOnFocus = null;
        rulesOnFocus = null;
        AlertDialog.Builder page = new AlertDialog.Builder(context, R.style.ClassicAssistantPage);
        View content = LayoutInflater.from(page.getContext()).inflate(R.layout.my_assistant_settings_screen, null);
        CompoundButton master = content.findViewById(R.id.my_assistant_voice_master);
        CompoundButton dressUp = content.findViewById(R.id.my_assistant_dressup_voice);
        CompoundButton shake = content.findViewById(R.id.my_assistant_shake_voice);
        CompoundButton touch = content.findViewById(R.id.my_assistant_touch_voice);
        CompoundButton battery = content.findViewById(R.id.my_assistant_battery_voice);
        CompoundButton network = content.findViewById(R.id.my_assistant_network_voice);
        CompoundButton appVoice = content.findViewById(R.id.my_assistant_app_voice);
        CompoundButton show = content.findViewById(R.id.my_assistant_show_character);
        CompoundButton interactive = content.findViewById(R.id.my_assistant_character_touch);
        CompoundButton positionLock = content.findViewById(R.id.my_assistant_position_lock);
        AlertDialog prompt = page.setView(content).create();
        content.<TextView>findViewById(R.id.assistant_page_title).setText(R.string.my_assistant_settings);
        content.findViewById(R.id.my_assistant_screen_back).setOnClickListener(v -> {
            if (isCurrent(parent, prompt) && v.isAttachedToWindow() && v.hasWindowFocus()
                    && resetNotice == null && !randomNoticeControls.hasOpenDialog()) prompt.dismiss();
        });
        settings = prompt;
        closeAppearance();
        if (!ownsParent(parent) || settings != prompt) return;
        SharedPreferences preferences = CompanionVoiceControls.preferences(context);
        BooleanSupplier owner = () -> isCurrent(parent, prompt);
        // Keep observing preferences beneath an owned child, but deliver no
        // checked mutation from a queued Switch callback to that covered window.
        BooleanSupplier interactiveOwner = () -> owner.getAsBoolean() && content.isAttachedToWindow()
                && content.isShown() && content.hasWindowFocus() && resetNotice == null
                && randomNoticeControls != null && !randomNoticeControls.hasOpenDialog();
        voiceControls = CompanionVoiceControls.forAssistant(preferences,
                master, dressUp, shake, touch, battery, network, appVoice, owner, interactiveOwner);
        displayControls = CompanionDisplayControls.forAssistant(preferences,
                show, interactive, owner, interactiveOwner);
        displayControls.bindPositionLock(positionLock);
        randomNoticeControls = new CompanionRandomNoticeControls(context, preferences,
                content.findViewById(R.id.my_assistant_random_notice), () -> isCurrent(parent, prompt),
                () -> resetNotice == null);
        bindSettingDescription(content, R.id.my_assistant_voice_master,
                R.id.my_assistant_voice_master_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_dressup_voice,
                R.id.my_assistant_dressup_voice_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_shake_voice,
                R.id.my_assistant_shake_voice_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_touch_voice,
                R.id.my_assistant_touch_voice_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_battery_voice,
                R.id.my_assistant_battery_voice_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_network_voice,
                R.id.my_assistant_network_voice_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_app_voice,
                R.id.my_assistant_app_voice_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_show_character,
                R.id.my_assistant_show_character_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_character_touch,
                R.id.my_assistant_character_touch_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_position_lock,
                R.id.my_assistant_position_lock_description, interactiveOwner);
        bindSettingDescription(content, R.id.my_assistant_random_notice,
                R.id.my_assistant_random_notice_description, interactiveOwner);
        String homeRole = foregroundReset == null ? ClassicReadiness.selectedHomeRole() : null;
        content.findViewById(R.id.my_assistant_position_reset)
                .setOnClickListener(v -> {
                    if (v.isAttachedToWindow() && v.hasWindowFocus()) resetPosition(parent, prompt, homeRole);
                });
        prompt.setOnDismissListener(v -> {
            if (settings != prompt) return;
            clearSettings();
            refreshAfterChild(parent);
        });
        prompt.show();
        Window window = prompt.getWindow();
        if (isCurrent(parent, prompt)) {
            settingsSkin = PrivatePageSkin.assistantPage(context, window, content, R.id.assistant_child_toolbar);
            if (settingsSkin != null) settingsSkin.resume();
        }
        if (window != null) window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        voiceControls.attach();
        displayControls.attach();
        randomNoticeControls.attach();
        bindSettingsViewport(parent, prompt, content.findViewById(R.id.my_assistant_settings_body));
        bindSettingsChildReturn(parent, prompt, content);
    }

    private static void bindSettingDescription(View content, int controlId, int descriptionId,
            BooleanSupplier interactiveOwner) {
        TextView control = content.findViewById(controlId);
        TextView description = content.findViewById(descriptionId);
        // The original preference item treats its title and summary as one action.
        // Keep the native Switch/Button as the sole accessible and keyboard target.
        control.setContentDescription(control.getText() + "\n" + description.getText());
        description.setOnClickListener(view -> {
            if (interactiveOwner.getAsBoolean() && view.isAttachedToWindow() && view.hasWindowFocus()
                    && view.isShown() && control.isAttachedToWindow() && control.hasWindowFocus()
                    && control.isShown() && control.isEnabled()) control.performClick();
        });
    }

    private void bindSettingsChildReturn(AlertDialog parent, AlertDialog child, View content) {
        if ((!remindersPending && resetReceipt == null) || !isCurrent(parent, child)) return;
        Runnable restore = () -> {
            if (!isCurrent(parent, child) || !content.isAttachedToWindow() || !content.hasWindowFocus()) return;
            if (resetReceipt != null && resetNotice == null) {
                // Recheck when Settings gains focus; it may have waited after the route returned.
                ResetReceipt receipt = resetReceipt;
                resetReceipt = null;
                if (receipt.stillApplies()) showResetReceipt(receipt);
            } else {
                if (!remindersPending || !randomNoticeControls.reopenForReturn(pendingReminderScroll)) return;
                remindersPending = false;
                pendingReminderScroll = 0;
            }
            clearSettingsChildObserver();
        };
        ViewTreeObserver tree = content.getViewTreeObserver();
        ViewTreeObserver.OnWindowFocusChangeListener observer = focused -> {
            if (focused) restore.run();
        };
        removeSettingsChildObserver = () -> {
            ViewTreeObserver current = tree.isAlive() ? tree : content.getViewTreeObserver();
            if (current.isAlive()) current.removeOnWindowFocusChangeListener(observer);
        };
        tree.addOnWindowFocusChangeListener(observer);
        restore.run(); // Dialog focus can precede listener registration.
    }

    private void clearSettingsChildObserver() {
        Runnable remove = removeSettingsChildObserver;
        removeSettingsChildObserver = null;
        if (remove != null) remove.run();
    }

    private void bindSettingsViewport(AlertDialog parent, AlertDialog child, ScrollView viewport) {
        if (!isCurrent(parent, child)) return;
        settingsViewport = viewport;
        if (viewport == null || pendingSettingsScroll <= 0) return;
        settingsScrollTree = viewport.getViewTreeObserver();
        restoreSettingsScroll = () -> {
            if (pendingSettingsScroll <= 0 || settingsViewport != viewport || !isCurrent(parent, child)
                    || !viewport.isAttachedToWindow()) return true;
            int offset = pendingSettingsScroll;
            clearSettingsScrollObserver();
            pendingSettingsScroll = 0;
            viewport.scrollTo(0, offset); // After layout, Android clamps to the current range.
            return true;
        };
        settingsScrollTree.addOnPreDrawListener(restoreSettingsScroll);
    }

    private void clearSettingsScrollObserver() {
        if (settingsScrollTree != null) {
            // Dialog.show() can register before the floating tree merges into the window.
            ViewTreeObserver tree = settingsScrollTree.isAlive()
                    ? settingsScrollTree : settingsViewport.getViewTreeObserver();
            if (tree.isAlive()) tree.removeOnPreDrawListener(restoreSettingsScroll);
        }
        settingsScrollTree = null;
        restoreSettingsScroll = null;
    }

    private void resetPosition(AlertDialog parent, AlertDialog prompt, String homeRole) {
        if (!isCurrent(parent, prompt) || resetReceipt != null || resetNotice != null
                || (randomNoticeControls != null && randomNoticeControls.hasOpenDialog())) return;
        ResetReceipt receipt = foregroundReset != null ? new ResetReceipt() : null;
        if (foregroundReset != null) {
            boolean applied;
            try {
                applied = foregroundReset.getAsBoolean();
            } catch (RuntimeException unavailable) {
                applied = false;
            }
            if (!isCurrent(parent, prompt)) return;
            if (!applied) {
                Toast.makeText(context, R.string.my_assistant_position_reset_unavailable, Toast.LENGTH_SHORT).show();
                return;
            }
        } else {
            if (!java.util.Objects.equals(homeRole, ClassicReadiness.selectedHomeRole())) return;
            displayControls.resetPosition(homeRole);
            if (!isCurrent(parent, prompt)) return;
        }
        if (receipt == null || receipt.stillApplies()) showResetReceipt(receipt);
    }

    private void showResetReceipt(ResetReceipt receipt) {
        AlertDialog result = new AlertDialog.Builder(context)
                .setMessage(R.string.my_assistant_position_reset_done)
                .setNegativeButton(R.string.my_assistant_position_reset_ack, null).create();
        resetReceipt = receipt;
        resetNotice = result;
        result.setOnDismissListener(v -> {
            if (resetNotice != result) return;
            resetNotice = null;
            resetReceipt = null;
        });
        result.show();
    }

    private boolean isCurrent(AlertDialog parent, AlertDialog prompt) {
        return !disposed && menu == parent && parent.isShowing()
                && settings == prompt && prompt.isShowing()
                && servicePage.isAttachedToWindow();
    }

    private void clearSettings() {
        settings = null;
        if (settingsSkin != null) settingsSkin.close();
        settingsSkin = null;
        remindersPending = false;
        resetReceipt = null;
        pendingReminderScroll = 0;
        clearSettingsChildObserver();
        clearSettingsScrollObserver();
        settingsViewport = null;
        pendingSettingsScroll = 0;
        if (voiceControls != null) voiceControls.detach();
        if (displayControls != null) displayControls.detach();
        CompanionRandomNoticeControls notices = randomNoticeControls;
        randomNoticeControls = null;
        if (notices != null) notices.close();
        voiceControls = null;
        displayControls = null;
        AlertDialog result = resetNotice;
        resetNotice = null;
        if (result != null) result.dismiss();
    }

    private void closeAppearance() {
        ClassicWardrobeEntry.Owner previous = appearance;
        appearance = null;
        if (previous != null) wardrobe.closeAppearance(previous);
    }

    private void close() { close(null); }

    private void close(ClassicWardrobeEntry.Owner returnOwner) {
        profileReturn = returnOwner;
        coveredVoice = null;
        coveredOutfit = null;
        clearProfileScroll();
        profileViewport = null;
        AlertDialog child = settings, help = rules, parent = menu;
        menu = null;
        if (menuSkin != null) menuSkin.close();
        menuSkin = null;
        settingsOnFocus = null;
        rulesOnFocus = null;
        roleChooserOnFocus = null;
        pendingRosterScroll = 0;
        rules = null;
        if (menuTree != null && menuTree.isAlive()) {
            menuTree.removeOnWindowFocusChangeListener(refreshRows);
        }
        menuTree = null;
        refreshRows = null;
        refreshMenu = null;
        clearSettings();
        closeAppearance();
        if (child != null) child.dismiss();
        if (help != null) help.dismiss();
        if (parent != null && parent.isShowing()) parent.dismiss();
    }

    @Override public void onViewAttachedToWindow(View view) { }

    @Override public void onViewDetachedFromWindow(View view) {
        close(); // The same service page can reattach, but never reopens its old dialogs.
    }

    void setWardrobe(ClassicWardrobeEntry next) {
        if (disposed || wardrobe == next) return;
        // Close with the old owner before publishing the replacement.
        close();
        wardrobe = next;
    }

    void dispose() {
        disposed = true;
        servicePage.removeOnAttachStateChangeListener(this);
        close();
    }
}
