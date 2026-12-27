"""Exercise the actual Overview removal controller with synthetic Android API doubles."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
CONTROLLER = "app/src/main/java/com/android/launcher3/WorkspacePageRemoval.java"
PROBE = "tests/analysis/WorkspacePageRemovalUiProbe.java.in"
PACKAGE = "com/android/launcher3/"
DOUBLES = {
    "android/animation/Animator.java": r'''package android.animation;
public class Animator {}
''',
    "android/animation/AnimatorListenerAdapter.java": r'''package android.animation;
public class AnimatorListenerAdapter { public void onAnimationEnd(Animator animator) {} }
''',
    "android/animation/ValueAnimator.java": r'''package android.animation;
public class ValueAnimator extends Animator {
    public static boolean enabled;
    public static boolean areAnimatorsEnabled() { return enabled; }
    public interface AnimatorUpdateListener { void onAnimationUpdate(ValueAnimator animation); }
}
''',
    "android/animation/PropertyValuesHolder.java": r'''package android.animation;
public final class PropertyValuesHolder {
    final String property;
    final float target;
    private PropertyValuesHolder(String property, float target) {
        this.property = property; this.target = target;
    }
    public static PropertyValuesHolder ofFloat(String property, float target) {
        return new PropertyValuesHolder(property, target);
    }
}
''',
    "android/animation/ObjectAnimator.java": r'''package android.animation;
public final class ObjectAnimator extends ValueAnimator {
    public static ObjectAnimator last;
    public final Object target;
    public long duration;
    public AnimatorListenerAdapter listener;
    public AnimatorUpdateListener update;
    public boolean cancelled;
    final PropertyValuesHolder[] properties;
    private ObjectAnimator(Object target, PropertyValuesHolder[] properties) {
        this.target = target; this.properties = properties;
    }
    public static ObjectAnimator ofPropertyValuesHolder(Object target, PropertyValuesHolder... values) {
        return new ObjectAnimator(target, values);
    }
    public String channels() {
        return properties[0].property + ":" + properties[0].target + "/" +
                properties[1].property + ":" + properties[1].target;
    }
    public void setDuration(long ms) { duration = ms; }
    public void addListener(AnimatorListenerAdapter listener) { this.listener = listener; }
    public void addUpdateListener(AnimatorUpdateListener listener) { update = listener; }
    public void removeAllListeners() { listener = null; }
    public void removeAllUpdateListeners() { update = null; }
    public void start() { last = this; }
    public void cancel() { cancelled = true; end(); }
    public void end() { if (listener != null) listener.onAnimationEnd(this); }
}
''',
    "android/os/Looper.java": r'''package android.os;
public final class Looper { public static Looper getMainLooper() { return new Looper(); } }
''',
    "android/app/AlertDialog.java": r'''package android.app;
import android.content.DialogInterface;
import android.view.Window;
import android.widget.Button;
import java.util.ArrayDeque;
public final class AlertDialog implements DialogInterface {
    public static AlertDialog last;
    private static final ArrayDeque<Runnable> messages = new ArrayDeque<>();
    public static class Builder {
        final AlertDialog dialog = new AlertDialog();
        public Builder(Object owner) {}
        public Builder setTitle(int title) { return this; }
        public Builder setMessage(int text) { return this; }
        public Builder setNegativeButton(int text, OnClickListener listener) {
            dialog.stockNegative = listener; return this;
        }
        public Builder setPositiveButton(int text, OnClickListener listener) {
            dialog.stockPositive = listener; return this;
        }
        public AlertDialog create() { return dialog; }
    }
    private OnDismissListener dismiss;
    private OnClickListener stockPositive, stockNegative;
    private final Window window = new Window();
    private final Button confirm = new Button(), cancel = new Button();
    public boolean focused = true;
    private boolean showing;

    public void setOnDismissListener(OnDismissListener l) { dismiss=l; }
    public Button getButton(int which) { return which == BUTTON_POSITIVE ? confirm : cancel; }
    public Window getWindow() { return window; }
    public boolean isShowing() { return showing; }
    public void show() {
        last=this;
        showing=true;
        confirm.parent=window.getDecorView();
        cancel.parent=window.getDecorView();
        confirm.focus = cancel.focus = focused;
        confirm.setOnClickListener(v -> sendStock(BUTTON_POSITIVE, stockPositive));
        cancel.setOnClickListener(v -> sendStock(BUTTON_NEGATIVE, stockNegative));
    }
    // AOSP API 35 AlertController: optional callback message, then MSG_DISMISS_DIALOG.
    private void sendStock(int which, OnClickListener callback) {
        if (callback != null) messages.addLast(() -> callback.onClick(this,which));
        messages.addLast(this::dismiss);
    }
    // API 35 Dialog removes its Decor synchronously on the UI handler, but posts OnDismiss.
    public void dismiss() {
        if (!showing) return;
        showing=false;
        confirm.parent=null;
        cancel.parent=null;
        if (dismiss != null) messages.addLast(() -> dismiss.onDismiss(this));
    }
    public void press(int which) {
        Button button = getButton(which);
        button.focus=focused;
        button.performClick(); // A previously posted click may already be executing.
    }
    public static void drainUi() {
        while (!messages.isEmpty()) messages.removeFirst().run();
    }
    public void confirm() { press(BUTTON_POSITIVE); drainUi(); }
    public void closeByBack() { dismiss(); drainUi(); }
    public void queuedCancelThenConfirm() {
        messages.addLast(() -> press(BUTTON_NEGATIVE));
        messages.addLast(() -> press(BUTTON_POSITIVE));
        drainUi();
    }
}
''',
    "android/content/DialogInterface.java": r'''package android.content;
public interface DialogInterface {
    int BUTTON_POSITIVE = -1, BUTTON_NEGATIVE = -2;
    interface OnClickListener { void onClick(DialogInterface d, int which); }
    interface OnDismissListener { void onDismiss(DialogInterface d); }
}
''',
    "android/view/Window.java": r'''package android.view;
public class Window {
    private final View decor = new View();
    public View getDecorView() { return decor; }
}
''',
    "android/widget/Button.java": r'''package android.widget;
public class Button extends android.view.View {}
''',
    "android/content/ContentProviderClient.java": r'''package android.content;
public final class ContentProviderClient implements AutoCloseable {
    private final Object provider;
    public ContentProviderClient(Object provider) { this.provider=provider; }
    public Object getLocalContentProvider() { return provider; }
    public void close() {}
}
''',
    "android/content/Context.java": r'''package android.content;
public class Context {
    public ContentResolver getContentResolver() { return null; }
}
''',
    "android/content/ContentResolver.java": r'''package android.content;
public interface ContentResolver { ContentProviderClient acquireContentProviderClient(String name); }
''',
    "android/database/sqlite/SQLiteDatabase.java": r'''package android.database.sqlite;
public final class SQLiteDatabase {
    public final com.android.launcher3.Launcher owner;
    public SQLiteDatabase(com.android.launcher3.Launcher owner) { this.owner = owner; }
}
''',
    "android/os/Handler.java": r'''package android.os;
public final class Handler {
    public static Runnable queue;
    public Handler(Object looper) {}
    public boolean post(Runnable r) { queue=r; return true; }
    public static void drain() { Runnable r=queue; queue=null; r.run(); }
}
''',
    "android/util/Log.java": r'''package android.util;
public final class Log { public static int w(String a,String b) { return 0; } }
''',
    "android/view/View.java": r'''package android.view;
public class View {
    public static final int VISIBLE = 0;
    Object tag;
    public Object parent;
    OnAttachStateChangeListener attachListener;
    public interface OnAttachStateChangeListener {
        void onViewAttachedToWindow(View v);
        void onViewDetachedFromWindow(View v);
    }
    public Object getParent() { return parent; }
    public boolean focus;
    private OnClickListener click;
    public interface OnClickListener { void onClick(View view); }
    public void setOnClickListener(OnClickListener current) { click=current; }
    public void performClick() { if (click != null) click.onClick(this); }
    public View getRootView() { return parent instanceof View ? ((View) parent).getRootView() : this; }
    public boolean hasWindowFocus() { return focus; }
    public boolean isAttachedToWindow() { return parent != null; }
    public boolean isShown() { return isAttachedToWindow(); }
    public int getWindowVisibility() { return VISIBLE; }
    public void addOnAttachStateChangeListener(OnAttachStateChangeListener l) { attachListener = l; }
    public void removeOnAttachStateChangeListener(OnAttachStateChangeListener l) {
        if (attachListener == l) attachListener = null;
    }
    public void detach() {
        parent = null;
        if (attachListener != null) attachListener.onViewDetachedFromWindow(this);
    }
    public View() {}
    public View(Object tag) { this.tag=tag; }
    public Object getTag() { return tag; }
}
''',
    "android/view/ViewGroup.java": r'''package android.view;
import java.util.ArrayList;
public class ViewGroup extends View {
    private final ArrayList<View> children = new ArrayList<>();
    public int getChildCount() { return children.size(); }
    public View getChildAt(int at) { return children.get(at); }
    public void addView(View v) { children.add(v); }
    public void removeAllViews() { children.clear(); }
    public void removeView(View v) { children.remove(v); }
}
''',
    "android/widget/Toast.java": r'''package android.widget;
public final class Toast {
    public static final int LENGTH_SHORT=0;
    public static Toast makeText(Object owner,int message,int duration) { return new Toast(); }
    public void show() {}
}
''',
    "android/R.java": r'''package android;
public final class R { public static final class string { public static final int cancel=0; } }
''',
    "org/mimikko/launcher/HomePageChoice.java": r'''package org.mimikko.launcher;
public final class HomePageChoice {
    public HomePageChoice(Object prefs) {}
    public long preferred() { return 1; }
}
''',
    "com/android/launcher3/R.java": r'''package com.android.launcher3;
public final class R {
    public static final class string {
        public static final int overview_remove_page=0, overview_remove_page_confirm=1,
            overview_remove_page_title=2, overview_remove_page_failed=3;
    }
}
''',
    "com/android/launcher3/Launcher.java": r'''package com.android.launcher3;
import android.content.Context;
import android.content.ContentResolver;
import android.content.ContentProviderClient;
import android.view.View;
import java.util.ArrayList;
public final class Launcher extends Context implements LauncherModel.Callbacks {
    final ArrayList<String> events=new ArrayList<>();
    final Workspace workspace=new Workspace(this);
    final LauncherModel model=new LauncherModel(this);
    WorkspacePageRemovalStore.Outcome storeResult;
    CompanionTopologyRuntime.Binding mCompanionBindOwner;
    CompanionTopologyRuntime.Binding companionBindOwner() { return mCompanionBindOwner; }
    long screen=2;
    long selectedByStore;
    CompanionPageTopology.Snapshot authorizedTopology;
    boolean focused=true, loading, holdUiResult;
    Runnable uiResult;
    public boolean hasWindowFocus() { return focused; }
    public long removableOverviewPage() { return screen > 1 && !WorkspacePageRemoval.pending() ? screen : -1; }
    public Workspace getWorkspace() { return workspace; }
    public LauncherModel getModel() { return model; }
    public Object getSharedPrefs() { return null; }
    public Context getApplicationContext() { return this; }
    public ContentResolver getContentResolver() { return name->new ContentProviderClient(new LauncherProvider(this)); }
    public void runOnUiThread(Runnable r) {
        if (!holdUiResult) { r.run(); return; }
        if (uiResult != null) throw new AssertionError("duplicate outcome");
        uiResult = r;
    }
    void deliverUiResult() {
        Runnable next = uiResult;
        uiResult = null;
        if (next == null) throw new AssertionError("missing result");
        next.run();
    }
    public LauncherAppWidgetHost getAppWidgetHost() { return new LauncherAppWidgetHost(this); }
    public boolean isDestroyed() { return false; }
    public boolean isFinishing() { return false; }
    public boolean isWorkspaceLoading() { return loading; }
    public void updateOverviewHomePage() {}
    public boolean removeItem(View view, ItemInfo item, boolean delete) {
        if (delete) throw new AssertionError("unexpected second write");
        workspace.rows.removeView(view);
        events.add("unbind"+item.id);
        return true;
    }
}
''',
    "com/android/launcher3/Models.java": r'''package com.android.launcher3;
import android.view.View;
import android.view.ViewGroup;
import android.database.sqlite.SQLiteDatabase;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
final class LauncherModel {
    interface Callbacks {}
    static final com.android.launcher3.model.BgDataModel sBgDataModel =
            new com.android.launcher3.model.BgDataModel();
    final Object mLock = new Object();
    boolean loaded = true, mIsLoaderTaskRunning;
    boolean isModelLoaded() { return loaded; }
    final Launcher home;
    LauncherModel(Launcher home) { this.home=home; }
    static Object getWorkerLooper() { return null; }
    Callbacks callback;
    Callbacks getCallback() { return callback == null ? home : callback; }
    void forceReload() { home.events.add("reload"); }
}
final class LauncherAppWidgetHost {
    final Launcher home;
    LauncherAppWidgetHost(Launcher home) { this.home=home; }
    int[] getAppWidgetIds() { return new int[]{700,701,702}; }
    void deleteAppWidgetId(int id) { home.events.add("widget"+id); }
}
final class LauncherSettings {
    static final class Favorites { static final int CONTAINER_DESKTOP=-100, ITEM_TYPE_APPWIDGET=4, ITEM_TYPE_FOLDER=2; }
}
final class FolderInfo extends ItemInfo { final ArrayList<ShortcutInfo> contents = new ArrayList<>(); }
final class ShortcutInfo extends ItemInfo {}
final class LauncherAppWidgetInfo extends ItemInfo { int appWidgetId; }
final class CellLayout extends View { final ViewGroup rows; CellLayout(ViewGroup rows) {this.rows=rows;}
    ViewGroup getShortcutsAndWidgets() { return rows; } }
final class Workspace extends ViewGroup {
    final Launcher home;
    final ViewGroup rows=new ViewGroup();
    final CellLayout page=new CellLayout(rows);
    CellLayout current=page;
    boolean overview = true, switching, paging, reordering, revealTravel;
    java.util.function.BooleanSupplier revealOwner;
    Workspace(Launcher home) { this.home=home; page.parent=this; }
    boolean isInOverviewMode() { return overview; }
    boolean isSwitchingState() { return switching; }
    int getNextPage() { return 1; }
    int getCurrentPage() { return paging ? 0 : 1; }
    boolean isPageInTransition() { return paging; }
    boolean isReordering(boolean touchOnly) { return reordering; }
    long getScreenIdForPageIndex(int page) { return home.screen; }
    CellLayout getScreenWithId(long id) { return id==2 ? current : null; }
    void add(long id) { ShortcutInfo item=new ShortcutInfo(); item.id=id; add(item); }
    void add(ItemInfo item) {
        rows.addView(new View(item));
        LauncherModel.sBgDataModel.itemsIdMap.add(item);
    }
    void applyCommittedPageRemoval(long removed,long reveal,java.util.function.BooleanSupplier travel) {
        revealOwner = travel;
        revealTravel = travel != null && travel.getAsBoolean();
        if (removed != 2 || reveal != 3) throw new AssertionError("neighbor from store changed");
        current.detach();
        current = null;
        home.events.add("reveal");
    }
}
final class LauncherProvider {
    static final String AUTHORITY="synthetic";
    final Helper mOpenHelper;
    LauncherProvider(Launcher owner) { mOpenHelper=new Helper(owner); }
    void createDbIfNotExists() {}
    static final class Helper {
        final Launcher owner;
        Helper(Launcher owner) { this.owner=owner; }
        SQLiteDatabase getWritableDatabase() { return new SQLiteDatabase(owner); }
    }
}
// Disposable SQL peer. The file-backed store suite owns real transaction and row semantics.
final class CompanionPageTopologyStore {
    final Launcher owner;
    CompanionPageTopologyStore(SQLiteDatabase db) { owner = db.owner; }
    boolean canRemoveInCallerTransaction(CompanionPageTopology.Snapshot expected, long target) {
        return expected != null && expected == owner.authorizedTopology && target != expected.defaultHome;
    }
    void recordOrdinaryRemovalInCallerTransaction(CompanionPageTopology.Snapshot expected, List<Long> removed) {
        if (!canRemoveInCallerTransaction(expected, removed.get(0))) throw new AssertionError("unauthorized write");
    }
}
final class CompanionTopologyActivation { static boolean ENABLED; }
final class WorkspacePageRemovalStore {
    interface Fence {
        boolean permit(long screen);
        long reveal(long candidate, List<Long> order);
        void beforeCommit(List<Long> removed);
        Fence LEGACY = new Fence() {
            public boolean permit(long screen) { return true; }
            public long reveal(long candidate, List<Long> order) { return candidate; }
            public void beforeCommit(List<Long> removed) {}
        };
    }
    final Launcher owner;
    final Fence fence;
    WorkspacePageRemovalStore(SQLiteDatabase db, Fence fence) { owner = db.owner; this.fence = fence; }
    Outcome remove(long screen,long selected,Map<Long,Row> expected) {
        owner.events.add("store");
        owner.selectedByStore = selected;
        if (owner.storeResult == null || !fence.permit(screen)) return null;
        fence.beforeCommit(java.util.Collections.singletonList(screen));
        return new Outcome(fence.reveal(owner.storeResult.revealScreen, owner.storeResult.previousOrder),
                owner.storeResult.widgets);
    }
    static final class Row {
        final long id,container;
        final int type,widget;
        Row(long id,long container,int type,int widget) {
            this.id=id; this.container=container; this.type=type; this.widget=widget;
        }
        @Override public int hashCode() { return Objects.hash(id,container,type,widget); }
        @Override public boolean equals(Object other) {
            if (!(other instanceof Row)) return false;
            Row x=(Row)other;
            return x.id==id && x.container==container && x.type==type && x.widget==widget;
        }
    }
    static final class Outcome {
        final long revealScreen; final List<Integer> widgets;
        final List<Long> previousOrder = java.util.Arrays.asList(0L,2L,3L);
        Outcome(long revealScreen,List<Integer> widgets) { this.revealScreen=revealScreen; this.widgets=widgets; }
    }
}
''',
    "com/android/launcher3/ItemInfo.java": r'''package com.android.launcher3;
public class ItemInfo {
    public long id,container=-100,screenId=2;
    public int itemType;
}
''',
    "com/android/launcher3/model/BgDataModel.java": r'''package com.android.launcher3.model;
import android.content.Context;
import com.android.launcher3.ItemInfo;
import java.util.ArrayList;
import java.util.List;
public final class BgDataModel {
    public final List<Long> workspaceScreens = new ArrayList<>();
    public final List<ItemInfo> itemsIdMap = new ArrayList<>();
    public final List<Long> removed = new ArrayList<>();
    public void removeItem(Context context,List<ItemInfo> items) {
        for (ItemInfo item : items) {
            removed.add(item.id);
            itemsIdMap.remove(item);
        }
    }
}
''',
}


class WorkspaceRemovalUiControls(unittest.TestCase):
    def test_native_neighbor_waits_for_fresh_layout_and_checks_geometry(self):
        probe = r"""package com.android.launcher3;
import java.util.*;
import java.util.function.BooleanSupplier;
final class NativeProbe {
    static final class CellLayout {
        final NativeProbe owner;
        boolean attached = true, laidOut = true;
        CellLayout(NativeProbe owner) { this.owner = owner; }
        Object getParent() { return attached ? owner : null; }
        boolean isAttachedToWindow() { return attached; }
        boolean isLaidOut() { return laidOut; }
    }
    static final class Home {
        int updates;
        void updateOverviewHomePage() { updates++; }
    }
    static final class WorkspaceScrollSettings {
        static WorkspaceScrollSettings read(NativeProbe owner) {
            WorkspaceScrollSettings settings = new WorkspaceScrollSettings();
            settings.effect = owner.effect;
            return settings;
        }
        WorkspaceMotion.Effect effect;
    }
    final Home mLauncher = new Home();
    final ArrayList<Long> mScreenOrder = new ArrayList<>();
    final ArrayList<CellLayout> children = new ArrayList<>();
    final Map<Long, CellLayout> mWorkspaceScreens = new HashMap<>();
    WorkspaceMotion.Effect effect = WorkspaceMotion.Effect.CLASSIC;
    Runnable mCommittedRemovalReveal;
    boolean overview = true, mIsSwitchingState, touching, visit = true;
    long active;
    int[] offsets;
    int scroll, snapDuration, nativeRequests;
    NativeProbe(long active, int[] offsets, int origin) {
        this.active = active; this.offsets = offsets; scroll = origin;
        for (long id : new long[]{0, 2, 3, -1}) {
            CellLayout child = new CellLayout(this);
            children.add(child);
            mWorkspaceScreens.put(id, child);
            mScreenOrder.add(id);
        }
    }
    int getCurrentPage() { return mScreenOrder.indexOf(active); }
    int getNextPage() { return getCurrentPage(); }
    long getScreenIdForPageIndex(int i) { return mScreenOrder.get(i); }
    void removeView(CellLayout page) { children.remove(page); page.attached = false; }
    int getPageIndexForScreenId(long id) { return mScreenOrder.indexOf(id); }
    int getDefaultPage() { return 0; }
    CellLayout getChildAt(int i) { return children.get(i); }
    boolean isInOverviewMode() { return overview; }
    boolean isTouchActive() { return touching; }
    int getUnboundedScrollX() { return scroll; }
    NativeProbe getContext() { return this; }
    void selectRemovalNeighborForLayout(int next) { active = mScreenOrder.get(next); }
    void setCurrentPage(int next) { active = mScreenOrder.get(next); scroll = offsets[next]; }
    void snapToRemovalNeighborAfterLayout(int next, int origin, int duration, BooleanSupplier owns) {
        if (!owns.getAsBoolean()) throw new AssertionError("stale caller");
        nativeRequests++;
        if (origin != offsets[next]) snapDuration = duration;
        scroll = offsets[next];
    }
    $NATIVE
    void layout(int[] fresh) {
        offsets = fresh;
        scroll = offsets[getCurrentPage()];  // Pinned pager updates the selected page after child count changes.
        finishCommittedRemovalLayout(true);
    }
    void require(long expected, int x, int duration, int requests) {
        if (active != expected || scroll != x || snapDuration != duration || nativeRequests != requests
                || mWorkspaceScreens.containsKey(3L) || mLauncher.updates != 1)
            throw new AssertionError("page=" + active + " x=" + scroll + " duration=" + snapDuration);
    }
    public static void main(String[] ignored) {
        NativeProbe rtl = new NativeProbe(3, new int[]{600, 400, 200, 0}, 200);
        rtl.applyCommittedPageRemoval(3, 2, () -> rtl.visit);
        rtl.require(2, 200, 0, 0);  // Old page 2 offset 400 must never start an animation.
        rtl.layout(new int[]{400, 200, 0});
        rtl.require(2, 200, 0, 1);  // Correct identity, no displacement at its fresh RTL offset.
        int[] durations = {750, 400, 750, 300, 750, 750, 330};
        for (int i = 0; i < durations.length; i++) {
            for (boolean rightToLeft : new boolean[]{false, true}) {
                int[] old = rightToLeft ? new int[]{600, 400, 200, 0} : new int[]{0, 200, 400, 600};
                int[] fresh = rightToLeft ? new int[]{400, 200, 0} : new int[]{0, 200, 400};
                NativeProbe page = new NativeProbe(3, old, 250);
                page.effect = WorkspaceMotion.Effect.values()[i];
                page.applyCommittedPageRemoval(3, 2, () -> page.visit);
                page.require(2, 250, 0, 0);
                page.layout(fresh);
                page.require(2, 200, durations[i], 1);
                page.layout(fresh);
                page.require(2, 200, durations[i], 1); // One layout callback, not a continuing listener.
            }
        }
        for (String loss : new String[]{"visit", "rebind", "touch", "switch", "coverage", "page"}) {
            NativeProbe page = new NativeProbe(3, new int[]{600, 400, 200, 0}, 250);
            page.applyCommittedPageRemoval(3, 2, () -> page.visit);
            if (loss.equals("visit")) page.visit = false;
            if (loss.equals("rebind")) page.mWorkspaceScreens.put(2L, new CellLayout(page));
            if (loss.equals("touch")) page.touching = true;
            if (loss.equals("switch")) page.mIsSwitchingState = true;
            if (loss.equals("coverage")) page.overview = false;
            if (loss.equals("page")) page.active = 0;
            page.layout(new int[]{400, 200, 0});
            if (loss.equals("page")) page.require(0, 400, 0, 0);
            else page.require(2, 200, 0, 0);
        }
        NativeProbe immediate = new NativeProbe(0, new int[]{0, 200, 400, 600}, 0);
        immediate.applyCommittedPageRemoval(3, 2, null);
        immediate.layout(new int[]{0, 200, 400});
        immediate.require(0, 0, 0, 0);
    }
}
"""
        self.run_native_probe(probe, ("void applyCommittedPageRemoval(", "private boolean ownsRemovalNeighbor(",
                                      "private void finishCommittedRemovalLayout("))

    def test_scoped_pager_preserves_logical_x_under_free_scroll_scale(self):
        probe = r"""package com.android.launcher3;
import java.util.function.BooleanSupplier;
final class NativeProbe {
    static final int TOUCH_STATE_REST = 0;
    static final class Scroller { boolean isFinished() { return true; } }
    final Scroller mScroller = new Scroller();
    BooleanSupplier mCommittedRemovalScrollOwner;
    boolean mFreeScroll = true, paging, visit = true;
    int mFreeScrollMinScrollX = 0, mFreeScrollMaxScrollX = 500, mMaxScrollX = 500;
    int mTouchState, viewport = 300, expected = 1, target = 300, requests, end;
    boolean retired, immediate;
    float scale = .7f;
    int getChildCount() { return 3; }
    int validateNewPage(int page) { return page; }
    int getScrollForPage(int page) { return target; }
    int getNextPage() { return expected; }
    int getScrollY() { return 0; }
    float getScaleX() { return scale; }
    boolean isPageInTransition() { return paging; }
    void scrollTo(int x, int y) { viewport = x; }
    void forceFinishScroller(boolean reset) { retired = reset; mCommittedRemovalScrollOwner = null; }
    void updateCurrentPageScroll() { viewport = target; immediate = true; }
    void pageEndTransition() { end++; }
    void snapToPageInternal(int page,int delta,int duration,boolean skip,Object interpolation,BooleanSupplier owner) {
        if (page != 1 || duration != 750 || skip || interpolation != null || viewport + delta != target) {
            throw new AssertionError("Incorrect logical snap target");
        }
        mCommittedRemovalScrollOwner = owner;
        requests++;
        viewport = viewportScrollX(viewport + delta, scale, true);
    }
    $NATIVE
    static void require(boolean matched) { if (!matched) throw new AssertionError(); }
    public static void main(String[] ignored) {
        require(viewportScrollX(140, .7f, false) == 200); // Ordinary native fling unchanged.
        require(viewportScrollX(200, .7f, true) == 200);  // Prior unscaled snap yielded 285 here.
        for (int direction : new int[]{-1, 1}) {
            NativeProbe pager = new NativeProbe();
            pager.snapToRemovalNeighborAfterLayout(1, 300 + direction * 30, 750, () -> pager.visit);
            require(pager.requests == 1 && pager.viewport == 300 && pager.retainCommittedRemovalScroll());
            pager.visit = false;
            require(!pager.retainCommittedRemovalScroll() && pager.retired && pager.end == 1 && pager.immediate);
        }
        NativeProbe stale = new NativeProbe();
        stale.snapToRemovalNeighborAfterLayout(1, 270, 750, () -> true);
        stale.scale = .8f;
        require(!stale.retainCommittedRemovalScroll() && stale.retired);
        NativeProbe changed = new NativeProbe();
        changed.snapToRemovalNeighborAfterLayout(1, 270, 750, () -> true);
        changed.target = 290;
        require(!changed.retainCommittedRemovalScroll() && changed.viewport == 290);
        NativeProbe detached = new NativeProbe();
        detached.snapToRemovalNeighborAfterLayout(1, 270, 750, () -> true);
        detached.stopCommittedRemovalScroll();
        require(detached.retired && detached.viewport == 300 && detached.end == 1);
        detached.stopCommittedRemovalScroll();
        require(detached.end == 1);
        NativeProbe blocked = new NativeProbe();
        for (int origin : new int[]{300, -1, 501}) blocked.snapToRemovalNeighborAfterLayout(1, origin, 750, () -> true);
        blocked.paging = true;
        blocked.snapToRemovalNeighborAfterLayout(1, 270, 750, () -> true);
        blocked.paging = false;
        blocked.mTouchState = 1;
        blocked.snapToRemovalNeighborAfterLayout(1, 270, 750, () -> true);
        blocked.mTouchState = TOUCH_STATE_REST;
        blocked.scale = 0;
        blocked.snapToRemovalNeighborAfterLayout(1, 270, 750, () -> true);
        require(blocked.requests == 0 && blocked.viewport == 300);
    }
}
"""
        self.run_native_probe(probe, ("protected final void snapToRemovalNeighborAfterLayout(",
                                      "private boolean retainCommittedRemovalScroll(", "private static int viewportScrollX(",
                                      "protected final void stopCommittedRemovalScroll("))

    def run_native_probe(self, probe, declarations):
        java = shutil.which("java")
        if java is None and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Workspace native Overview controls NOT_RUN: install a JDK 17+")
        self.assertIsNotNone(java, "JDK required for native Overview controls")
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        methods = []
        for declaration in declarations:
            start = patch.index("+    " + declaration)
            end = patch.index("\n+    }", start) + len("\n+    }")
            methods.append("\n".join(line[1:] for line in patch[start:end].splitlines()))
        with tempfile.TemporaryDirectory(prefix="workspace-neighbor-") as tmp:
            work = Path(tmp)
            fake_pages = work / "HomePages.java"
            fake_pages.write_text("package org.mimikko.launcher.companion; "
                                  "public final class HomePages { public static final long COMPANION=0; }\n")
            native = work / "NativeProbe.java"
            native.write_text(probe.replace("$NATIVE", "\n".join(methods)))
            motion = (ROOT / CONTROLLER).with_name("WorkspaceMotion.java")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            str(motion), str(fake_pages), str(native)], check=True, timeout=30)
            subprocess.run([java, "-cp", tmp, "com.android.launcher3.NativeProbe"],
                           check=True, timeout=30)

    def test_empty_confirm_cancel_stale_and_post_commit_publication(self):
        java = shutil.which("java")
        if java is None and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Workspace Overview controls NOT_RUN: install a JDK 17+")
        self.assertIsNotNone(java, "JDK required for the workspace Overview controls")
        with tempfile.TemporaryDirectory(prefix="workspace-removal-ui-") as tmp:
            work = Path(tmp)
            sources = dict(DOUBLES)
            sources[PACKAGE + "WorkspacePageRemoval.java"] = (ROOT / CONTROLLER).read_text(
                encoding="utf-8")
            sources[PACKAGE + "WorkspaceRemovalModel.java"] = (
                ROOT / CONTROLLER).with_name("WorkspaceRemovalModel.java").read_text(encoding="utf-8")
            sources[PACKAGE + "WorkspaceOrderProjection.java"] = (
                ROOT / CONTROLLER).with_name("WorkspaceOrderProjection.java").read_text(encoding="utf-8")
            package_dir = (ROOT / CONTROLLER).parent
            sources[PACKAGE + "CompanionPageTopology.java"] = (
                package_dir / "CompanionPageTopology.java").read_text(encoding="utf-8")
            runtime = (package_dir / "CompanionTopologyRuntime.java").read_text(encoding="utf-8")
            start = runtime.index("    static WorkspacePageRemovalStore.Fence removalFence(")
            end = runtime.index("\n    }", start) + len("\n    }")
            sources[PACKAGE + "CompanionTopologyRuntime.java"] = r'''package com.android.launcher3;
import android.database.sqlite.SQLiteDatabase;
import java.util.List;
final class CompanionTopologyRuntime {
    static final class Binding {
        final CompanionPageTopology.Snapshot snapshot;
        private boolean active = true;
        Binding(CompanionPageTopology.Snapshot snapshot) { this.snapshot = snapshot; }
        boolean active() { return active; }
        void retire() { active = false; }
        long defaultHome() { return snapshot.defaultHome; }
    }
''' + runtime[start:end] + "\n}\n"
            sources[PACKAGE + "WorkspacePageRemovalUiProbe.java"] = (ROOT / PROBE).read_text(
                encoding="utf-8")
            for name, content in sources.items():
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(content, encoding="utf-8")
            (work / "classes").mkdir()
            compile_result = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                 "-Xlint:all,-options,-auxiliaryclass", "-Werror", "-d", "classes",
                 *(str(p) for p in sorted(work.rglob("*.java")))],
                cwd=work, capture_output=True, text=True, timeout=30)
            self.assertEqual(compile_result.returncode, 0, compile_result.stderr)
            for scenario in ("owned-prompt", "ordinary", "pause-before-worker", "resume-before-outcome", "typed-owner"):
                with self.subTest(scenario=scenario):
                    completed = subprocess.run(
                        [java, "-cp", "classes", "com.android.launcher3.WorkspacePageRemovalUiProbe",
                         scenario], cwd=work, capture_output=True, text=True, timeout=30)
                    self.assertEqual(completed.returncode, 0, completed.stderr)
                    self.assertEqual(completed.stdout.strip(), "workspace page UI controls PASS")
