package org.mimikko.launcher.bangumi;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;
import java.util.Calendar;

/** M145. The original outer pager does not swipe; the weekday strip belongs to each page. */
public final class BangumiCenterActivity extends BangumiPage {
    private int tab, allDay, followDay;
    private boolean editing, opening;
    private BangumiShelf shelf;

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        setContentView(R.layout.bangumi_center);
        shelf = new BangumiShelf(this);
        tab = getIntent().getIntExtra("which_tab", 0) == 1 ? 1 : 0;
        allDay = (Calendar.getInstance().get(Calendar.DAY_OF_WEEK) + 5) % 7;
        if (saved != null) {
            tab = saved.getInt("tab") == 1 ? 1 : 0;
            allDay = bounded(saved.getInt("allDay"), 6);
            followDay = bounded(saved.getInt("followDay"), 7);
            editing = tab == 1 && saved.getBoolean("edit");
        }
        tap(findViewById(R.id.bangumi_all), () -> select(0));
        tap(findViewById(R.id.bangumi_follow), () -> select(1));
        tap(findViewById(R.id.bangumi_search_open), () -> {
            if (tab != 0 || opening) return;
            opening = true;
            startActivity(new Intent(this, BangumiSearchActivity.class));
        });
        tap(findViewById(R.id.bangumi_edit), () -> { editing = !editing; render(); });
        tap(findViewById(R.id.bangumi_delete), () ->
            Toast.makeText(this, R.string.bangumi_none_selected, Toast.LENGTH_SHORT).show());
        render();
    }
    @Override protected void onResume() { super.onResume(); opening = false; }
    @Override protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        out.putInt("tab", tab); out.putInt("allDay", allDay); out.putInt("followDay", followDay);
        out.putBoolean("edit", editing);
    }
    private static int bounded(int n, int max) { return Math.min(max, Math.max(0,n)); }
    private void select(int target) { if (!editing && tab != target) { tab = target; render(); } }
    private void show(int id, boolean value) {
        findViewById(id).setVisibility(value ? View.VISIBLE : View.GONE);
    }
    private void render() {
        boolean follows = tab == 1;
        show(R.id.bangumi_search_open, !follows);
        show(R.id.bangumi_follow_title, follows);
        show(R.id.bangumi_edit, follows);
        show(R.id.bangumi_bottom, !editing);
        show(R.id.bangumi_delete, editing);
        TextView edit = findViewById(R.id.bangumi_edit);
        edit.setText(editing ? R.string.bangumi_close : R.string.bangumi_edit);
        TextView status = findViewById(R.id.bangumi_state);
        status.setText(!follows ? R.string.bangumi_catalog_offline : shelf.noLocalFollows()
                ? R.string.bangumi_no_follows : R.string.bangumi_follows_unavailable);
        selectLabel(findViewById(R.id.bangumi_all), !follows);
        selectLabel(findViewById(R.id.bangumi_follow), follows);
        LinearLayout strip = findViewById(R.id.bangumi_days);
        strip.removeAllViews();
        String[] days = getResources().getStringArray(R.array.bangumi_week);
        int selected = follows ? followDay : allDay;
        for (int i = 0; i < days.length + (follows ? 1 : 0); i++) {
            final int day = i;
            TextView label = action(follows && i == 0 ? getString(R.string.bangumi_all_days)
                    : days[follows ? i - 1 : i]);
            selectLabel(label, selected == i);
            strip.addView(label, dp(follows ? 48 : 46), dp(48));
            if (selected == i) label.post(() -> {
                if (label.getParent() != strip) return;
                HorizontalScrollView scroll = findViewById(R.id.bangumi_day_scroll);
                scroll.scrollTo(label.getLeft() - (scroll.getWidth() - label.getWidth()) / 2, 0);
            });
            tap(label, () -> {
                if (label.getParent() != strip) return;
                if (follows) followDay = day; else allDay = day;
                render();
            });
        }
    }
    private void selectLabel(TextView label, boolean active) {
        label.setSelected(active);
        label.setTextColor(getColor(active ? R.color.bangumi_accent : R.color.bangumi_ink));
    }
    @Override public void onBackPressed() {
        if (editing) { editing = false; render(); }
        else super.onBackPressed();
    }
}
