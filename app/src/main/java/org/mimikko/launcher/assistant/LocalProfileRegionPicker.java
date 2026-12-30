package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.Window;
import android.view.WindowManager;

import com.android.launcher3.R;

import java.util.concurrent.Executor;
import java.util.function.BiConsumer;

/** A local city choice, with no weather settings or preference write. */
public final class LocalProfileRegionPicker {
    private LocalProfileRegionPicker() {}

    public static AlertDialog show(Context owner, Executor worker,
            BiConsumer<AlertDialog, String> selected) {
        AlertDialog dialog = new AlertDialog.Builder(owner)
                .setTitle(R.string.launcher_info_choose_region)
                .setNegativeButton(android.R.string.cancel, null).create();
        WeatherCityIndex[] current = {WeatherCityIndex.fallback()};
        WeatherCityBrowser browser = new WeatherCityBrowser(owner, current[0], true, city -> {
            Window window = dialog.getWindow();
            if (city == null || current[0].find(city.key) != city || !dialog.isShowing()
                    || window == null || !window.getDecorView().hasWindowFocus()) return;
            selected.accept(dialog, city.name);
            dialog.dismiss();
        });
        dialog.setView(browser.view);
        dialog.setOnDismissListener(ignored -> browser.close());
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN
                    | WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }
        Context app = owner.getApplicationContext();
        Handler main = new Handler(Looper.getMainLooper());
        worker.execute(() -> {
            WeatherCityIndex index = WeatherCityAsset.loadWeather(app);
            main.post(() -> {
                if (!dialog.isShowing()) return;
                current[0] = index;
                browser.updateIndex(index);
            });
        });
        return dialog;
    }
}
