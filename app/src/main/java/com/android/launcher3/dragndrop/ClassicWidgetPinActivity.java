package com.android.launcher3.dragndrop;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Toast;

import com.android.launcher3.BaseActivity;
import com.android.launcher3.LauncherAppState;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.R;
import com.android.launcher3.WidgetPinRequestController;
import com.android.launcher3.model.WidgetItem;

/** Automatic widget placement confirmation; kept unregistered until the model handoff is wired. */
public final class ClassicWidgetPinActivity extends BaseActivity {
    private static final int BIND = 1;
    private static final String PENDING = "widgetPinConsentPending";
    private WidgetPinRequestController controller;
    private View add;
    private boolean resumed, closed, retained;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            Object previous = getLastNonConfigurationInstance();
            if (state != null && state.getBoolean(PENDING)) {
                // After process death the UI does not have its original request/allocated
                // ID owner. Never resume by trusting a saved numeric ID.
                if (!(previous instanceof WidgetPinRequestController)) { close(); return; }
                controller = (WidgetPinRequestController) previous;
                if (!controller.awaitingConsent()) { close(); return; }
            } else {
                controller = new WidgetPinRequestController(this, getIntent());
            }
            LauncherAppWidgetProviderInfo info = controller.preview();
            if (info == null || !controller.valid()) { close(); return; }
            LauncherAppState app = LauncherAppState.getInstance(this);
            mDeviceProfile = app.getInvariantDeviceProfile().getDeviceProfile(getApplicationContext());
            setContentView(R.layout.add_item_confirmation_activity);
            add = findViewById(R.id.shortcut_pin_add);
            add.setFilterTouchesWhenObscured(true);
            add.setOnClickListener(this::place);
            View cancel = findViewById(R.id.shortcut_pin_cancel);
            cancel.setFilterTouchesWhenObscured(true);
            cancel.setOnClickListener(v -> close());
            // This checkpoint restores automatic placement only; do not advertise a
            // long-press target before the separate native widget drag is recovered.
            findViewById(R.id.shortcut_pin_drag_hint).setVisibility(View.GONE);
            LivePreviewWidgetCell preview = findViewById(R.id.widget_cell);
            preview.applyFromCellItem(new WidgetItem(info, getPackageManager(),
                    app.getInvariantDeviceProfile()), app.getWidgetCache());
            preview.ensurePreview();
            add.setEnabled(false);
        } catch (RuntimeException unavailable) {
            close();
        }
    }

    @Override protected void onResume() {
        super.onResume();
        if (closed) return;
        if (controller == null || add == null || !controller.valid()) { close(); return; }
        resumed = true;
        add.setEnabled(!controller.awaitingConsent());
    }

    @Override protected void onPause() {
        resumed = false;
        if (add != null) add.setEnabled(false);
        super.onPause();
    }

    @Override protected void onNewIntent(Intent incoming) {
        super.onNewIntent(incoming);
        close();
    }

    private void place(View view) {
        if (closed || !resumed || isFinishing() || isDestroyed() || view != add
                || !view.isAttachedToWindow() || !view.isShown() || !view.isEnabled()
                || !view.hasWindowFocus() || view.getRootView() != getWindow().getDecorView()) return;
        add.setEnabled(false);
        WidgetPinRequestController.Next next = controller.begin();
        if (next == WidgetPinRequestController.Next.CONSENT) {
            try {
                Intent consent = controller.consentIntent();
                if (consent != null) {
                    startActivityForResult(consent, BIND);
                    return;
                }
            } catch (RuntimeException unavailable) {
                // The unsupported system flow cannot be replaced by acceptance.
            }
            failed();
        } else {
            complete(next);
        }
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        if (request != BIND) {
            super.onActivityResult(request, result, data);
            return;
        }
        if (!closed && !isFinishing() && !isDestroyed()
                && controller != null && controller.awaitingConsent()) {
            complete(controller.consentResult(result, data));
        }
    }

    private void complete(WidgetPinRequestController.Next next) {
        if (next == WidgetPinRequestController.Next.QUEUED) close();
        else failed();
    }

    private void failed() {
        Toast.makeText(this, R.string.widget_not_added, Toast.LENGTH_SHORT).show();
        close();
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putBoolean(PENDING, !closed && controller != null && controller.awaitingConsent());
    }

    @Override public Object onRetainNonConfigurationInstance() {
        retained = !closed && controller != null && controller.awaitingConsent();
        return retained ? controller : null;
    }

    @Override public void onBackPressed() { close(); }

    @Override protected void onDestroy() {
        if (controller != null && (!isChangingConfigurations() || !retained)) controller.cancel();
        super.onDestroy();
    }

    private void close() {
        closed = true;
        resumed = false;
        if (add != null) add.setEnabled(false);
        if (controller != null) controller.cancel();
        finish();
    }
}
