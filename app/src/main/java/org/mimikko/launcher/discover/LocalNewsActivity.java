package org.mimikko.launcher.discover;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RadioGroup;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Local M245/M247/M246. An explicit News task owns its child pages and offline text only. */
public final class LocalNewsActivity extends Activity {
    private static final String SEARCH = "local_news_search";
    private static final String DETAIL = "local_news_detail";
    private static final String PICKS = "local_news_picks";
    private static final String SUBMITTED = "local_news_submitted";
    private static final Catalog.Item[] ARTICLES = {Catalog.Item.PICK, Catalog.Item.NEWS};

    private Catalog catalog;
    private LinearLayout rows;
    private EditText query;
    private View root;
    private boolean picks = true;
    private boolean opening;
    private String submitted = "";
    private int rowGeneration;

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        try {
            catalog = new Edition(this).load();
        } catch (Resources.NotFoundException | IllegalArgumentException unreadable) {
            Toast.makeText(this, R.string.news_local_unavailable, Toast.LENGTH_SHORT).show();
            finish();
            return;
        }
        setContentView(R.layout.local_news);
        root = findViewById(R.id.news_local_root);
        rows = findViewById(R.id.news_local_rows);
        query = findViewById(R.id.news_local_query);
        TextView heading = findViewById(R.id.news_local_heading);
        heading.setText(R.string.service_grid_news);
        findViewById(R.id.news_local_back).setOnClickListener(v -> {
            if (!owns(v)) return;
            if (query.getVisibility() == View.VISIBLE) hideKeyboard();
            finish();
        });

        String detail = getIntent().getStringExtra(DETAIL);
        if (detail != null) {
            Catalog.Page page = detailPage(catalog, detail);
            if (page == null) {
                finish();
                return;
            }
            heading.setText(page.title);
            note(page.text);
            View share = findViewById(R.id.news_local_share);
            share.setOnClickListener(v -> {
                if (owns(v)) offerDetailText(page);
            });
            share.setVisibility(View.VISIBLE);
        } else if (getIntent().getBooleanExtra(SEARCH, false)) {
            mountSearch(saved);
        } else {
            mountCenter(saved);
        }
    }

    private void mountCenter(Bundle saved) {
        RadioGroup tabs = findViewById(R.id.news_local_tabs);
        View search = findViewById(R.id.news_local_search);
        tabs.setVisibility(View.VISIBLE);
        search.setVisibility(View.VISIBLE);
        picks = saved == null || saved.getBoolean(PICKS, true);
        tabs.check(picks ? R.id.news_local_picks : R.id.news_local_discover);
        renderPages(Collections.singletonList(catalog.get(picks ? Catalog.Item.PICK : Catalog.Item.NEWS)));
        tabs.setOnCheckedChangeListener((group, checked) -> {
            if (!owns(group) || (checked != R.id.news_local_picks && checked != R.id.news_local_discover)) return;
            picks = checked == R.id.news_local_picks;
            renderPages(Collections.singletonList(catalog.get(picks ? Catalog.Item.PICK : Catalog.Item.NEWS)));
        });
        search.setOnClickListener(v -> {
            if (owns(v)) openChild(new Intent(this, LocalNewsActivity.class).putExtra(SEARCH, true));
        });
    }

    private void mountSearch(Bundle saved) {
        View submit = findViewById(R.id.news_local_submit);
        query.setVisibility(View.VISIBLE);
        submit.setVisibility(View.VISIBLE);
        query.setOnEditorActionListener((field, action, event) -> {
            if (action != EditorInfo.IME_ACTION_SEARCH) return false;
            submit(field);
            return true;
        });
        submit.setOnClickListener(this::submit);
        String previous = saved == null ? null : saved.getString(SUBMITTED);
        if (previous != null && !previous.isEmpty()) {
            submitted = previous;
            renderPages(search(catalog, submitted));
        } else {
            query.requestFocus();
            getWindow().setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE);
        }
    }

    private void submit(View source) {
        if (!owns(source)) return;
        String term = query.getText().toString().trim();
        if (term.isEmpty()) return;
        submitted = term;
        renderPages(search(catalog, submitted));
        hideKeyboard();
        root.requestFocus();
    }

    private void hideKeyboard() {
        InputMethodManager input = getSystemService(InputMethodManager.class);
        if (input != null) input.hideSoftInputFromWindow(query.getWindowToken(), 0);
    }

    private void renderPages(List<Catalog.Page> pages) {
        int generation = ++rowGeneration;
        rows.removeAllViews();
        if (pages.isEmpty()) {
            note(getString(R.string.news_local_no_results));
            return;
        }
        for (Catalog.Page page : pages) {
            if (!page.available) continue;
            Button row = new Button(this);
            row.setText(page.title);
            row.setAllCaps(false);
            row.setOnClickListener(v -> {
                if (generation == rowGeneration && owns(v)) {
                    openChild(new Intent(this, LocalNewsActivity.class).putExtra(DETAIL, page.item.id));
                }
            });
            rows.addView(row);
        }
    }

    private void note(String text) {
        TextView message = new TextView(this);
        message.setText(text);
        message.setTextSize(17);
        rows.addView(message);
    }

    private boolean owns(View view) {
        return !isFinishing() && !isDestroyed() && hasWindowFocus()
                && view.isAttachedToWindow() && view.isShown() && view.hasWindowFocus();
    }

    private void offerDetailText(Catalog.Page page) {
        // The original Share button used the original article page's response. No such
        // payload is available locally; share only this reader's labeled edition text.
        String text = getString(R.string.news_local_offline_edition)
                + "\n\n" + page.title + "\n\n" + page.text;
        Intent send = new Intent(Intent.ACTION_SEND).setType("text/plain")
                .putExtra(Intent.EXTRA_TEXT, text);
        openChild(Intent.createChooser(send, null), R.string.discover_no_target);
    }

    private void openChild(Intent intent) {
        openChild(intent, R.string.news_local_unavailable);
    }

    private void openChild(Intent intent, int failureMessage) {
        if (opening) return;
        // Only the outer Services launch owns task-reset flags; never add flags here.
        opening = true;
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            opening = false;
            Toast.makeText(this, failureMessage, Toast.LENGTH_SHORT).show();
        }
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) opening = false;
    }

    @Override protected void onSaveInstanceState(Bundle saved) {
        super.onSaveInstanceState(saved);
        saved.putBoolean(PICKS, picks);
        saved.putString(SUBMITTED, submitted);
    }

    static Catalog.Page detailPage(Catalog catalog, String id) {
        for (Catalog.Item item : ARTICLES) {
            Catalog.Page page = catalog.get(item);
            if (page.item.id.equals(id) && page.available) return page;
        }
        return null;
    }

    static List<Catalog.Page> search(Catalog catalog, String term) {
        List<Catalog.Page> results = new ArrayList<>(2);
        if (term.trim().isEmpty()) return results;
        for (Catalog.Item item : ARTICLES) {
            for (Catalog.Page page : catalog.find(item.kind, term)) {
                if (page.item == item && page.available) results.add(page);
            }
        }
        return results;
    }
}
