package com.android.launcher3.dragndrop;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.view.MotionEvent;
import android.widget.Toast;

import com.android.launcher3.BaseActivity;
import com.android.launcher3.LauncherAppState;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.R;
import com.android.launcher3.WidgetPinRequestController;
import com.android.launcher3.model.WidgetItem;

/** Automatic or exact desktop drag confirmation for one genuine Android widget pin request. */
public final class ClassicWidgetPinActivity extends BaseActivity {
    private static final String PENDING = "widgetPinConsentPending";
    private static final String TRANSFERRED = "widgetPinPreviewTransferred";
    private WidgetPinRequestController controller;
    private View add;
    private LivePreviewWidgetCell preview;
    private ClassicWidgetPinDrag transfer;
    private boolean resumed, closed, retained;
    private int previewPointer = -1;
    private float previewX, previewY;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            if (state != null && state.getBoolean(TRANSFERRED)) { close(); return; }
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
            cancel.setOnClickListener(v -> onBackPressed());
            preview = findViewById(R.id.widget_cell);
            preview.applyFromCellItem(new WidgetItem(info, getPackageManager(),
                    app.getInvariantDeviceProfile()), app.getWidgetCache());
            preview.ensurePreview();
            preview.setFilterTouchesWhenObscured(true);
            preview.setOnTouchListener(this::trackPreview);
            preview.setOnLongClickListener(this::startManualPlacement);
            enableActions(false);
        } catch (RuntimeException unavailable) {
            close();
        }
    }

    @Override protected void onResume() {
        super.onResume();
        if (closed) return;
        if (controller == null || add == null || !controller.valid()) { close(); return; }
        resumed = true;
        enableActions(!controller.awaitingConsent());
    }

    @Override protected void onPause() {
        resumed = false;
        enableActions(false);
        super.onPause();
        if (transfer != null) finish();
    }

    @Override protected void onNewIntent(Intent incoming) {
        super.onNewIntent(incoming);
        if (transfer != null) transfer.removeListener();
        close();
    }

    private boolean ownsView(View view, View control) {
        return !closed && resumed && !isFinishing() && !isDestroyed()
                && controller != null && view != null && view == control && view.isAttachedToWindow()
                && view.isShown() && view.isEnabled() && view.hasWindowFocus()
                && view.getRootView() == getWindow().getDecorView();
    }

    private boolean ownsControl(View view, View control) {
        return ownsView(view, control) && controller.valid() && !controller.awaitingConsent();
    }

    private void enableActions(boolean enabled) {
        if (!enabled) previewPointer = -1;
        if (add != null) add.setEnabled(enabled);
        if (preview != null) preview.setEnabled(enabled);
    }

    private boolean trackPreview(View view, MotionEvent event) {
        boolean clear = !ownsControl(view, preview) || event.getPointerCount() != 1
                || (event.getFlags() & (MotionEvent.FLAG_WINDOW_IS_OBSCURED
                        | MotionEvent.FLAG_WINDOW_IS_PARTIALLY_OBSCURED)) != 0;
        int action = event.getActionMasked();
        if (clear) previewPointer = -1;
        else if (action == MotionEvent.ACTION_DOWN) previewPointer = event.getPointerId(0);
        else if (action != MotionEvent.ACTION_MOVE || event.getPointerId(0) != previewPointer) {
            previewPointer = -1;
        }
        if (previewPointer != -1) {
            previewX = event.getX();
            previewY = event.getY();
            if (!(previewX >= 0 && previewY >= 0 && previewX < view.getWidth()
                    && previewY < view.getHeight())) previewPointer = -1;
        }
        return false;
    }

    private boolean startManualPlacement(View view) {
        if (previewPointer == -1 || !ownsControl(view, preview)) return false;
        previewPointer = -1;
        ClassicWidgetPinDrag started = ClassicWidgetPinDrag.begin(this, preview, controller,
                previewX, previewY);
        if (started == null) return false;
        // Only a started global drag, not the hold itself, transfers the real
        // controller. Destroying the confirmation must not cancel that new owner.
        transfer = started;
        controller = null;
        closed = true;
        enableActions(false);
        if (!resumed) finish();
        return true;
    }

    private void place(View view) {
        if (!ownsView(view, add)) return;
        enableActions(false);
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

    @Override public void onActivityResult(int request, int result, Intent data) {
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
            enableActions(resumed);
        } else failed();
    }

    private void failed() {
        Toast.makeText(this, R.string.widget_not_added, Toast.LENGTH_SHORT).show();
        close();
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putBoolean(PENDING, !closed && controller != null && controller.awaitingConsent());
        state.putBoolean(TRANSFERRED, transfer != null);
    }

    @Override public Object onRetainNonConfigurationInstance() {
        retained = !closed && controller != null && controller.retainConsentVisit();
        return retained ? controller : null;
    }

    @Override public void onBackPressed() {
        if (transfer != null) transfer.removeListener();
        close();
    }

    @Override protected void onDestroy() {
        if (controller != null && (!isChangingConfigurations() || !retained)) controller.cancel();
        super.onDestroy();
    }

    private void close() {
        closed = true;
        resumed = false;
        enableActions(false);
        if (controller != null) controller.cancel();
        finish();
    }
}
