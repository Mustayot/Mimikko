package org.mimikko.launcher.discover;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

/** Local M242 reader. Only its explicit Share button can offer the selected passage. */
public final class DailyPostcardActivity extends Activity {
    private static final String POSTCARD = "local_postcard";
    private Catalog.Page selected;
    private View share;
    private boolean offering;

    static boolean open(Activity owner, Catalog.Page page) {
        if (owner.isFinishing() || owner.isDestroyed() || !owner.hasWindowFocus()
                || page.item.kind != Catalog.Kind.DAILY || !page.available) return false;
        try {
            // Keep the original Services visit below the reader. Do not create or clear a task.
            owner.startActivity(new Intent(owner, DailyPostcardActivity.class)
                    .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP).putExtra(POSTCARD, page.item.id));
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        selected = readSelection();
        if (selected == null) {
            Toast.makeText(this, R.string.service_daily_unavailable, Toast.LENGTH_SHORT).show();
            finish();
            return;
        }
        setContentView(R.layout.service_daily_postcard);
        TextView title = findViewById(R.id.daily_postcard_heading);
        title.setText(selected.title);
        TextView passage = findViewById(R.id.daily_postcard_passage);
        passage.setText(selected.text);
        findViewById(R.id.daily_postcard_back).setOnClickListener(v -> {
            if (owns(v)) finish();
        });
        share = findViewById(R.id.daily_postcard_share);
        share.setOnClickListener(this::offer);
    }

    private Catalog.Page readSelection() {
        String id = getIntent().getStringExtra(POSTCARD);
        if (id == null) return null;
        try {
            for (Catalog.Page page : new Edition(this).load().find(Catalog.Kind.DAILY, "")) {
                if (page.available && page.item.id.equals(id)) return page;
            }
        } catch (Resources.NotFoundException | IllegalArgumentException unreadable) {
            return null;
        }
        return null;
    }

    private boolean owns(View view) {
        return !isFinishing() && !isDestroyed() && hasWindowFocus()
                && view.isAttachedToWindow() && view.isShown() && view.hasWindowFocus();
    }

    private void offer(View clicked) {
        if (clicked != share || selected == null || offering || !owns(clicked)) return;
        offering = true;
        try {
            startActivity(Postcard.chooser(selected));
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            offering = false;
            Toast.makeText(this, R.string.discover_no_target, Toast.LENGTH_SHORT).show();
        }
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) offering = false;
    }
}
