package org.mimikko.launcher.bangumi;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** M146 native local journal; the catalog, hot terms and result bodies are not present. */
public final class BangumiSearchActivity extends BangumiPage {
    private BangumiHistory visit;
    private EditText input;
    private LinearLayout rows;

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        setContentView(R.layout.bangumi_search);
        visit = new BangumiHistory(new BangumiShelf(this));
        rows = findViewById(R.id.bangumi_history);
        input = findViewById(R.id.bangumi_query);
        input.setOnFocusChangeListener((v, focused) -> {
            if (!visit.active()) return;
            visit.focus(focused);
            render();
        });
        // History rows are bound to this visit, not to a global suggestion provider.
        tap(findViewById(R.id.bangumi_cancel), () -> { hideKeyboard(); finish(); });
        input.setOnEditorActionListener((v, id, event) -> {
            if (id != EditorInfo.IME_ACTION_SEARCH && (event == null
                    || event.getKeyCode() != KeyEvent.KEYCODE_ENTER
                    || event.getAction() != KeyEvent.ACTION_DOWN)) return false;
            if (live(v) && visit.active()) {
                if (visit.submit(input.getText().toString())) afterSubmit(); else render();
            }
            return true;
        });
        visit.focus(input.hasFocus());
        render();
    }
    @Override protected void onResume() {
        super.onResume();
        if (!visit.active()) finish(); // A newer search owns persistence; unwind the retired page.
    }
    private void afterSubmit() {
        input.clearFocus();
        findViewById(R.id.bangumi_search_root).requestFocus();
        hideKeyboard();
        render();
    }
    private void hideKeyboard() {
        InputMethodManager ime = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
        if (ime != null) ime.hideSoftInputFromWindow(input.getWindowToken(), 0);
    }
    private void render() {
        boolean history = visit.visible();
        View historyScroll = findViewById(R.id.bangumi_history_scroll);
        historyScroll.setVisibility(history ? View.VISIBLE : View.GONE);
        findViewById(R.id.bangumi_search_summary).setVisibility(history ? View.GONE : View.VISIBLE);
        boolean initial = visit.submitted() == null;
        findViewById(R.id.bangumi_hot_title).setVisibility(initial ? View.VISIBLE : View.GONE);
        TextView status = findViewById(R.id.bangumi_search_state);
        status.setText(initial ? R.string.bangumi_hot_unavailable : R.string.bangumi_results_unavailable);
        rows.removeAllViews();
        if (!history) return;
        for (String term : visit.rows()) {
            LinearLayout line = new LinearLayout(this);
            rows.addView(line, -1, dp(48));
            TextView pick = action(term);
            pick.setSingleLine();
            pick.setEllipsize(TextUtils.TruncateAt.END);
            pick.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            pick.setPaddingRelative(dp(16), 0, dp(8), 0);
            line.addView(pick, new LinearLayout.LayoutParams(0, -1, 1));
            tap(pick, () -> {
                if (!visit.replay(term)) return;
                input.setText(term); input.setSelection(input.length());
                afterSubmit();
            });
            TextView remove = action(getText(R.string.bangumi_delete));
            remove.setContentDescription(getString(R.string.bangumi_delete_term, term));
            line.addView(remove, -2, -1);
            remove.setMinWidth(dp(48));
            tap(remove, () -> { visit.remove(term); render(); });
        }
        TextView clear = action(getText(R.string.bangumi_clear));
        clear.setTextColor(getColor(R.color.bangumi_accent));
        rows.addView(clear, -1, dp(48));
        tap(clear, () -> { visit.clear(); render(); });
    }
    @Override public void onBackPressed() {
        if (visit.back()) render(); else super.onBackPressed();
    }
    @Override protected void onDestroy() {
        if (visit != null) visit.close();
        super.onDestroy();
    }
}
