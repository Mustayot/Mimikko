package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.CompanionState.Bird;
import org.mimikko.launcher.companion.CompanionState.Event;
import org.mimikko.launcher.companion.CompanionState.Item;
import org.mimikko.launcher.companion.CompanionState.Progress;
import org.mimikko.launcher.companion.ReactionController.Motion;

import java.util.UUID;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.function.Supplier;

/** Assistant controls and Home consume the same snapshot. Do not apply a draft to the figure. */
final class CompanionPanel {
    // Keep accepted writes ahead of a newly bound Home's first read, even across configuration changes.
    private static final Executor WORKER = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final BirdSelection selection = new BirdSelection(WORKER, ui::post);
    private final HomeCompanion home;
    private final CompanionStore store;
    private final Context context;
    private final CheckBox owl, cape, teal, hoot, missingClip;
    private final Button edit, claim, catalog;
    private final TextView status;
    private CompanionState state;
    private BirdSelection.Look look;
    private boolean restoring, preparing, saving, disposed;
    private AlertDialog dialog;

    CompanionPanel(HomeCompanion home, View controls) {
        this.home = home;
        context = home.getContext();
        store = new CompanionStore(context);
        owl = controls.findViewById(R.id.bird_owl);
        cape = controls.findViewById(R.id.bird_cape);
        teal = controls.findViewById(R.id.bird_teal);
        hoot = controls.findViewById(R.id.bird_hoot);
        missingClip = controls.findViewById(R.id.bird_missing_clip);
        status = controls.findViewById(R.id.local_status);
        catalog = controls.findViewById(R.id.local_catalog);
        catalog.setOnClickListener(v -> browse());
        edit = controls.findViewById(R.id.local_edit);
        claim = controls.findViewById(R.id.local_claim);
        owl.setOnCheckedChangeListener((button, checked) -> {
            if (restoring) return;
            restore(checked ? state.owl : state.finch);
            prepare(true);
        });
        cape.setOnCheckedChangeListener((button, checked) -> prepare(true));
        teal.setOnCheckedChangeListener((button, checked) -> prepare(true));
        hoot.setOnCheckedChangeListener((button, checked) -> prepare(true));
        edit.setOnClickListener(v -> {
            if (look == null) submit(store::load, null);
            else editProfile(state.avatar);
        });
        claim.setOnClickListener(v -> {
            Bird bird = state.active;
            int level = bird.progress.nextReward();
            if (idle() && level > 0) record(Event.claim(bird.character, level));
        });
    }

    void start() { submit(store::load, null); }

    private void restore(Bird bird) {
        restoring = true;
        owl.setChecked(bird.character == Item.OWL);
        cape.setChecked(bird.outfit == Item.CAPE);
        teal.setChecked(bird.color == Item.TEAL);
        hoot.setChecked(bird.call == Item.HOOT);
        restoring = false;
    }

    void setTeal(boolean value) {
        if (!saving && look != null) teal.setChecked(value);
    }

    private void prepare(boolean save) {
        if (restoring || disposed || saving) return;
        preparing = true;
        enableControls();
        boolean useHoot = hoot.isChecked();
        selection.request(owl.isChecked(), cape.isChecked(), teal.isChecked(), useHoot,
                save && missingClip.isChecked() ? () -> null
                        : (useHoot ? Hoot::samples : Chirp::samples), next -> {
                    preparing = false;
                    if (next == null) {
                        restore(state.active);
                        enableControls();
                        Toast.makeText(context, R.string.bird_failed, Toast.LENGTH_SHORT).show();
                    } else if (save) {
                        submit(() -> store.select(next), next);
                    } else {
                        look = next;
                        render();
                    }
                });
    }

    boolean idle() {
        return look != null && !saving && !preparing && !disposed;
    }

    void reacted(Motion motion) {
        if (motion == Motion.WAKE) return;
        Item bird = state.active.character;
        boolean rest = motion == Motion.SLEEP;
        record(Event.touch(bird, UUID.randomUUID().toString(), rest));
    }

    private void record(Event event) {
        // The receipt of a retry can be older than the current snapshot.
        submit(() -> store.record(event).current, null);
    }

    private void submit(Supplier<CompanionState> work, BirdSelection.Look next) {
        if (disposed || saving) return;
        saving = true;
        enableControls();
        WORKER.execute(() -> {
            try {
                CompanionState committed = work.get();
                ui.post(() -> {
                    if (disposed) return;
                    saving = false;
                    state = committed;
                    if (next != null) look = next;
                    restore(state.active);
                    if (look == null) prepare(false);
                    else render();
                });
            } catch (android.database.SQLException | IllegalArgumentException
                    | IllegalStateException | ClassCastException failure) {
                ui.post(() -> {
                    if (disposed) return;
                    saving = false;
                    if (state != null) restore(state.active);
                    enableControls();
                    Toast.makeText(context, R.string.local_failure, Toast.LENGTH_LONG).show();
                });
            }
        });
    }

    private void enableControls() {
        boolean select = home.hasFigure() && look != null && !saving;
        owl.setEnabled(select);
        cape.setEnabled(select);
        teal.setEnabled(select);
        hoot.setEnabled(select);
        missingClip.setEnabled(select);
        catalog.setEnabled(idle());
        edit.setEnabled(!saving && !preparing);
        edit.setText(look == null ? R.string.local_retry : R.string.local_edit);
        claim.setEnabled(idle() && state.active.progress.nextReward() > 0);
    }

    void render() {
        if (!home.hasFigure() && preparing && look != null) {
            selection.cancel();
            preparing = false;
            restore(state.active);
        }
        enableControls();
        if (look == null) return;
        Bird bird = state.active;
        Progress p = bird.progress;
        String name = bird.nickname.isEmpty()
                ? context.getString(look.owl ? R.string.local_owl : R.string.local_finch)
                : bird.nickname;
        String detail = context.getString(R.string.local_progress, name, p.level(),
                p.affection, p.energy, Progress.CAPACITY, p.feathers);
        status.setText(context.getString(R.string.local_status,
                state.avatar == Item.MOON ? "☾" : "☀",
                state.displayName.isEmpty() ? context.getString(R.string.local_guest) : state.displayName,
                detail));
        claim.setText(p.nextReward() == 0 ? context.getString(R.string.local_no_reward)
                : context.getString(R.string.local_claim, p.nextReward()));
        home.bindState(look, p, detail);
    }

    private void browse() {
        String[] names = context.getResources().getStringArray(R.array.local_items);
        Item[] items = Item.values();
        for (int i = 0; i < items.length; i++) {
            int label;
            switch (items[i].status) {
                case USABLE: label = R.string.local_usable; break;
                case MISSING: label = R.string.local_missing; break;
                default: label = R.string.local_unavailable; break;
            }
            names[i] = context.getString(label, names[i]);
        }
        dialog = new AlertDialog.Builder(context).setTitle(R.string.local_catalog)
                .setItems(names, (d, i) -> {
                    Item item = items[i];
                    if (item.status != CompanionState.Availability.USABLE) {
                        Toast.makeText(context, names[i], Toast.LENGTH_LONG).show();
                    } else if (item == Item.MOON || item == Item.SUN) {
                        editProfile(item);
                    } else if (!home.hasFigure()) {
                        Toast.makeText(context, R.string.local_hidden, Toast.LENGTH_SHORT).show();
                    } else {
                        switch (item) {
                            case FINCH: case OWL: owl.setChecked(item == Item.OWL); break;
                            case SCARF: case CAPE: cape.setChecked(item == Item.CAPE); break;
                            case PLUM: case TEAL: teal.setChecked(item == Item.TEAL); break;
                            case CHIRP: case HOOT: hoot.setChecked(item == Item.HOOT); break;
                            default: break;
                        }
                    }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private EditText field(LinearLayout box, int hint, String value) {
        EditText field = new EditText(box.getContext());
        TextView label = new TextView(box.getContext());
        label.setText(hint);
        field.setId(View.generateViewId());
        label.setLabelFor(field.getId());
        box.addView(label);
        field.setHint(hint);
        field.setSingleLine();
        field.setFilters(new InputFilter[] {new InputFilter.LengthFilter(32)});
        field.setText(value);
        field.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        box.addView(field);
        return field;
    }

    private void editProfile(Item initialAvatar) {
        Bird bird = state.active;
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        LinearLayout box = new LinearLayout(builder.getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        int inset = Math.round(20 * context.getResources().getDisplayMetrics().density);
        box.setPadding(inset, 0, inset, 0);
        EditText name = field(box, R.string.local_name, state.displayName);
        CheckBox moon = new CheckBox(box.getContext());
        moon.setText(R.string.local_avatar);
        moon.setChecked(initialAvatar == Item.MOON);
        box.addView(moon);
        EditText nickname = field(box, R.string.local_nickname, bird.nickname);
        ScrollView scroll = new ScrollView(box.getContext());
        scroll.addView(box);
        dialog = builder.setTitle(R.string.local_edit).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> {
                    String display = name.getText().toString().trim();
                    String nick = nickname.getText().toString().trim();
                    Item avatar = moon.isChecked() ? Item.MOON : Item.SUN;
                    submit(() -> store.edit(display, avatar, bird.character, nick), null);
                }).show();
    }

    void dispose() {
        disposed = true;
        selection.cancel();
        if (dialog != null) dialog.dismiss();
        WORKER.execute(store::close);
    }
}
