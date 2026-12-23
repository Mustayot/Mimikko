package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextClock;
import android.widget.TextView;

import com.android.launcher3.BuildConfig;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;

import org.mimikko.launcher.assistant.CardDeck.Card;
import org.mimikko.launcher.assistant.CardDeck.City;

import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/** Owns the local cards for one bound custom-content page. No widget IDs or secondary host. */
public final class ServiceCards {
    private final Launcher launcher;
    private final SharedPreferences prefs;
    private final ServicePage service;
    private final WeatherSettingsEntry weatherSettings;
    private final CardDeck deck;
    private final LinearLayout container;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable expiry = this::refreshWeather;
    private TextView weather;
    private AlertDialog dialog;
    private boolean disposed;

    public ServiceCards(Launcher launcher, View page) {
        this(launcher, page, null);
    }

    public ServiceCards(Launcher launcher, View page, ClassicWardrobeEntry wardrobe) {
        this.launcher = launcher;
        if (com.android.launcher3.DesktopStore.classic(launcher)) page.setBackgroundColor(0xffffedf1);
        container = page.findViewById(R.id.service_cards);
        prefs = launcher.getSharedPreferences("service_cards.v1", Context.MODE_PRIVATE);
        service = new ServicePage(launcher, page, prefs, wardrobe);
        weatherSettings = new WeatherSettingsEntry(launcher, page);
        View fixtures = page.findViewById(R.id.service_fixtures);
        View toggle = page.findViewById(R.id.service_fixture_toggle);
        // A missing original is not a request to offer the synthetic character/demo deck.
        boolean development = BuildConfig.COMPANION_FIXTURE;
        toggle.setVisibility(development ? View.VISIBLE : View.GONE);
        if (!development) {
            fixtures.setVisibility(View.GONE);
            deck = null;
            return; // No sample state reads, render passes or expiry callbacks on ordinary Home.
        }
        toggle.setOnClickListener(v -> fixtures.setVisibility(
                fixtures.getVisibility() == View.VISIBLE ? View.GONE : View.VISIBLE));
        deck = new CardDeck(prefs.getString("order", null), prefs.getString("city", null),
                prefs.getLong("sample", 0));
        page.findViewById(R.id.manage_cards).setOnClickListener(v -> manage());
        render();
    }

    private void save() {
        prefs.edit().putString("order", deck.order())
                .putString("city", deck.city() == null ? null : deck.city().name())
                .putLong("sample", deck.sampledAt()).apply();
    }

    private int title(Card card) {
        switch (card) {
            case CLOCK: return R.string.card_clock;
            case WEATHER: return R.string.card_weather;
            default: return R.string.menu_title;
        }
    }

    private void manage() {
        List<Card> cards = new ArrayList<>(deck.cards());
        for (Card card : Card.values()) if (!cards.contains(card)) cards.add(card);
        List<String> names = new ArrayList<>();
        for (Card card : cards) {
            String name = launcher.getString(title(card));
            if (!deck.cards().contains(card)) name = launcher.getString(R.string.card_add, name);
            else if (!deck.visible(card)) name = launcher.getString(R.string.card_hidden, name);
            names.add(name);
        }
        dialog = new AlertDialog.Builder(launcher).setTitle(R.string.manage_cards)
                .setItems(names.toArray(new String[0]), (d, i) -> edit(cards.get(i)))
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    private void edit(Card card) {
        int position = deck.cards().indexOf(card);
        if (position < 0) {
            deck.show(card);
            save();
            render();
            return;
        }
        List<Integer> actions = new ArrayList<>();
        actions.add(deck.visible(card) ? R.string.card_hide : R.string.card_show);
        if (position > 0) actions.add(R.string.card_up);
        if (position + 1 < deck.cards().size()) actions.add(R.string.card_down);
        actions.add(card == Card.WEATHER ? R.string.card_forget : R.string.card_remove);
        String[] names = new String[actions.size()];
        for (int i = 0; i < names.length; i++) names[i] = launcher.getString(actions.get(i));
        dialog = new AlertDialog.Builder(launcher).setTitle(title(card))
                .setItems(names, (d, i) -> {
                    int action = actions.get(i);
                    if (action == R.string.card_hide) deck.hide(card);
                    else if (action == R.string.card_show) deck.show(card);
                    else if (action == R.string.card_up) deck.move(card, -1);
                    else if (action == R.string.card_down) deck.move(card, 1);
                    else deck.remove(card);
                    save();
                    render();
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void render() {
        handler.removeCallbacks(expiry);
        container.removeAllViews();
        weather = null;
        for (Card card : deck.cards()) {
            if (!deck.visible(card)) continue;
            Context context = container.getContext();
            LinearLayout body = new LinearLayout(context);
            body.setOrientation(LinearLayout.VERTICAL);
            int gap = Math.round(12 * context.getResources().getDisplayMetrics().density);
            body.setPadding(gap, gap, gap, gap);
            body.setBackgroundResource(R.drawable.card_panel);
            LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(-1, -2);
            size.bottomMargin = gap;
            container.addView(body, size);
            if (card == Card.QUICK_MENU) {
                button(body, R.string.menu_title, launcher::showWorkspaceMenu);
                button(body, R.string.desktop_tools, v -> com.android.launcher3.DesktopTools.open(launcher));
                button(body, R.string.plan_title, v -> org.mimikko.launcher.planner.PlannerActivity.open(launcher));
                text(body).setText(R.string.menu_help);
            } else if (card == Card.CLOCK) {
                text(body).setText(title(card));
                TextClock clock = new TextClock(context);
                clock.setTextSize(30);
                clock.setTextColor(0xff45243d);
                body.addView(clock);
            } else {
                text(body).setText(title(card));
                weather = text(body);
                refreshWeather();
                button(body, R.string.city_choose, v -> search());
                if (deck.city() != null) button(body, R.string.sample_load, v -> {
                    Object request = deck.request();
                    weather.setText(R.string.sample_wait);
                    handler.removeCallbacks(expiry);
                    handler.postDelayed(() -> {
                        if (deck.receive(request, System.currentTimeMillis())) {
                            save();
                            refreshWeather();
                        }
                    }, 2000);
                });
            }
        }
    }

    private static TextView text(LinearLayout body) {
        TextView view = new TextView(body.getContext());
        view.setTextSize(16);
        view.setTextColor(0xff513947);
        body.addView(view);
        return view;
    }

    private static void button(LinearLayout body, int label, View.OnClickListener action) {
        Button button = new Button(body.getContext());
        button.setText(label);
        button.setOnClickListener(action);
        body.addView(button);
    }

    private void search() {
        EditText query = new EditText(launcher);
        query.setHint(R.string.city_hint);
        query.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        dialog = new AlertDialog.Builder(launcher).setTitle(R.string.city_choose)
                .setView(query).setPositiveButton(android.R.string.search_go,
                        (d, i) -> choose(City.search(query.getText().toString())))
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    private void choose(List<City> cities) {
        String[] names = new String[cities.size()];
        for (int i = 0; i < names.length; i++) names[i] = cities.get(i).label;
        AlertDialog.Builder picker = new AlertDialog.Builder(launcher).setTitle(R.string.city_choose)
                .setNegativeButton(android.R.string.cancel, null);
        if (cities.isEmpty()) {
            picker.setMessage(R.string.city_empty)
                    .setPositiveButton(R.string.city_retry, (d, i) -> search());
        } else {
            picker.setItems(names, (d, i) -> {
                deck.select(cities.get(i));
                save();
                render();
            });
        }
        dialog = picker.show();
    }

    /** Re-evaluate wall time after suspension; never schedule a repeating refresh. */
    public void refreshWeather() {
        handler.removeCallbacks(expiry);
        if (disposed || deck == null || weather == null) return;
        City city = deck.city();
        long now = System.currentTimeMillis();
        CardDeck.State state = deck.state(now);
        if (city == null) weather.setText(R.string.city_none);
        else if (state == CardDeck.State.EMPTY) {
            weather.setText(launcher.getString(R.string.sample_none, city.label));
        } else {
            String date = DateFormat.getDateTimeInstance(DateFormat.SHORT, DateFormat.SHORT)
                    .format(new Date(deck.sampledAt()));
            boolean cached = state == CardDeck.State.CACHED;
            weather.setText(launcher.getString(cached ? R.string.sample_cached : R.string.sample_stale,
                    city.label, city.sample, date));
            if (cached) handler.postDelayed(expiry, CardDeck.EXPIRES_MS - (now - deck.sampledAt()));
        }
    }

    public void setWardrobe(ClassicWardrobeEntry next) {
        if (!disposed) service.setWardrobe(next);
    }

    public void dispose() {
        disposed = true;
        weatherSettings.dispose();
        service.dispose();
        if (deck != null) deck.cancel();
        handler.removeCallbacksAndMessages(null);
        if (dialog != null) dialog.dismiss();
    }
}
