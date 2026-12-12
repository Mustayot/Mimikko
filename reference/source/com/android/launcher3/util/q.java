package com.android.launcher3.util;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.LauncherActivityInfo;
import android.os.Handler;
import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.InstallShortcutReceiver;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.SessionCommitReceiver;
import com.android.launcher3.ap;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* compiled from: ManagedProfileHeuristic.java */
/* loaded from: classes.dex */
public class q {
    private static final String amJ = "user_folder_";
    private static final long amK = 28800000;

    public static void a(final Context context, List<com.android.launcher3.compat.f> list, UserHandle userHandle) {
        if (Process.myUserHandle().equals(userHandle)) {
            return;
        }
        a aVar = new a(context, userHandle, null);
        if (aVar.amQ) {
            return;
        }
        if (bf.Jq && !SessionCommitReceiver.ab(context)) {
            aVar.amP.edit().putLong(aVar.amO, -1L).apply();
            return;
        }
        InstallShortcutReceiver.W(4);
        for (com.android.launcher3.compat.f fVar : list) {
            if (fVar.getFirstInstallTime() < aVar.amN) {
                InstallShortcutReceiver.b(fVar, context);
            }
        }
        new Handler(LauncherModel.lf()).post(new Runnable() { // from class: com.android.launcher3.util.q.1
            @Override // java.lang.Runnable
            public void run() {
                InstallShortcutReceiver.a(4, context);
            }
        });
    }

    /* compiled from: ManagedProfileHeuristic.java */
    public static class a {
        final ArrayList<bb> amL = new ArrayList<>();
        final long amM;
        final long amN;
        final String amO;
        final SharedPreferences amP;
        final boolean amQ;
        final com.android.launcher3.q amR;
        boolean amS;
        final UserHandle yl;

        public a(Context context, UserHandle userHandle, com.android.launcher3.model.c cVar) {
            this.yl = userHandle;
            com.android.launcher3.compat.s ap = com.android.launcher3.compat.s.ap(context);
            this.amM = ap.getSerialNumberForUser(userHandle);
            this.amN = ap.getUserCreationTime(userHandle) + q.amK;
            this.amO = q.amJ + this.amM;
            this.amP = q.aR(context);
            this.amQ = this.amP.contains(this.amO);
            if (cVar != null) {
                if (this.amQ) {
                    this.amR = cVar.acW.get(this.amP.getLong(this.amO, -1L));
                    return;
                }
                this.amR = new com.android.launcher3.q();
                this.amR.title = context.getText(ba.q.work_folder_name);
                this.amR.a(2, true, (com.android.launcher3.model.j) null);
                this.amS = true;
                return;
            }
            this.amR = null;
        }

        public com.android.launcher3.aa a(bb bbVar, LauncherActivityInfo launcherActivityInfo) {
            if (launcherActivityInfo.getFirstInstallTime() >= this.amN) {
                return bbVar;
            }
            if (this.amQ) {
                if (this.amR == null) {
                    return bbVar;
                }
                this.amL.add(bbVar);
                return null;
            }
            this.amL.add(bbVar);
            this.amR.b(bbVar, false);
            if (!this.amS) {
                return null;
            }
            this.amS = false;
            return this.amR;
        }

        public void a(com.android.launcher3.model.j jVar) {
            if (this.amR == null) {
                return;
            }
            int size = this.amQ ? this.amR.wW.size() : 0;
            Iterator<bb> it = this.amL.iterator();
            while (it.hasNext()) {
                bb next = it.next();
                next.zh = size;
                jVar.d(next, this.amR.id, 0L, 0, 0);
                size++;
            }
            if (this.amQ) {
                new ap().execute(new Runnable() { // from class: com.android.launcher3.util.q.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        a.this.amR.iw();
                        Iterator<bb> it2 = a.this.amL.iterator();
                        while (it2.hasNext()) {
                            a.this.amR.b(it2.next(), false);
                        }
                    }
                });
            } else {
                this.amP.edit().putLong(this.amO, this.amR.id).apply();
            }
        }
    }

    public static void a(List<UserHandle> list, Context context) {
        com.android.launcher3.compat.s ap = com.android.launcher3.compat.s.ap(context);
        HashSet hashSet = new HashSet();
        Iterator<UserHandle> it = list.iterator();
        while (it.hasNext()) {
            hashSet.add(amJ + ap.getSerialNumberForUser(it.next()));
        }
        SharedPreferences aR = aR(context);
        SharedPreferences.Editor edit = aR.edit();
        for (String str : aR.getAll().keySet()) {
            if (!hashSet.contains(str)) {
                edit.remove(str);
            }
        }
        edit.apply();
    }

    public static void aQ(Context context) {
        com.android.launcher3.compat.s ap = com.android.launcher3.compat.s.ap(context);
        UserHandle myUserHandle = Process.myUserHandle();
        SharedPreferences sharedPreferences = null;
        for (UserHandle userHandle : ap.getUserProfiles()) {
            if (!myUserHandle.equals(userHandle)) {
                if (sharedPreferences == null) {
                    sharedPreferences = aR(context);
                }
                String str = amJ + ap.getSerialNumberForUser(userHandle);
                if (!sharedPreferences.contains(str)) {
                    sharedPreferences.edit().putLong(str, -1L).apply();
                }
            }
        }
    }

    public static SharedPreferences aR(Context context) {
        return context.getSharedPreferences(com.android.launcher3.ai.Cy, 0);
    }
}
