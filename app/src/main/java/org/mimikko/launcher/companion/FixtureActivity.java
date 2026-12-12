package org.mimikko.launcher.companion;

import android.app.Activity;
import android.os.Bundle;
import android.widget.CheckBox;

import com.android.launcher3.R;

/** Private test host, independent of the current Home selection. */
public final class FixtureActivity extends Activity {
    private FigureView figure;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        setContentView(R.layout.companion_fixture);
        figure = findViewById(R.id.fixture_figure);
        CheckBox alternate = findViewById(R.id.fixture_alternate);
        CheckBox muted = findViewById(R.id.fixture_muted);
        CheckBox missing = findViewById(R.id.fixture_missing);
        alternate.setOnCheckedChangeListener((button, checked) -> figure.setAlternate(checked));
        muted.setOnCheckedChangeListener((button, checked) -> figure.setMuted(checked));
        missing.setOnCheckedChangeListener((button, checked) -> figure.setMissing(checked));
        findViewById(R.id.fixture_back).setOnClickListener(view -> finish());
    }

    @Override
    protected void onResume() {
        super.onResume();
        figure.setActive(true);
    }

    @Override
    protected void onPause() {
        figure.setActive(false);
        super.onPause();
    }

    @Override
    protected void onDestroy() {
        figure.dispose();
        super.onDestroy();
    }
}
