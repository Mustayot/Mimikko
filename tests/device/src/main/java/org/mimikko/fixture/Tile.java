package org.mimikko.fixture;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.widget.RemoteViews;

public final class Tile extends AppWidgetProvider {
    @Override public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        for (int id : ids) render(context, manager, id, manager.getAppWidgetOptions(id));
    }

    @Override public void onAppWidgetOptionsChanged(Context context, AppWidgetManager manager, int id, Bundle options) {
        render(context, manager, id, options);
    }

    static void render(Context context, AppWidgetManager manager, int id, Bundle options) {
        RemoteViews views = new RemoteViews(context.getPackageName(), R.layout.tile);
        int width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH);
        int height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT);
        views.setTextViewText(R.id.tile, "Tile " + id + "\nmin " + width + " × " + height + " dp");
        views.setOnClickPendingIntent(R.id.tile, PendingIntent.getActivity(context, id,
                new Intent(context, Target.class), PendingIntent.FLAG_IMMUTABLE));
        manager.updateAppWidget(id, views);
    }
}
