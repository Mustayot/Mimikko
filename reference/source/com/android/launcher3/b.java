package com.android.launcher3;

import android.content.ComponentName;
import android.content.Context;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import com.android.launcher3.compat.m;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* compiled from: AllAppsList.java */
/* loaded from: classes.dex */
public class b {
    private static final String TAG = "AllAppsList";
    public static final int pf = 42;
    public final ArrayList<e> pg = new ArrayList<>(42);
    public ArrayList<e> ph = new ArrayList<>(42);
    public ArrayList<e> pi = new ArrayList<>();
    public ArrayList<e> pj = new ArrayList<>();
    protected t pk;
    private d pl;

    public b(t tVar, d dVar) {
        this.pk = tVar;
        this.pl = dVar;
    }

    public void a(e eVar, com.android.launcher3.compat.f fVar) {
        if (this.pl.a(eVar.componentName) && a(eVar.componentName, eVar.yl) == null) {
            this.pk.a((ab) eVar, fVar, false);
            this.pg.add(eVar);
            this.ph.add(eVar);
        }
    }

    public void a(Context context, m.a aVar) {
        if (com.android.launcher3.compat.i.an(context).getApplicationInfo(aVar.packageName, 0, Process.myUserHandle()) == null) {
            az azVar = new az(aVar);
            this.pk.a(azVar, azVar.zj);
            this.pg.add(azVar);
            this.ph.add(azVar);
        }
    }

    public void a(e eVar) {
        this.pg.remove(eVar);
    }

    public void clear() {
        this.pg.clear();
        this.ph.clear();
        this.pi.clear();
        this.pj.clear();
    }

    public int size() {
        return this.pg.size();
    }

    public e K(int i) {
        return this.pg.get(i);
    }

    public void a(Context context, String str, UserHandle userHandle) {
        for (com.android.launcher3.compat.f fVar : com.android.launcher3.compat.i.an(context).getActivityList(str, userHandle)) {
            a(new e(context, fVar, userHandle), fVar);
        }
    }

    public void a(String str, UserHandle userHandle) {
        ArrayList<e> arrayList = this.pg;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            e eVar = arrayList.get(size);
            if (eVar.yl.equals(userHandle) && str.equals(eVar.componentName.getPackageName())) {
                this.pi.add(eVar);
                arrayList.remove(size);
            }
        }
    }

    public void a(com.android.launcher3.util.k kVar, com.android.launcher3.util.e eVar) {
        ArrayList<e> arrayList = this.pg;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            e eVar2 = arrayList.get(size);
            if (kVar.a(eVar2, eVar2.componentName)) {
                eVar2.pt = eVar.bB(eVar2.pt);
                this.pj.add(eVar2);
            }
        }
    }

    public void a(HashSet<String> hashSet, UserHandle userHandle, ArrayList<e> arrayList) {
        Iterator<e> it = this.pg.iterator();
        while (it.hasNext()) {
            e next = it.next();
            if (next.yl.equals(userHandle) && hashSet.contains(next.componentName.getPackageName())) {
                this.pk.c(next);
                arrayList.add(next);
            }
        }
    }

    public void b(Context context, String str, UserHandle userHandle) {
        List<com.android.launcher3.compat.f> activityList = com.android.launcher3.compat.i.an(context).getActivityList(str, userHandle);
        if (activityList.size() > 0) {
            for (int size = this.pg.size() - 1; size >= 0; size--) {
                e eVar = this.pg.get(size);
                if (userHandle.equals(eVar.yl) && str.equals(eVar.componentName.getPackageName()) && !a(activityList, eVar.componentName)) {
                    Log.w(TAG, "Shortcut will be removed due to app component name change.");
                    this.pi.add(eVar);
                    this.pg.remove(size);
                }
            }
            for (com.android.launcher3.compat.f fVar : activityList) {
                e a = a(fVar.getComponentName(), userHandle);
                if (a == null) {
                    a(new e(context, fVar, userHandle), fVar);
                } else {
                    this.pk.a((ab) a, fVar, true);
                    this.pj.add(a);
                }
            }
            return;
        }
        for (int size2 = this.pg.size() - 1; size2 >= 0; size2--) {
            e eVar2 = this.pg.get(size2);
            if (userHandle.equals(eVar2.yl) && str.equals(eVar2.componentName.getPackageName())) {
                this.pi.add(eVar2);
                this.pk.b(eVar2.componentName, userHandle);
                this.pg.remove(size2);
            }
        }
    }

    private static boolean a(List<com.android.launcher3.compat.f> list, ComponentName componentName) {
        Iterator<com.android.launcher3.compat.f> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().getComponentName().equals(componentName)) {
                return true;
            }
        }
        return false;
    }

    @Nullable
    private e a(@NonNull ComponentName componentName, @NonNull UserHandle userHandle) {
        Iterator<e> it = this.pg.iterator();
        while (it.hasNext()) {
            e next = it.next();
            if (componentName.equals(next.componentName) && userHandle.equals(next.yl)) {
                return next;
            }
        }
        return null;
    }
}
