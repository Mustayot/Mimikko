package org.mimikko.launcher;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.DesktopTools;
import com.android.launcher3.FeedbackDraftActivity;
import com.android.launcher3.GuestAvatarActivity;
import com.android.launcher3.R;
import com.android.launcher3.PrivatePageSkin;

import java.time.Year;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** The local/guest subset of M213. Nothing on this page can establish an account session. */
public final class LocalMineActivity extends Activity {
    private static final String DRAFT = "profile_draft";
    private static final Executor PROFILE_WRITES = Executors.newSingleThreadExecutor();

    private SharedPreferences fields;
    private LauncherInfoEditor editor;
    private TextView name;
    private View profile, unavailable, skin;
    private boolean resumed, openingTheme;
    private PrivatePageSkin pageSkin;
    private final SharedPreferences.OnSharedPreferenceChangeListener changes = (prefs, key) -> refresh();

    public static void open(Activity source) {
        source.startActivity(new Intent(source, LocalMineActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
    }

    static CharSequence serviceLabel(Context context) {
        LauncherInfo local = LauncherInfo.read(preferences(context), Year.now().getValue());
        return local == null ? context.getText(R.string.local_mine_guest)
                : context.getString(R.string.local_mine_guest_named, local.name);
    }

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences(GuideProfile.FILE, MODE_PRIVATE);
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        setContentView(R.layout.local_mine);
        pageSkin = PrivatePageSkin.mine(this);
        fields = preferences(this);
        name = findViewById(R.id.local_mine_name);
        profile = findViewById(R.id.local_mine_edit);
        unavailable = findViewById(R.id.local_mine_missing);
        findViewById(R.id.local_mine_back).setOnClickListener(v -> finish());
        profile.setOnClickListener(v -> edit(null));
        skin = findViewById(R.id.local_mine_theme);
        skin.setOnClickListener(this::openTheme);
        ImageView avatar = findViewById(R.id.local_mine_avatar);
        GuestAvatarDisplay.observe(avatar, R.drawable.mine_default_avatar);
        avatar.setOnClickListener(v -> {
            if (alive() && !openingTheme && editor == null && v.hasWindowFocus()) GuestAvatarActivity.open(this);
        });
        findViewById(R.id.local_mine_feedback).setOnClickListener(v -> {
            if (alive() && !openingTheme) FeedbackDraftActivity.open(this);
        });
        refresh();
        Bundle draft = saved == null ? null : saved.getBundle(DRAFT);
        if (draft != null) edit(draft);
    }

    @Override protected void onStart() {
        super.onStart();
        fields.registerOnSharedPreferenceChangeListener(changes);
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        pageSkin.resume();
        openingTheme = false;
        refresh();
    }

    @Override protected void onPause() {
        resumed = false;
        pageSkin.pause();
        super.onPause();
    }

    @Override protected void onStop() {
        fields.unregisterOnSharedPreferenceChangeListener(changes);
        super.onStop();
    }

    @Override protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        Bundle draft = editor == null ? null : editor.saveDraft();
        if (draft != null) out.putBundle(DRAFT, draft);
    }

    @Override protected void onDestroy() {
        if (pageSkin != null) pageSkin.close();
        LauncherInfoEditor previous = editor;
        editor = null;
        if (previous != null) previous.dismiss();
        super.onDestroy();
    }

    private void refresh() {
        if (!alive()) return;
        LauncherInfo local = LauncherInfo.read(fields, Year.now().getValue());
        name.setText(local == null ? getText(R.string.local_mine_no_name) : local.name);
        profile.setEnabled(local != null);
        unavailable.setVisibility(local == null ? View.VISIBLE : View.GONE);
    }

    private void edit(Bundle draft) {
        if (!alive() || openingTheme || editor != null) return;
        LauncherInfoEditor current = LauncherInfoEditor.open(this, PROFILE_WRITES, draft);
        if (current == null) {
            refresh();
            Toast.makeText(this, draft == null ? R.string.local_mine_missing
                    : R.string.launcher_info_stale, Toast.LENGTH_LONG).show();
            return;
        }
        editor = current;
        current.setOnDismissListener(ignored -> {
            if (editor != current) return;
            editor = null;
            refresh();
        });
    }

    private void openTheme(View action) {
        if (!resumed || !alive() || openingTheme || editor != null || action != skin
                || !action.isEnabled() || !action.isAttachedToWindow()
                || !action.isShown() || !action.hasWindowFocus()) return;
        // MinePageFragment routes Custom skin before Feedback. Keep the same private selector.
        openingTheme = true;
        if (!DesktopTools.openSettingsTheme(this)) {
            openingTheme = false;
            Toast.makeText(this, R.string.tool_unavailable, Toast.LENGTH_LONG).show();
        }
    }

    private boolean alive() {
        return !isDestroyed() && !isFinishing();
    }
}
