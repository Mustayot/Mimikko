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

import org.mimikko.launcher.LauncherInfoEditor;
import org.mimikko.launcher.companion.CompanionState.Bird;
import org.mimikko.launcher.companion.CompanionState.Event;
import org.mimikko.launcher.companion.CompanionState.Item;
import org.mimikko.launcher.companion.CompanionState.Progress;
import org.mimikko.launcher.companion.ReactionController.Motion;

import java.time.LocalDate;
import java.util.UUID;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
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
    private final Button edit, claim, catalog, calendar;
    private final JournalDialogs journal;
    private OriginalCheckInBoard checkInBoard;
    private long checkInRevision;
    private boolean checkInResumed = true;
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
        journal = new JournalDialogs(context, this::stampOrClaim, this::history);
        calendar = controls.findViewById(R.id.local_calendar);
        calendar.setOnClickListener(v -> openJournal(null));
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
        run(work, committed -> {
            state = committed;
            if (next != null) look = next;
            restore(state.active);
            if (look == null) prepare(false);
            else render();
        });
    }

    void setCheckInResumed(boolean value) {
        if (checkInResumed == value) return;
        checkInResumed = value;
        ++checkInRevision;
        if (checkInBoard != null) checkInBoard.setResumed(value);
    }

    void openCheckIn() {
        if (!checkInResumed) return;
        long exact = ++checkInRevision;
        run(store::journal, state -> {
            if (!checkInResumed || checkInRevision != exact) return;
            if (checkInBoard != null) checkInBoard.close();
            checkInBoard = new OriginalCheckInBoard(context, state, new OriginalCheckInBoard.Data() {
                public LocalDate localDay() { return store.localDay(); }

                public void records(CheckInRecords.Window page, Consumer<CheckInRecords> ready,
                        Runnable failed) {
                    run(() -> store.checkIns(page), ready, failed, false);
                }

                public void stamp(Journal.Entry entry, boolean todayOnly,
                        Consumer<OriginalCheckInBoard.StampResult> ready, Runnable failed) {
                    run(() -> todayOnly ? store.submitToday(entry) : store.submit(entry),
                            receipt -> ready.accept(new OriginalCheckInBoard.StampResult(
                                    receipt == null ? null : receipt.entry, journal.describe(receipt))),
                            failed);
                }

                public void refresh(Consumer<Journal> ready, Runnable failed) {
                    run(store::journal, ready, failed);
                }
            });
            dialog = checkInBoard.show();
        });
    }

    private void openJournal(String result) {
        run(store::journal, board -> dialog = journal.board(board, result,
                () -> openMakeup(null), () -> openRecords(null),
                () -> dialog = journal.rules(() -> openJournal(null))));
    }

    private void openRecords(CheckInRecords.Window page) {
        run(() -> store.checkIns(page), records -> dialog =
                journal.records(records, this::openRecords, () -> openJournal(null)));
    }

    private void openMakeup(String result) {
        run(store::journal, board -> dialog = new MakeupDialog(context, board, result,
                () -> openJournal(null), entry -> run(() -> store.submit(entry),
                        receipt -> openMakeup(journal.describe(receipt)))).show());
    }

    private void stampOrClaim(Journal.Entry entry) {
        run(() -> store.submit(entry), receipt -> openJournal(journal.describe(receipt)));
    }

    private void history(long before) {
        run(() -> store.history(before), page ->
                dialog = journal.history(page, () -> openJournal(null)));
    }

    private <T> void run(Supplier<T> work, Consumer<T> ready) {
        run(work, ready, () -> {});
    }

    private <T> void run(Supplier<T> work, Consumer<T> ready, Runnable failed) {
        run(work, ready, failed, true);
    }

    private <T> void run(Supplier<T> work, Consumer<T> ready, Runnable failed, boolean showFailure) {
        if (disposed || saving) {
            failed.run();
            return;
        }
        saving = true;
        enableControls();
        WORKER.execute(() -> {
            try {
                T committed = work.get();
                ui.post(() -> {
                    if (disposed) return;
                    saving = false;
                    enableControls();
                    ready.accept(committed);
                });
            } catch (android.database.SQLException | IllegalArgumentException
                    | IllegalStateException | ClassCastException failure) {
                ui.post(() -> {
                    if (disposed) return;
                    saving = false;
                    if (state != null) restore(state.active);
                    enableControls();
                    failed.run();
                    if (showFailure) Toast.makeText(context, R.string.local_failure, Toast.LENGTH_LONG).show();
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
        calendar.setEnabled(idle());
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
                .setItems(names, (d, i) -> inspect(items[i], names[i]))
                .setNeutralButton(R.string.local_benefits, (d, i) -> {
                    dialog = new AlertDialog.Builder(context).setTitle(R.string.local_benefits)
                            .setMessage(R.string.local_included)
                            .setPositiveButton(android.R.string.ok, null).show();
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void inspect(Item item, String title) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context).setTitle(title)
                .setNegativeButton(android.R.string.cancel, null);
        if (item.status != CompanionState.Availability.USABLE) {
            dialog = builder.setMessage(R.string.local_gap).show();
        } else if (item == Item.MOON || item == Item.SUN) {
            dialog = builder.setMessage(context.getString(R.string.local_avatar_preview,
                    item == Item.MOON ? "☾" : "☀"))
                    .setPositiveButton(R.string.local_apply, (d, i) -> {
                        CompanionState saved = state;
                        submit(() -> store.edit(saved.displayName, item, saved.active.character,
                                saved.active.nickname), null);
                    }).show();
        } else if (!home.hasFigure()) {
            dialog = builder.setMessage(R.string.local_hidden).show();
        } else {
            Bird draft = state.preview(item);
            boolean useHoot = draft.call == Item.HOOT;
            preparing = true;
            enableControls();
            selection.request(draft.character == Item.OWL, draft.outfit == Item.CAPE,
                    draft.color == Item.TEAL, useHoot, missingClip.isChecked() ? () -> null
                            : (useHoot ? Hoot::samples : Chirp::samples), next -> {
                        preparing = false;
                        enableControls();
                        if (next == null) {
                            dialog = builder.setMessage(R.string.bird_failed).show();
                        } else {
                            preview(builder, draft, next);
                        }
                    });
        }
    }

    private void preview(AlertDialog.Builder builder, Bird draft, BirdSelection.Look next) {
        FigureView figure = new FigureView(builder.getContext(), null);
        figure.applyLook(next);
        figure.setMuted(home.isMuted());
        // Audition even at zero energy; the preview has no event sink.
        figure.setProgress(new Progress(draft.progress.affection, Progress.CAPACITY,
                draft.progress.feathers));
        figure.setContentDescription(context.getString(R.string.local_preview));
        figure.setActive(true);
        LinearLayout box = new LinearLayout(builder.getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        int height = Math.round(180 * context.getResources().getDisplayMetrics().density);
        box.addView(figure, LinearLayout.LayoutParams.MATCH_PARENT, height);
        TextView hint = new TextView(box.getContext());
        hint.setText(R.string.local_preview);
        box.addView(hint);
        ScrollView scroll = new ScrollView(box.getContext());
        scroll.addView(box);
        dialog = builder.setView(scroll)
                .setOnDismissListener(d -> figure.dispose())
                .setPositiveButton(R.string.local_apply, (d, i) ->
                        submit(() -> store.select(next), next)).show();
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
                }).create();
        LauncherInfoEditor.attach(box, dialog, WORKER);
        dialog.show();
    }

    void dispose() {
        disposed = true;
        selection.cancel();
        journal.close();
        if (checkInBoard != null) checkInBoard.close();
        if (dialog != null) dialog.dismiss();
        WORKER.execute(store::close);
    }
}
