package org.mimikko.launcher;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.os.UserManager;
import android.view.Gravity;
import android.widget.TextView;

import com.android.launcher3.R;

/** Draw a Home window during Direct Boot without opening the workspace or profile. */
public final class LockedHomeActivity extends Activity {
    private boolean listening;
    private final BroadcastReceiver unlock = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (Intent.ACTION_USER_UNLOCKED.equals(intent.getAction())) enterIfReady();
        }
    };

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        TextView message = new TextView(this);
        message.setGravity(Gravity.CENTER);
        message.setText(R.string.home_wait_for_unlock);
        message.setOnClickListener(view -> enterIfReady());
        setContentView(message);
    }

    @Override
    protected void onResume() {
        super.onResume();
        // Register before checking so an unlock during the activity handoff cannot be lost.
        registerReceiver(unlock, new IntentFilter(Intent.ACTION_USER_UNLOCKED));
        listening = true;
        enterIfReady();
    }

    private void enterIfReady() {
        if (listening && !isFinishing() && getSystemService(UserManager.class).isUserUnlocked()
                && HomeEntry.open(this)) {
            finish();
        }
    }

    @Override
    protected void onPause() {
        listening = false;
        unregisterReceiver(unlock);
        super.onPause();
    }
}
