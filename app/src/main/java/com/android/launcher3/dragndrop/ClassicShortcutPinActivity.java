package com.android.launcher3.dragndrop;

import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.LauncherApps.PinItemRequest;
import android.content.pm.LauncherApps.ShortcutQuery;
import android.content.pm.ShortcutInfo;
import android.os.Bundle;
import android.os.Process;
import android.os.UserManager;
import android.text.TextUtils;
import android.view.View;
import android.widget.Toast;

import com.android.launcher3.BaseActivity;
import com.android.launcher3.InstallShortcutReceiver;
import com.android.launcher3.LauncherAppState;
import com.android.launcher3.R;
import com.android.launcher3.model.WidgetItem;
import com.android.launcher3.shortcuts.ShortcutInfoCompat;

import org.mimikko.launcher.HomeChoice;

import java.util.Collections;
import java.util.List;

/** M115 automatic placement for a current-profile shortcut accepted by Android. */
public final class ClassicShortcutPinActivity extends BaseActivity {
    private LauncherApps platform;
    private PinItemRequest request;
    private ShortcutInfo shown;
    private View add;
    private boolean resumed;
    private boolean finished;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            Intent incoming = getIntent();
            if (incoming == null || !LauncherApps.ACTION_CONFIRM_PIN_SHORTCUT.equals(incoming.getAction())
                    || !ownsHome()) {
                close();
                return;
            }
            platform = getSystemService(LauncherApps.class);
            request = platform == null ? null : platform.getPinItemRequest(incoming);
            shown = currentShortcut();
            if (shown == null) {
                close();
                return;
            }

            LauncherAppState app = LauncherAppState.getInstance(this);
            mDeviceProfile = app.getInvariantDeviceProfile().getDeviceProfile(getApplicationContext());
            setContentView(R.layout.add_item_confirmation_activity);
            findViewById(R.id.shortcut_pin_drag_hint).setVisibility(View.GONE);
            add = findViewById(R.id.shortcut_pin_add);
            add.setFilterTouchesWhenObscured(true);
            add.setOnClickListener(this::onPlaceAutomaticallyClick);
            findViewById(R.id.shortcut_pin_cancel).setOnClickListener(this::onCancelClick);
            LivePreviewWidgetCell cell = findViewById(R.id.widget_cell);
            cell.applyFromCellItem(new WidgetItem(new PinShortcutRequestActivityInfo(request, this)),
                    app.getWidgetCache());
            cell.ensurePreview();
            add.setEnabled(false);
        } catch (RuntimeException unavailable) {
            // Invalid/unavailable platform data cannot display a confirmation.
            close();
        }
    }

    private boolean ownsHome() {
        UserManager users = getSystemService(UserManager.class);
        return users != null && users.isUserUnlocked() && HomeChoice.held(this);
    }

    private ShortcutInfo currentShortcut() {
        if (request == null || request.getRequestType() != PinItemRequest.REQUEST_TYPE_SHORTCUT
                || !ownsHome() || !request.isValid()) return null;
        ShortcutInfo info = request.getShortcutInfo();
        if (info == null || !info.isEnabled() || !Process.myUserHandle().equals(info.getUserHandle())
                || TextUtils.isEmpty(info.getPackage()) || TextUtils.isEmpty(info.getId())
                || TextUtils.isEmpty(info.getShortLabel())
                || !platform.isPackageEnabled(info.getPackage(), info.getUserHandle())) return null;
        return info;
    }

    private boolean sameShortcut(ShortcutInfo current) {
        return shown != null && current != null && shown.getPackage().equals(current.getPackage())
                && shown.getId().equals(current.getId())
                && shown.getUserHandle().equals(current.getUserHandle())
                && TextUtils.equals(shown.getShortLabel(), current.getShortLabel());
    }

    @Override protected void onResume() {
        super.onResume();
        if (finished) return;
        try {
            if (add == null || !sameShortcut(currentShortcut())) {
                close();
                return;
            }
        } catch (RuntimeException unavailable) {
            close();
            return;
        }
        resumed = true;
        add.setEnabled(true);
    }

    @Override protected void onPause() {
        resumed = false;
        if (add != null) add.setEnabled(false);
        super.onPause();
    }

    @Override protected void onNewIntent(Intent incoming) {
        // Never transplant a different platform request under an already visible confirmation.
        super.onNewIntent(incoming);
        close();
    }

    public void onCancelClick(View view) {
        close();
    }

    public void onPlaceAutomaticallyClick(View view) {
        if (finished || !resumed || isFinishing() || isDestroyed() || view == null || view != add
                || !view.isAttachedToWindow() || !view.isShown() || !view.isEnabled()
                || !view.hasWindowFocus() || view.getRootView() != getWindow().getDecorView()) return;

        finished = true; // Consume this presentation before the first platform side effect.
        add.setEnabled(false);
        try {
            ShortcutInfo current = currentShortcut();
            if (sameShortcut(current) && request.accept()) {
                ShortcutInfo pinned = confirmedPin(current);
                if (pinned != null) {
                    InstallShortcutReceiver.queueConfirmedShortcut(new ShortcutInfoCompat(pinned), this);
                    return;
                }
            }
            failed();
        } catch (RuntimeException unavailable) {
            failed();
        } finally {
            close();
        }
    }

    private ShortcutInfo confirmedPin(ShortcutInfo expected) {
        // Queue only Android's own current pinned record, not parcel data from the request.
        ShortcutQuery query = new ShortcutQuery().setPackage(expected.getPackage())
                .setShortcutIds(Collections.singletonList(expected.getId()))
                .setQueryFlags(ShortcutQuery.FLAG_MATCH_PINNED);
        List<ShortcutInfo> result = platform.getShortcuts(query, expected.getUserHandle());
        if (result == null || result.size() != 1) return null;
        ShortcutInfo pinned = result.get(0);
        return sameShortcut(pinned) && pinned.isEnabled() && pinned.isPinned() ? pinned : null;
    }

    private void failed() {
        Toast.makeText(this, R.string.shortcut_pin_failed, Toast.LENGTH_SHORT).show();
    }

    private void close() {
        finished = true;
        resumed = false;
        request = null;
        shown = null;
        if (add != null) add.setEnabled(false);
        finish();
    }
}
