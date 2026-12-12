package com.android.launcher3.util;

import android.view.View;
import android.view.ViewTreeObserver;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.Executor;

/* compiled from: ViewOnDrawExecutor.java */
/* loaded from: classes.dex */
public class ah implements View.OnAttachStateChangeListener, ViewTreeObserver.OnDrawListener, Runnable, Executor {
    private View anJ;
    private boolean anK;
    private boolean anL;
    private boolean anM;
    private boolean anN;
    private final Executor mExecutor;
    private final ArrayList<Runnable> mTasks = new ArrayList<>();
    private Launcher pD;

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
    }

    public ah(Executor executor) {
        this.mExecutor = executor;
    }

    public void j(Launcher launcher) {
        this.pD = launcher;
        this.anJ = launcher.jt();
        if (this.anJ == null) {
            return;
        }
        this.anJ.addOnAttachStateChangeListener(this);
        te();
    }

    private void te() {
        if (this.anK) {
            return;
        }
        this.anJ.getViewTreeObserver().addOnDrawListener(this);
    }

    @Override // java.util.concurrent.Executor
    public void execute(Runnable runnable) {
        this.mTasks.add(runnable);
        LauncherModel.ae(10);
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(View view) {
        te();
    }

    @Override // android.view.ViewTreeObserver.OnDrawListener
    public void onDraw() {
        this.anN = true;
        this.anJ.post(this);
    }

    public boolean tf() {
        return (this.anL || this.anK) ? false : true;
    }

    public void tg() {
        this.anM = true;
        if (this.anJ != null) {
            this.anJ.post(this);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.anM && this.anN && !this.anK) {
            this.anL = true;
            Iterator<Runnable> it = this.mTasks.iterator();
            while (it.hasNext()) {
                this.mExecutor.execute(it.next());
            }
            th();
        }
    }

    public void th() {
        this.mTasks.clear();
        this.anK = true;
        this.anL = false;
        if (this.anJ != null) {
            this.anJ.getViewTreeObserver().removeOnDrawListener(this);
            this.anJ.removeOnAttachStateChangeListener(this);
        }
        if (this.pD != null) {
            this.pD.b(this);
        }
        LauncherModel.ae(0);
    }
}
