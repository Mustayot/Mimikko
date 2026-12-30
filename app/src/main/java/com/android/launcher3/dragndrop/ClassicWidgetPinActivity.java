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

/** Automatic widget placement confirmation for one genuine Android pin request. */
public final class ClassicWidgetPinActivity extends BaseActivity {
    private static final String PENDING = "widgetPinConsentPending";
    private WidgetPinRequestController controller;
    private View add;
    private boolean resumed, closed, retained;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            Object previous = getLastNonConfigurationInstance();
            boolean pending = state != null && state.getBoolean(PENDING);
            if (previous instanceof WidgetPinRequestController) {
                // Retain the real request and its callback sequence, including a refused
                // consent visit waiting for an explicit retry.
                controller = (WidgetPinRequestController) previous;
                if (pending != controller.awaitingConsent()) { close(); return; }
            } else {
                // Process death cannot recover an original pending ID/request owner.
                if (pending) { close(); return; }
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
                if (consent != null && controller.consentRequestCode() > 0) {
                    startActivityForResult(consent, controller.consentRequestCode());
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
        if (!closed && !isFinishing() && !isDestroyed()
                && controller != null && controller.awaitingConsent()
                && request == controller.consentRequestCode()) {
            complete(controller.consentResult(request, result, data));
        } else {
            super.onActivityResult(request, result, data);
        }
    }

    private void complete(WidgetPinRequestController.Next next) {
        if (next == WidgetPinRequestController.Next.QUEUED) close();
        else if (next == WidgetPinRequestController.Next.RETRY && controller.valid()) {
            // A platform result may be delivered before onResume. That callback will
            // revalidate and re-enable Add; never launch another bind here.
            add.setEnabled(resumed);
        } else failed();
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
        retained = !closed && controller != null && controller.retainConsentVisit();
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
