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
public class AnimatorListenerAdapter {
    public void onAnimationEnd(Animator a) {}
    public void onAnimationCancel(Animator a) {}
}
''',
    "android/animation/ValueAnimator.java": r'''package android.animation;
public final class ValueAnimator extends Animator {
    public interface AnimatorUpdateListener { void onAnimationUpdate(ValueAnimator a); }
    public static ValueAnimator last;
    public static boolean failStart;
    public long duration;
    private Float value;
    private AnimatorUpdateListener update, savedUpdate;
    private AnimatorListenerAdapter listener, savedListener;
    public static ValueAnimator ofFloat(float... values) {
        ValueAnimator a=new ValueAnimator();
        a.value=values[0];
        return a;
    }
    public ValueAnimator setDuration(long ms) { duration=ms; return this; }
    public Object getAnimatedValue() { return value; }
    public void addUpdateListener(AnimatorUpdateListener l) { update=l; savedUpdate=l; }
    public void addListener(AnimatorListenerAdapter l) { listener=l; savedListener=l; }
    public void removeAllUpdateListeners() { update=null; }
    public void removeAllListeners() { listener=null; }
    public void start() {
        if (failStart) throw new IllegalStateException("animation unavailable");
        last=this;
    }
    public void cancel() {
        AnimatorListenerAdapter old=listener;
        if (old != null) { old.onAnimationCancel(this); old.onAnimationEnd(this); }
    }
    public void frame(float fraction) {
        value=fraction;
        if (update != null) update.onAnimationUpdate(this);
    }
    public void end() { if (listener != null) listener.onAnimationEnd(this); }
    public void late() {
        if (savedUpdate != null) { value=.9f; savedUpdate.onAnimationUpdate(this); }
        if (savedListener != null) savedListener.onAnimationEnd(this);
    }
}
''',
    "android/os/Looper.java": r'''package android.os;
public final class Looper { public static Looper getMainLooper() { return new Looper(); } }
''',
    "android/app/AlertDialog.java": r'''package android.app;
import android.content.DialogInterface;
public final class AlertDialog implements DialogInterface {
    public static AlertDialog last;
    public static class Builder {
        final AlertDialog dialog = new AlertDialog();
        public Builder(Object owner) {}
        public Builder setTitle(int title) { return this; }
        public Builder setMessage(int text) { return this; }
        public Builder setNegativeButton(int text, OnClickListener listener) { return this; }
        public Builder setPositiveButton(int text, OnClickListener listener) { dialog.confirm = listener; return this; }
        public AlertDialog create() { return dialog; }
    }
    private OnDismissListener dismiss;
    private OnClickListener confirm;
    public void setOnDismissListener(OnDismissListener l) { dismiss=l; }
    public void show() { last=this; }
    public void dismiss() { if (dismiss != null) dismiss.onDismiss(this); }
    public void confirm() { confirm.onClick(this,0); dismiss(); }
}
''',
    "android/content/DialogInterface.java": r'''package android.content;
public interface DialogInterface {
    interface OnClickListener { void onClick(DialogInterface d, int which); }
    interface OnDismissListener { void onDismiss(DialogInterface d); }
}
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
    "android/os/Handler.java": r'''package android.os;
public final class Handler {
    public static Runnable queue;
    public static Runnable delayed;
    public Handler(Object looper) {}
    public boolean post(Runnable r) { queue=r; return true; }
    public boolean postDelayed(Runnable r,long timeout) { delayed=r; return true; }
    public void removeCallbacks(Runnable r) { if (r==delayed) delayed=null; }
    public static void drain() { Runnable r=queue; queue=null; r.run(); }
    public static void expire() { Runnable r=delayed; delayed=null; r.run(); }
}
''',
    "android/util/Log.java": r'''package android.util;
public final class Log { public static int w(String a,String b) { return 0; } }
''',
    "android/view/View.java": r'''package android.view;
public class View {
    Object tag;
    public View() {}
    public View(Object tag) { this.tag=tag; }
    public Object getTag() { return tag; }
    public interface OnAttachStateChangeListener {
        void onViewAttachedToWindow(View v);
        void onViewDetachedFromWindow(View v);
    }
    private OnAttachStateChangeListener listener;
    private float alpha=1f;
    private boolean attached=true;
    public void addOnAttachStateChangeListener(OnAttachStateChangeListener l) { listener=l; }
    public void removeOnAttachStateChangeListener(OnAttachStateChangeListener l) {
        if (listener==l) listener=null;
    }
    public void detach() {
        attached=false;
        if (listener!=null) listener.onViewDetachedFromWindow(this);
    }
    public boolean isAttachedToWindow() { return attached; }
    public boolean isShown() { return attached; }
    public float getAlpha() { return alpha; }
    public void setAlpha(float value) { alpha=value; }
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
import java.util.ArrayList;
public final class Launcher extends Context implements LauncherModel.Callbacks {
    final ArrayList<String> events=new ArrayList<>();
    final Workspace workspace=new Workspace(this);
    final LauncherModel model=new LauncherModel(this);
    WorkspacePageRemovalStore.Outcome storeResult;
    long screen=2;
    boolean focused=true;
    public boolean hasWindowFocus() { return focused; }
    public long removableOverviewPage() { return screen > 1 && !WorkspacePageRemoval.pending() ? screen : -1; }
    public Workspace getWorkspace() { return workspace; }
    public LauncherModel getModel() { return model; }
    public Object getSharedPrefs() { return null; }
    public Context getApplicationContext() { return this; }
    public ContentResolver getContentResolver() { return name->new ContentProviderClient(new LauncherProvider(this)); }
    public void runOnUiThread(Runnable r) { r.run(); }
    public LauncherAppWidgetHost getAppWidgetHost() { return new LauncherAppWidgetHost(this); }
    public boolean isDestroyed() { return false; }
    public boolean isFinishing() { return false; }
    public boolean isWorkspaceLoading() { return false; }
    public void updateOverviewHomePage() {}
}
''',
    "com/android/launcher3/Models.java": r'''package com.android.launcher3;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
final class LauncherModel {
    interface Callbacks {}
    final Launcher home;
    Callbacks callback;
    LauncherModel(Launcher home) { this.home=home; this.callback=home; }
    static Object getWorkerLooper() { return null; }
    Callbacks getCallback() { return callback; }
    void forceReload() { home.events.add("reload"); }
}
final class LauncherAppWidgetHost {
    final Launcher home;
    LauncherAppWidgetHost(Launcher home) { this.home=home; }
    int[] getAppWidgetIds() { return new int[]{700,701,702}; }
    void deleteAppWidgetId(int id) { home.events.add("widget"+id); }
}
final class LauncherSettings {
    static final class Favorites { static final int CONTAINER_DESKTOP=-100, ITEM_TYPE_APPWIDGET=4; }
}
class ItemInfo {
    long id,container=-100,screenId=2;
    int itemType;
}
final class FolderInfo extends ItemInfo { final ArrayList<ShortcutInfo> contents = new ArrayList<>(); }
final class ShortcutInfo extends ItemInfo {}
final class LauncherAppWidgetInfo extends ItemInfo { int appWidgetId; }
final class CellLayout extends View {
    final ViewGroup rows;
    private float backgroundAlpha=1f;
    CellLayout(ViewGroup rows) { this.rows=rows; }
    public ViewGroup getShortcutsAndWidgets() { return rows; }
    public float getBackgroundAlpha() { return backgroundAlpha; }
    public void setBackgroundAlpha(float alpha) { backgroundAlpha=alpha; }
}
final class Workspace {
    final Launcher home;
    final ViewGroup rows=new ViewGroup();
    CellLayout page=new CellLayout(rows);
    boolean overview=true;
    Workspace(Launcher home) { this.home=home; }
    boolean isInOverviewMode() { return overview; }
    boolean isSwitchingState() { return false; }
    boolean isPageInTransition() { return false; }
    boolean isReordering(boolean test) { return false; }
    boolean isTouchActive() { return false; }
    int getNextPage() { return 0; }
    long getScreenIdForPageIndex(int at) { return home.screen; }
    CellLayout getScreenWithId(long id) { return id==2 ? page : null; }
    void add(long id) { ItemInfo item=new ItemInfo(); item.id=id; rows.addView(new View(item)); }
    void applyCommittedPageRemoval(long removed,long reveal) { home.events.add("reveal"); }
}
final class LauncherProvider {
    static final String AUTHORITY="synthetic";
    final Helper mOpenHelper;
    LauncherProvider(Launcher owner) { mOpenHelper=new Helper(owner); }
    void createDbIfNotExists() {}
    static final class Helper {
        final Launcher owner;
        Helper(Launcher owner) { this.owner=owner; }
        Launcher getWritableDatabase() { return owner; }
    }
}
final class WorkspacePageRemovalStore {
    final Launcher owner;
    WorkspacePageRemovalStore(Launcher owner) { this.owner=owner; }
    Outcome remove(long screen,long selected,Map<Long,Row> expected) { owner.events.add("store"); return owner.storeResult; }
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
        Outcome(long revealScreen,List<Integer> widgets) { this.revealScreen=revealScreen; this.widgets=widgets; }
    }
}
''',
}


class WorkspaceRemovalUiControls(unittest.TestCase):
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
            completed = subprocess.run(
                [java, "-cp", "classes", "com.android.launcher3.WorkspacePageRemovalUiProbe"],
                cwd=work, capture_output=True, text=True, timeout=30)
            self.assertEqual(completed.returncode, 0, completed.stderr)
            self.assertEqual(completed.stdout.strip(), "workspace page UI controls PASS")
