package org.mimikko.launcher.assistant;

import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.DesktopTools;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import com.android.launcher3.ServiceWallpaperActivity;

import org.mimikko.launcher.GuestAvatarDisplay;
import org.mimikko.launcher.LocalMineActivity;
import org.mimikko.launcher.assistant.ServiceGrid.Card;
import org.mimikko.launcher.bangumi.BangumiCenterActivity;
import org.mimikko.launcher.discover.DailyPostcardCard;
import org.mimikko.launcher.discover.LocalNewsActivity;
import org.mimikko.launcher.planner.PlannerActivity;

import java.util.EnumSet;
import java.util.List;
import java.util.function.BooleanSupplier;

/** L3 servicepage/a and ServicePageImpl. Provider views are private to this Home binding. */
final class ServicePage extends RecyclerView.Adapter<ServicePage.Holder> {
    private static final int CUSTOM = -2;
    private final Launcher launcher;
    private final View controls;
    private final SharedPreferences prefs;
    private final RecyclerView list;
    private final ServiceGrid grid;
    private final ServiceHeading.Visit headingVisit;
    private List<Card> display;
    private ServiceEditor editor;
    private boolean disposed;
    private boolean returnEditorFocus;
    private int returnEditorFocusVersion;
    private ViewTreeObserver restoreFocusObserver;
    private final ViewTreeObserver.OnWindowFocusChangeListener restoreFocus =
            focused -> { if (focused) requestCustomizeFocus(); };
    private final View.OnAttachStateChangeListener editorOwner = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) {
            stopEditor();
        }
    };
    private final boolean originalArt;
    private final MyAssistantRoute myAssistant;

    ServicePage(Launcher launcher, View controls, SharedPreferences prefs,
            ClassicWardrobeEntry wardrobe) {
        this.launcher = launcher;
        this.controls = controls;
        originalArt = controls.getResources().getBoolean(R.bool.desktop_service_art);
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
        headingVisit = new ServiceHeading.Visit(controls,
                () -> editorOwnerReady() && !launcher.isWorkspaceLocked());
        list.setAdapter(this);
        controls.addOnAttachStateChangeListener(editorOwner);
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
            FrameLayout panel = (FrameLayout) inflater.inflate(R.layout.service_user, parent, false);
            applyAvatar(panel);
            if (originalArt) applyPanelArt(panel);
            new ServiceHeading(panel.findViewById(R.id.service_heading), headingVisit);
            return new Holder(panel);
        }
        View tile = inflater.inflate(type == Card.DAILY.type
                ? R.layout.service_daily_card : R.layout.service_quick, parent, false);
        if (type == CUSTOM) {
            int inset = dp(tile, 8);
            tile.setPadding(0, inset, 0, inset);
            tile.setMinimumHeight(dp(tile, 48));
            tile.getLayoutParams().height = ViewGroup.LayoutParams.WRAP_CONTENT;
            ((TextView) tile).setText(R.string.service_grid_custom);
            tile.setFocusable(true);
        } else if (type == Card.DAILY.type) {
            // hz.xml front image: StaticRatioRoundImageView truncates width * 0.48.
            tile.addOnLayoutChangeListener((v, l, t, r, b, oldL, oldT, oldR, oldB) -> {
                int height = Math.max(dp(v, 48), (int) ((r - l) * 0.48f));
                if (height != v.getMinimumHeight()) v.setMinimumHeight(height);
            });
        }
        return new Holder(tile);
    }

    private void bindUserActions(Holder holder) {
        View panel = holder.itemView;
        Object binding = new Object();
        holder.userBinding = binding;
        bindUserAction(holder, binding, panel.findViewById(R.id.service_login),
                () -> LocalMineActivity.open(launcher));
        bindUserAction(holder, binding, panel.findViewById(R.id.desktop_profile),
                () -> LocalMineActivity.open(launcher));
        bindUserAction(holder, binding, panel.findViewById(R.id.service_settings),
                () -> DesktopTools.open(launcher));
        bindUserAction(holder, binding, panel.findViewById(R.id.service_sign), () -> {
            if (!launcher.openServiceCheckIn()) unavailable(launcher.getText(R.string.service_grid_sign));
        });
        bindUserAction(holder, binding, panel.findViewById(R.id.service_mine), myAssistant::open);
        TextView store = panel.findViewById(R.id.service_store);
        bindUserAction(holder, binding, store, () -> unavailable(store.getText()));
        TextView skin = panel.findViewById(R.id.service_skin);
        bindUserAction(holder, binding, skin, () -> {
            if (!DesktopTools.openSettingsTheme(launcher)) unavailable(skin.getText());
        });
    }

    private void bindUserAction(Holder holder, Object binding, View button, Runnable open) {
        button.setOnClickListener(new View.OnClickListener() {
            private long nextTap;

            @Override public void onClick(View view) {
                int position = holder.getAdapterPosition();
                if (holder.userBinding != binding || position == RecyclerView.NO_POSITION
                        || cardAt(position) != Card.USER || !editorOwnerReady() || editor != null
                        || !controls.hasWindowFocus() || launcher.isWorkspaceLocked()
                        || !view.isAttachedToWindow() || !view.isShown()) return;
                // L3 UserCardPresenter.aX: leading 500 ms window, independently per bound control.
                long now = SystemClock.elapsedRealtime();
                if (now < nextTap) return;
                nextTap = now + 500;
                open.run();
            }
        });
    }

    /** d3: a 73dp avatar straddles the top edge of the user panel. */
    private void applyAvatar(FrameLayout panel) {
        ImageView avatar = new ImageView(panel.getContext());
        avatar.setId(R.id.desktop_profile);
        int fallback = originalArt ? R.drawable.desktop_service_avatar : R.drawable.mine_default_avatar;
        avatar.setImageResource(fallback);
        GuestAvatarDisplay.observe(avatar, fallback);
        avatar.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        avatar.setContentDescription(launcher.getText(R.string.local_mine_open));
        avatar.setFocusable(true);
        int size = dp(panel, 73);
        FrameLayout.LayoutParams frame = new FrameLayout.LayoutParams(size, size, Gravity.TOP | Gravity.START);
        frame.topMargin = dp(panel, 79);
        frame.setMarginStart(dp(panel, 29));
        panel.addView(avatar, frame);
    }

    private void applyPanelArt(FrameLayout panel) {
        decorate(panel.findViewById(R.id.service_mine), R.drawable.desktop_service_mine);
        decorate(panel.findViewById(R.id.service_store), R.drawable.desktop_service_store);
        decorate(panel.findViewById(R.id.service_sign), R.drawable.desktop_service_sign);
        decorate(panel.findViewById(R.id.service_skin), R.drawable.desktop_service_skin);
    }

    private static void decorate(TextView action, int icon) {
        action.setCompoundDrawablePadding(dp(action, 4));
        action.setCompoundDrawablesRelativeWithIntrinsicBounds(0, icon, 0, 0);
    }

    static int quickIcon(Card card) {
        switch (card) {
            case NEWS: return R.drawable.desktop_service_news;
            case WALLPAPER: return R.drawable.desktop_service_wallpaper;
            case BANGUMI: return R.drawable.desktop_service_bangumi;
            case SCHEDULE: return R.drawable.desktop_service_schedule;
            case GAMES: return R.drawable.desktop_service_games;
            default: return 0;
        }
    }

    @Override public void onBindViewHolder(Holder holder, int position) {
        Card card = cardAt(position);
        if (card == null) {
            Object binding = new Object();
            holder.customBinding = binding;
            holder.itemView.setOnClickListener(view -> customize(holder, binding));
            return;
        }
        if (card == Card.USER) {
            bindUserActions(holder);
            return;
        }
        View tile = holder.itemView;
        String title = launcher.getString(label(card));
        boolean schedule = card == Card.SCHEDULE;
        boolean nativeEntry = schedule || card == Card.BANGUMI || card == Card.WALLPAPER
                || card == Card.NEWS;
        DailyPostcardCard daily = card == Card.DAILY ? (DailyPostcardCard) tile : null;
        if (daily == null) {
            TextView button = (TextView) tile;
            if (originalArt) {
                // Same row type is reused across subtypes; always replace the previous mark.
                button.setCompoundDrawablesRelativeWithIntrinsicBounds(quickIcon(card), 0, 0, 0);
            }
            button.setText(schedule ? launcher.getString(R.string.service_grid_local, title)
                    : nativeEntry ? title : launcher.getString(R.string.service_grid_blocked, title));
        }
        Object binding = new Object();
        holder.quickBinding = binding;
        BooleanSupplier owns = () -> {
            int current = holder.getAdapterPosition();
            return holder.quickBinding == binding && current != RecyclerView.NO_POSITION
                    && cardAt(current) == card && editorOwnerReady() && editor == null
                    && controls.hasWindowFocus() && !launcher.isWorkspaceLocked()
                    && tile.isAttachedToWindow() && tile.isShown();
        };
        if (daily != null) daily.bind(owns, () -> launcher.getWorkspace().isDailySharePageSettled());
        tile.setOnClickListener(v -> {
            if (v != tile || !owns.getAsBoolean()) return;
            if (daily != null) {
                if (!daily.activate(launcher)) {
                    Toast.makeText(launcher, R.string.service_daily_unavailable,
                            Toast.LENGTH_SHORT).show();
                }
            } else if (schedule) {
                PlannerActivity.openRoster(launcher, quickOpenOptions(false));
            } else if (card == Card.WALLPAPER) {
                openQuickTask(ServiceWallpaperActivity.class, title);
            } else if (card == Card.NEWS) {
                openQuickTask(LocalNewsActivity.class, title);
            } else if (card == Card.BANGUMI) {
                openQuickTask(BangumiCenterActivity.class, title);
            } else unavailable(title);
        });
    }

    private void openQuickTask(Class<?> target, CharSequence title) {
        try {
            // Clear only the existing private destination task, never Home.
            Intent request = new Intent(launcher, target)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            Bundle options = quickOpenOptions(true);
            if (options == null) launcher.startActivity(request);
            else launcher.startActivity(request, options);
        } catch (ActivityNotFoundException | SecurityException missing) {
            unavailable(title);
        }
    }

    private Bundle quickOpenOptions(boolean independentTask) {
        // Preserve separate task affinity on Android versions that own cross-task motion.
        if (independentTask && Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) return null;
        return ActivityOptions.makeCustomAnimation(launcher, R.anim.service_quick_open_enter,
                R.anim.service_quick_open_exit).toBundle();
    }

    @Override public void onViewRecycled(Holder holder) {
        holder.quickBinding = null;
        holder.userBinding = null;
        holder.customBinding = null;
        if (holder.itemView instanceof DailyPostcardCard) {
            ((DailyPostcardCard) holder.itemView).unbind();
        }
        super.onViewRecycled(holder);
    }

    private void unavailable(CharSequence title) {
        Toast.makeText(launcher, launcher.getString(R.string.service_grid_blocked, title),
                Toast.LENGTH_SHORT).show();
    }

    private void customize(Holder holder, Object binding) {
        View anchor = holder.itemView;
        if (!editorOwnerReady() || !controls.hasWindowFocus() || editor != null
                || holder.customBinding != binding || !anchor.isAttachedToWindow()
                || holder.getItemViewType() != CUSTOM
                || holder.getAdapterPosition() != display.size()) return;
        clearReturnFocus();
        boolean focusAnchor = anchor.hasFocus();
        ServiceEditor current = new ServiceEditor(launcher, grid, this::ownsEdit, this::publishEdit);
        editor = current;
        current.setOnDismissListener(ignored -> {
            if (editor != current) return;
            editor = null;
            if (!focusAnchor || !editorOwnerReady()) return;
            returnEditorFocus = true;
            if (controls.hasWindowFocus()) {
                requestCustomizeFocus();
            } else {
                restoreFocusObserver = controls.getViewTreeObserver();
                restoreFocusObserver.addOnWindowFocusChangeListener(restoreFocus);
            }
        });
        current.show();
    }

    private boolean ownsEdit(ServiceEditor candidate) {
        return editor == candidate && editorOwnerReady();
    }

    private void publishEdit(ServiceEditor candidate, String encodedOrder) {
        if (!ownsEdit(candidate) || !candidate.isShowing()) return;
        prefs.edit().putString(ServiceGrid.KEY, encodedOrder).apply();
        display = grid.packed();
        notifyDataSetChanged();
    }

    private boolean editorOwnerReady() {
        return !disposed && controls.isAttachedToWindow() && controls.isShown()
                && launcher.isOnCustomContent() && !launcher.isDestroyed() && !launcher.isFinishing()
                && launcher.getWorkspace().getCurrentPage() == launcher.getWorkspace().getNextPage();
    }

    private void requestCustomizeFocus() {
        removeFocusObserver();
        int version = returnEditorFocusVersion;
        list.post(() -> {
            if (version != returnEditorFocusVersion) return;
            if (!returnEditorFocus || !editorOwnerReady() || editor != null || !controls.hasWindowFocus()) {
                clearReturnFocus();
                return;
            }
            int custom = display.size();
            RecyclerView.ViewHolder holder = list.findViewHolderForAdapterPosition(custom);
            if (holder != null && holder.getItemViewType() == CUSTOM) {
                if (holder.itemView.requestFocus()) clearReturnFocus();
            } else {
                list.scrollToPosition(custom);
            }
        });
    }

    @Override public void onViewAttachedToWindow(Holder holder) {
        super.onViewAttachedToWindow(holder);
        if (returnEditorFocus && holder.getItemViewType() == CUSTOM) {
            int version = returnEditorFocusVersion;
            list.post(() -> {
                if (version == returnEditorFocusVersion && returnEditorFocus && editorOwnerReady() && editor == null && controls.hasWindowFocus()
                        && holder.itemView.isAttachedToWindow()
                        && holder.getAdapterPosition() == display.size()
                        && holder.itemView.requestFocus()) clearReturnFocus();
            });
        }
    }

    private void removeFocusObserver() {
        if (restoreFocusObserver != null && restoreFocusObserver.isAlive()) {
            restoreFocusObserver.removeOnWindowFocusChangeListener(restoreFocus);
        }
        restoreFocusObserver = null;
    }

    private void clearReturnFocus() {
        returnEditorFocus = false;
        returnEditorFocusVersion++;
        removeFocusObserver();
    }

    private void stopEditor() {
        clearReturnFocus();
        ServiceEditor previous = editor;
        editor = null;
        if (previous != null) {
            previous.retire();
            previous.dismiss();
        }
    }

    void setWardrobe(ClassicWardrobeEntry next) {
        if (!disposed) myAssistant.setWardrobe(next);
    }

    void dispose() {
        disposed = true;
        controls.removeOnAttachStateChangeListener(editorOwner);
        headingVisit.dispose();
        stopEditor();
        myAssistant.dispose();
        list.setAdapter(null);
    }

    static int dp(View view, int value) {
        return Math.round(value * view.getResources().getDisplayMetrics().density);
    }

    static final class Holder extends RecyclerView.ViewHolder {
        private Object userBinding, customBinding, quickBinding;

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
