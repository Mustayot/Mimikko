package org.mimikko.fixture;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import android.widget.LinearLayout;

import static android.appwidget.AppWidgetManager.ACTION_APPWIDGET_CONFIGURE;
import static android.appwidget.AppWidgetManager.EXTRA_APPWIDGET_ID;
import static android.appwidget.AppWidgetManager.INVALID_APPWIDGET_ID;

public final class Configure extends Activity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        setResult(RESULT_CANCELED);
        int id = getIntent().getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
        AppWidgetManager manager = AppWidgetManager.getInstance(this);
        if (!ACTION_APPWIDGET_CONFIGURE.equals(getIntent().getAction()) || !owns(manager, id)) {
            finish();
            return;
        }

        LinearLayout layout = Target.panel(this);
        Button add = new Button(this);
        add.setText("Place tile " + id);
        add.setOnClickListener(view -> {
            if (owns(manager, id)) {
                Tile.render(this, manager, id, manager.getAppWidgetOptions(id));
                setResult(RESULT_OK, new Intent().putExtra(EXTRA_APPWIDGET_ID, id));
            }
            finish();
        });
        layout.addView(add);
        Button cancel = new Button(this);
        cancel.setText("Cancel");
        cancel.setOnClickListener(view -> finish());
        layout.addView(cancel);
    }

    private boolean owns(AppWidgetManager manager, int id) {
        if (id <= 0) return false;
        for (int bound : manager.getAppWidgetIds(new ComponentName(this, Tile.class))) {
            if (id == bound) return true;
        }
        return false;
    }
}
