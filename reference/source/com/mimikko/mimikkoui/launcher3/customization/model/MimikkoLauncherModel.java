package com.mimikko.mimikkoui.launcher3.customization.model;

import com.android.launcher3.LauncherModel;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.af;
import com.android.launcher3.bb;
import com.android.launcher3.t;
import def.azq;
import def.bhr;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* loaded from: classes2.dex */
public class MimikkoLauncherModel extends LauncherModel implements azq {
    public static final Object cqT = new Object();
    private boolean cqU;

    @Override // def.azq
    public void gN() {
    }

    public MimikkoLauncherModel(ad adVar, t tVar, com.android.launcher3.d dVar) {
        super(adVar, tVar, dVar);
        this.cqU = false;
    }

    public List<String> alv() {
        int size = this.CN.size();
        ArrayList arrayList = new ArrayList(size);
        for (int i = 0; i < size; i++) {
            com.android.launcher3.e K = this.CN.K(i);
            if (K.componentName != null) {
                arrayList.add(K.componentName.getPackageName());
            }
        }
        return arrayList;
    }

    public void b(Runnable runnable, Runnable runnable2) {
        List<String> alv = alv();
        a(new d(runnable, runnable2, (String[]) alv.toArray(new String[alv.size()])));
    }

    public com.mimikko.mimikkoui.launcher3.customization.b alw() {
        return (com.mimikko.mimikkoui.launcher3.customization.b) this.CN;
    }

    public void a(com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        a ky = this.CG.ky();
        alw().a(bVar);
        bVar.N(false);
        ky.a(bVar);
        dS(true);
    }

    public boolean alx() {
        return this.cqU;
    }

    public void dS(boolean z) {
        this.cqU = z;
    }

    private void aly() {
        List<String> alv = alv();
        d dVar = new d((Runnable) null, (Runnable) null, (String[]) alv.toArray(new String[alv.size()]));
        dVar.a(this.CG, this, CO, this.CN, this.CF);
        dVar.run();
    }

    @Override // def.azq
    public void gM() {
        alz();
    }

    public void alz() {
        final CountDownLatch countDownLatch = new CountDownLatch(1);
        c cVar = new c();
        cVar.z(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.model.-$$Lambda$MimikkoLauncherModel$RfyqRCLDFu2Ck_PNleAgLF3ysMk
            @Override // java.lang.Runnable
            public final void run() {
                countDownLatch.countDown();
            }
        });
        a(cVar);
        try {
            countDownLatch.await(30L, TimeUnit.SECONDS);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        h(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.model.-$$Lambda$MimikkoLauncherModel$zQ5Dd5vISQuv-MQbjX1sltGV-TM
            @Override // java.lang.Runnable
            public final void run() {
                MimikkoLauncherModel.this.alA();
            }
        });
        c(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: rE, reason: merged with bridge method [inline-methods] */
    public void alA() {
        bhr.ix("Launcher.Model#updateIconCache");
        HashSet hashSet = new HashSet();
        synchronized (CO) {
            Iterator<aa> it = CO.acS.iterator();
            while (it.hasNext()) {
                aa next = it.next();
                if (next instanceof bb) {
                    bb bbVar = (bb) next;
                    if (bbVar.mr() && bbVar.iQ() != null) {
                        hashSet.add(bbVar.iQ().getPackageName());
                    }
                } else if (next instanceof af) {
                    af afVar = (af) next;
                    if (afVar.ac(2)) {
                        hashSet.add(afVar.Cm.getPackageName());
                    }
                }
            }
        }
        this.CG.kw().b(hashSet);
        bhr.end("Launcher.Model#updateIconCache");
    }
}
