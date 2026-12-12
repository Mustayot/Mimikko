package org.mimikko.launcher.discover;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.DesktopTools;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;
import com.android.launcher3.Workspace;

import org.mimikko.launcher.companion.HomePages;
import org.mimikko.launcher.discover.Catalog.History;
import org.mimikko.launcher.discover.Catalog.Item;
import org.mimikko.launcher.discover.Catalog.Kind;
import org.mimikko.launcher.discover.Catalog.Page;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

/** One dialog at a time, owned and dismissed with the workspace menu. */
public final class Discovery {
    private final Launcher home;
    private final WallpaperFile file;
    private final Edition edition;
    private Catalog catalog;
    private AlertDialog dialog;
    private String query = "";

    public Discovery(Launcher home) {
        this.home = home;
        file = new WallpaperFile(home.getFilesDir().toPath());
        edition = new Edition(home);
    }

    public void restore(FrameLayout frame) {
        try {
            History history = file.read();
            Drawable picture = edition.picture(history.active);
            frame.setBackground(picture);
            if (history.active != null && picture == null) tell(R.string.discover_missing);
        } catch (IOException | IllegalArgumentException | SecurityException failure) {
            tell(R.string.discover_bad_history);
        }
    }

    public void dismiss() {
        if (dialog != null) dialog.dismiss();
        dialog = null;
    }

    public void open(boolean wallpapers) {
        query = "";
        try {
            catalog = edition.load();
        } catch (Resources.NotFoundException | IllegalArgumentException failure) {
            tell(R.string.discover_bad);
            return;
        }
        if (wallpapers) gallery();
        else index();
    }

    private void index() {
        LinearLayout box = screen(home.getString(R.string.discover_title), null);
        note(box, home.getString(R.string.discover_source));
        button(box, home.getString(R.string.discover_gallery), this::gallery);
        for (Item item : new Item[] {Item.NOTICE, Item.NEWS, Item.PICK, Item.TIDE,
                Item.ARCADE, Item.STARS, Item.GUIDE, Item.DEFAULT_HOME, Item.ABOUT}) {
            Page page = item == Item.TIDE ? catalog.daily(LocalDate.now()) : catalog.get(item);
            button(box, page.title, () -> detail(page));
        }
        button(box, home.getString(R.string.bird_return), this::returnHome);
        dialog.show();
    }

    private void detail(Page page) {
        LinearLayout box = screen(page.title, this::index);
        note(box, page.text);
        switch (page.item.kind) {
            case NOTICE:
                button(box, home.getString(R.string.discover_gallery), this::gallery);
                break;
            case PICK:
                Page choice = catalog.get(Item.HARBOR);
                button(box, choice.title, () -> preview(choice));
                break;
            case DAILY:
                note(box, home.getString(R.string.discover_post_hint));
                button(box, home.getString(R.string.discover_post),
                        () -> launch(Postcard.chooser(page), R.string.discover_no_target));
                break;
            case ENTERTAINMENT:
                Page game = catalog.get(Item.STARS);
                button(box, game.title, () -> detail(game));
                break;
            case GAME:
                play(box, 7, 0);
                break;
            case HELP:
                button(box, home.getString(R.string.desktop_tools), () -> DesktopTools.open(home));
                button(box, home.getString(R.string.discover_default_home),
                        () -> detail(catalog.get(Item.DEFAULT_HOME)));
                button(box, home.getString(R.string.bird_return), this::returnHome);
                break;
            case DEFAULT_HOME:
                button(box, home.getString(R.string.home_settings),
                        () -> launch(new Intent(Settings.ACTION_HOME_SETTINGS), R.string.home_unavailable));
                button(box, home.getString(R.string.bird_return), this::returnHome);
                break;
            default: break;
        }
        dialog.show();
    }

    private void launch(Intent intent, int failure) {
        try {
            home.startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            tell(failure);
        }
    }

    private void play(LinearLayout box, int left, int move) {
        if (move > 0) note(box, home.getString(R.string.discover_game_move, move));
        if (left == 0) {
            note(box, home.getString(move == 0 ? R.string.discover_game_won
                    : R.string.discover_game_lost));
            button(box, home.getString(R.string.discover_game_retry), () -> detail(catalog.get(Item.STARS)));
        } else {
            note(box, home.getString(R.string.discover_game_left, left));
            button(box, home.getString(R.string.discover_game_one), () -> turn(box, left - 1));
            if (left > 1) {
                button(box, home.getString(R.string.discover_game_two), () -> turn(box, left - 2));
            }
        }
    }

    private void turn(LinearLayout box, int remaining) {
        int move = remaining == 0 ? 0 : Math.max(1, remaining % 3);
        box.removeAllViews();
        note(box, catalog.get(Item.STARS).text);
        play(box, remaining - move, move);
    }

    private History readOrRecover() {
        try {
            return file.read();
        } catch (IOException | IllegalArgumentException | SecurityException failure) {
            LinearLayout box = screen(home.getString(R.string.discover_gallery), this::index);
            note(box, home.getString(R.string.discover_bad_history));
            button(box, home.getString(R.string.discover_clear), this::clearHistory);
            dialog.show();
            return null;
        }
    }

    private void gallery() {
        History history = readOrRecover();
        if (history == null) return;
        LinearLayout box = screen(home.getString(R.string.discover_gallery), this::index);
        note(box, home.getString(R.string.discover_scope));
        Page active = history.active == null ? null : catalog.get(history.active);
        if (active != null && !active.available) note(box, home.getString(R.string.discover_missing));
        note(box, home.getString(R.string.discover_current, active != null && active.available
                ? active.title : home.getString(R.string.discover_system)));
        if (active != null) {
            button(box, home.getString(R.string.discover_reset), () -> commit(null, null));
        }
        EditText search = new EditText(box.getContext());
        search.setSingleLine();
        search.setHint(R.string.discover_search);
        search.setText(query);
        box.addView(search);
        LinearLayout matches = new LinearLayout(box.getContext());
        matches.setOrientation(LinearLayout.VERTICAL);
        box.addView(matches);
        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable text) {
                query = text.toString();
                results(matches);
            }
        });
        results(matches);
        if (!history.recent.isEmpty()) {
            note(box, home.getString(R.string.discover_recent));
            for (Item item : history.recent) {
                Page page = catalog.get(item);
                button(box, page.title, () -> preview(page));
            }
        }
        // The dialog checks for text editors when shown. Attach search before that check.
        dialog.show();
    }

    private void results(LinearLayout box) {
        box.removeAllViews();
        List<Page> pages = catalog.find(Kind.WALLPAPER, query);
        if (pages.isEmpty()) note(box, home.getString(R.string.discover_none));
        for (Page page : pages) {
            Button choice = button(box, page.title, () -> preview(page));
            Drawable art = edition.picture(page.item);
            if (art != null) {
                art.setBounds(0, 0, dp(45), dp(80));
                choice.setCompoundDrawablesRelative(art, null, null, null);
            }
        }
    }

    private void preview(Page page) {
        if (readOrRecover() == null) return;
        LinearLayout box = screen(page.title, this::gallery);
        Drawable picture = edition.picture(page.item);
        if (!page.available || picture == null) {
            note(box, home.getString(R.string.discover_missing));
            dialog.show();
            return;
        }
        View preview = new View(box.getContext());
        preview.setBackground(picture);
        box.addView(preview, LinearLayout.LayoutParams.MATCH_PARENT, dp(320));
        note(box, page.text);
        note(box, home.getString(R.string.discover_scope));
        button(box, home.getString(R.string.local_apply), () -> commit(page, picture));
        dialog.show();
    }

    private void clearHistory() {
        try {
            file.clearHistory();
        } catch (IOException | SecurityException failure) {
            tell(R.string.tool_failed);
            return;
        }
        FrameLayout frame = home.getWindow().findViewById(android.R.id.content);
        if (frame != null) frame.setBackground(null);
        returnHome();
    }

    private void commit(Page page, Drawable picture) {
        FrameLayout frame = home.getWindow().findViewById(android.R.id.content);
        if (frame == null) {
            tell(R.string.discover_bad);
            return;
        }
        try {
            file.choose(page);
        } catch (IOException | IllegalArgumentException | SecurityException failure) {
            if (readOrRecover() != null) tell(R.string.tool_failed);
            return;
        }
        frame.setBackground(picture);
        returnHome();
    }

    private void returnHome() {
        dismiss();
        Workspace workspace = home.getWorkspace();
        int index = workspace.getPageIndexForScreenId(HomePages.COMPANION);
        if (index >= 0) workspace.snapToPage(index);
    }

    private LinearLayout screen(String title, Runnable back) {
        dismiss();
        AlertDialog.Builder builder = new AlertDialog.Builder(home);
        ScrollView scroll = new ScrollView(builder.getContext());
        LinearLayout box = new LinearLayout(builder.getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(18), dp(8), dp(18), dp(8));
        scroll.addView(box);
        builder.setTitle(title).setView(scroll).setNegativeButton(android.R.string.cancel,
                (d, which) -> {
                    if (back != null && dialog == d && !home.isFinishing() && !home.isDestroyed()) {
                        back.run();
                    }
                });
        if (back != null) builder.setOnCancelListener(d -> {
            if (dialog == d && !home.isFinishing() && !home.isDestroyed()) back.run();
        });
        dialog = builder.create();
        return box;
    }

    private void note(LinearLayout box, String text) {
        TextView label = new TextView(box.getContext());
        label.setText(text);
        label.setTextSize(16);
        label.setPadding(0, dp(8), 0, dp(12));
        box.addView(label);
    }

    private Button button(LinearLayout box, String label, Runnable action) {
        Button button = new Button(box.getContext());
        button.setText(label);
        button.setAllCaps(false);
        button.setMinHeight(dp(48));
        button.setOnClickListener(v -> action.run());
        box.addView(button, LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        return button;
    }

    private int dp(int value) {
        return Math.round(value * home.getResources().getDisplayMetrics().density);
    }

    private void tell(int error) {
        Toast.makeText(home, error, Toast.LENGTH_LONG).show();
    }
}
