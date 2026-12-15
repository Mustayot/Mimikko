package org.mimikko.launcher.assistant;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.DesktopTools;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import org.mimikko.launcher.assistant.ServiceGrid.Card;
import org.mimikko.launcher.planner.PlannerActivity;

import java.util.EnumSet;
import java.util.List;

/** L3 servicepage/a and ServicePageImpl. Provider views are private to this Home binding. */
final class ServicePage extends RecyclerView.Adapter<ServicePage.Holder> {
    private static final int CUSTOM = -2;
    private final Launcher launcher;
    private final View controls;
    private final SharedPreferences prefs;
    private final RecyclerView list;
    private final ServiceGrid grid;
    private List<Card> display;
    private ServiceEditor editor;
    private final MyAssistantRoute myAssistant;

    ServicePage(Launcher launcher, View controls, SharedPreferences prefs, ClassicWardrobeEntry wardrobe) {
        this.launcher = launcher;
        this.controls = controls;
        this.prefs = prefs;
        myAssistant = new MyAssistantRoute(launcher, controls, wardrobe);
        // ath.bJu starts false. Do not infer a later operator switch or import legacy preferences.
        grid = new ServiceGrid(prefs.getString(ServiceGrid.KEY, null),
                EnumSet.complementOf(EnumSet.of(Card.GAMES)));
        display = grid.packed();
        list = controls.findViewById(R.id.service_grid);
        GridLayoutManager layout = new GridLayoutManager(launcher, grid.columns);
        layout.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() {
            @Override public int getSpanSize(int position) {
                return grid.span(cardAt(position));
            }
        });
        list.setLayoutManager(layout);
        list.addItemDecoration(new Spacing());
        list.setAdapter(this);
    }

    private Card cardAt(int position) {
        return position < display.size() ? display.get(position) : null;
    }

    @Override public int getItemCount() {
        return display.size() + 1;
    }

    @Override public int getItemViewType(int position) {
        Card card = cardAt(position);
        return card == null ? CUSTOM : card.type;
    }

    static int label(Card card) {
        switch (card) {
            case USER: return R.string.service_grid_user;
            case DAILY: return R.string.service_grid_daily;
            case NEWS: return R.string.service_grid_news;
            case WALLPAPER: return R.string.service_grid_wallpaper;
            case BANGUMI: return R.string.service_grid_bangumi;
            case SCHEDULE: return R.string.service_grid_schedule;
            case GAMES: return R.string.service_grid_games;
            default: throw new AssertionError(card);
        }
    }

    @Override public Holder onCreateViewHolder(ViewGroup parent, int type) {
        LayoutInflater inflater = LayoutInflater.from(parent.getContext());
        if (type == Card.USER.type) {
            View panel = inflater.inflate(R.layout.service_user, parent, false);
            new ServiceHeading(panel.findViewById(R.id.service_heading));
            panel.findViewById(R.id.service_settings).setOnClickListener(v -> DesktopTools.open(launcher));
            panel.findViewById(R.id.service_sign).setOnClickListener(v -> {
                View journal = controls.findViewById(R.id.local_calendar);
                if (journal.isEnabled()) journal.performClick();
            });
            panel.findViewById(R.id.service_mine).setOnClickListener(v -> myAssistant.open());
            for (int id : new int[]{R.id.service_login, R.id.service_store, R.id.service_skin}) {
                TextView action = panel.findViewById(id);
                action.setOnClickListener(v -> unavailable(action.getText()));
            }
            return new Holder(panel);
        }
        TextView tile = (TextView) inflater.inflate(R.layout.service_quick, parent, false);
        if (type == CUSTOM) {
            int inset = dp(tile, 8);
            tile.setPadding(0, inset, 0, inset);
            tile.setMinHeight(dp(tile, 48));
            tile.getLayoutParams().height = ViewGroup.LayoutParams.WRAP_CONTENT;
            tile.setText(R.string.service_grid_custom);
            tile.setOnClickListener(v -> customize());
        } else if (type == Card.DAILY.type) {
            // hz.xml front image: StaticRatioRoundImageView truncates width * 0.48.
            tile.addOnLayoutChangeListener((v, l, t, r, b, oldL, oldT, oldR, oldB) -> {
                int height = (int) ((r - l) * 0.48f);
                if (height > 0 && height != v.getLayoutParams().height) {
                    v.getLayoutParams().height = height;
                    v.post(v::requestLayout);
                }
            });
        }
        return new Holder(tile);
    }

    @Override public void onBindViewHolder(Holder holder, int position) {
        Card card = cardAt(position);
        if (card == null || card == Card.USER) return;
        TextView tile = (TextView) holder.itemView;
        String title = launcher.getString(label(card));
        // Only the all-tasks route has a local task-list destination. Do not reinterpret
        // wallpaper, bangumi or news as a desktop picker, planner or sample feed.
        if ("/schedule/alltasks".equals(card.route)) {
            tile.setText(launcher.getString(R.string.service_grid_local, title));
            tile.setOnClickListener(v -> PlannerActivity.openRoster(launcher));
        } else {
            tile.setText(launcher.getString(R.string.service_grid_blocked, title));
            tile.setOnClickListener(v -> unavailable(title));
        }
    }

    private void unavailable(CharSequence title) {
        Toast.makeText(launcher, launcher.getString(R.string.service_grid_blocked, title),
                Toast.LENGTH_SHORT).show();
    }

    private void customize() {
        if (editor != null && editor.isShowing()) return;
        editor = new ServiceEditor(launcher, grid, () -> {
            prefs.edit().putString(ServiceGrid.KEY, grid.order()).apply();
            grid.refreshIfEmpty();
            display = grid.packed();
            notifyDataSetChanged();
        });
        editor.show();
    }

    void dispose() {
        myAssistant.dispose();
        if (editor != null) editor.dismiss();
        list.setAdapter(null);
    }

    static int dp(View view, int value) {
        return Math.round(value * view.getResources().getDisplayMetrics().density);
    }

    static final class Holder extends RecyclerView.ViewHolder {
        Holder(View itemView) {
            super(itemView);
        }
    }

    private final class Spacing extends RecyclerView.ItemDecoration {
        @Override public void getItemOffsets(Rect out, View view, RecyclerView parent,
                RecyclerView.State state) {
            GridLayoutManager.LayoutParams params = (GridLayoutManager.LayoutParams) view.getLayoutParams();
            out.top = parent.getChildLayoutPosition(view) == 0 ? 0 : dp(view, 8);
            if (params.getSpanSize() < grid.columns && grid.columns > 1) {
                int column = params.getSpanIndex() % grid.columns;
                int inset = dp(view, 6) * (grid.columns - 1) / grid.columns;
                if (column != 0) out.left = inset;
                if (column != grid.columns - 1) out.right = inset;
            }
        }
    }
}
