package com.android.launcher3.model;

import android.os.UserHandle;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.ad;
import com.android.launcher3.bb;
import com.android.launcher3.util.r;
import java.util.ArrayList;
import java.util.concurrent.Executor;

/* compiled from: BaseModelUpdateTask.java */
/* loaded from: classes.dex */
public abstract class b implements LauncherModel.d {
    private static final String TAG = "BaseModelUpdateTask";
    private static final boolean acI = false;
    private LauncherModel Al;
    private ad CG;
    private c acJ;
    private com.android.launcher3.b acK;
    protected Executor acL;

    public abstract void a(ad adVar, c cVar, com.android.launcher3.b bVar);

    @Override // com.android.launcher3.LauncherModel.d
    public void a(ad adVar, LauncherModel launcherModel, c cVar, com.android.launcher3.b bVar, Executor executor) {
        this.CG = adVar;
        this.Al = launcherModel;
        this.acJ = cVar;
        this.acK = bVar;
        this.acL = executor;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.Al.kX()) {
            a(this.CG, this.acJ, this.acK);
        }
    }

    public final void a(final LauncherModel.a aVar) {
        final LauncherModel.b le = this.Al.le();
        this.acL.execute(new Runnable() { // from class: com.android.launcher3.model.b.1
            @Override // java.lang.Runnable
            public void run() {
                LauncherModel.b le2 = b.this.Al.le();
                if (le != le2 || le2 == null) {
                    return;
                }
                aVar.execute(le);
            }
        });
    }

    public j jz() {
        return this.Al.ak(false);
    }

    public void b(final ArrayList<bb> arrayList, final UserHandle userHandle) {
        if (arrayList.isEmpty()) {
            return;
        }
        a(new LauncherModel.a() { // from class: com.android.launcher3.model.b.2
            @Override // com.android.launcher3.LauncherModel.a
            public void execute(LauncherModel.b bVar) {
                bVar.a(arrayList, userHandle);
            }
        });
    }

    public void a(c cVar) {
        final r<com.android.launcher3.util.b, String> clone = cVar.ada.clone();
        a(new LauncherModel.a() { // from class: com.android.launcher3.model.b.3
            @Override // com.android.launcher3.LauncherModel.a
            public void execute(LauncherModel.b bVar) {
                bVar.a(clone);
            }
        });
    }

    public void b(c cVar) {
        final r<l, p> rH = cVar.adb.rH();
        a(new LauncherModel.a() { // from class: com.android.launcher3.model.b.4
            @Override // com.android.launcher3.LauncherModel.a
            public void execute(LauncherModel.b bVar) {
                bVar.b(rH);
            }
        });
    }

    public void d(final com.android.launcher3.util.k kVar) {
        jz().e(kVar);
        a(new LauncherModel.a() { // from class: com.android.launcher3.model.b.5
            @Override // com.android.launcher3.LauncherModel.a
            public void execute(LauncherModel.b bVar) {
                bVar.a(kVar);
            }
        });
    }
}
