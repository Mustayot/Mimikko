package com.android.launcher3.model;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.os.Process;
import android.os.UserHandle;
import android.util.ArrayMap;
import com.android.launcher3.InstallShortcutReceiver;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.SessionCommitReceiver;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.af;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.compat.s;
import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.t;
import com.android.launcher3.util.u;
import def.azr;
import def.bgp;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;

/* compiled from: PackageUpdatedTask.java */
/* loaded from: classes.dex */
public class m extends b {
    private static final boolean DEBUG = false;
    public static final int OP_ADD = 1;
    public static final int OP_REMOVE = 3;
    private static final String TAG = "PackageUpdatedTask";
    public static final int aeR = 0;
    public static final int aeS = 2;
    public static final int aeT = 4;
    public static final int aeU = 5;
    public static final int aeV = 6;
    public static final int aeW = 7;
    private final int adf;
    private final String[] aeX;
    private final UserHandle xA;

    public m(int i, UserHandle userHandle, String... strArr) {
        this.adf = i;
        this.xA = userHandle;
        this.aeX = strArr;
    }

    /* JADX WARN: Removed duplicated region for block: B:70:0x0387  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x03c3  */
    @Override // com.android.launcher3.model.b
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void a(ad adVar, c cVar, com.android.launcher3.b bVar) {
        String[] strArr;
        int i;
        ArrayList arrayList;
        int i2;
        String[] strArr2;
        int i3;
        com.android.launcher3.util.k kVar;
        boolean z;
        boolean z2;
        boolean z3;
        Bitmap createIconBitmap;
        String[] strArr3;
        int i4;
        azr kD;
        boolean z4;
        Context context = adVar.getContext();
        t kw = adVar.kw();
        String[] strArr4 = this.aeX;
        int length = strArr4.length;
        com.android.launcher3.util.e eVar = com.android.launcher3.util.e.alS;
        HashSet hashSet = new HashSet(Arrays.asList(strArr4));
        com.android.launcher3.util.k c = com.android.launcher3.util.k.c(hashSet, this.xA);
        switch (this.adf) {
            case 1:
                for (int i5 = 0; i5 < length; i5++) {
                    kw.c(strArr4[i5], this.xA);
                    bVar.a(context, strArr4[i5], this.xA);
                    if (!bf.Jq && !Process.myUserHandle().equals(this.xA)) {
                        SessionCommitReceiver.c(context, strArr4[i5], this.xA);
                    }
                }
                eVar = com.android.launcher3.util.e.bD(2);
                break;
            case 2:
                for (int i6 = 0; i6 < length; i6++) {
                    kw.c(strArr4[i6], this.xA);
                    bVar.b(context, strArr4[i6], this.xA);
                    adVar.kz().a(strArr4[i6], this.xA);
                }
                eVar = com.android.launcher3.util.e.bD(2);
                break;
            case 3:
                for (String str : strArr4) {
                    kw.d(str, this.xA);
                }
            case 4:
                for (int i7 = 0; i7 < length; i7++) {
                    bVar.a(strArr4[i7], this.xA);
                    adVar.kz().a(strArr4[i7], this.xA);
                }
                eVar = com.android.launcher3.util.e.bC(2);
                break;
            case 5:
            case 6:
                if (this.adf == 5) {
                    eVar = com.android.launcher3.util.e.bC(4);
                } else {
                    eVar = com.android.launcher3.util.e.bD(4);
                }
                bVar.a(c, eVar);
                break;
            case 7:
                if (s.ap(context).isQuietModeEnabled(this.xA)) {
                    eVar = com.android.launcher3.util.e.bC(8);
                } else {
                    eVar = com.android.launcher3.util.e.bD(8);
                }
                c = com.android.launcher3.util.k.e(this.xA);
                bVar.a(c, eVar);
                break;
        }
        final ArrayList arrayList2 = new ArrayList();
        arrayList2.addAll(bVar.ph);
        bVar.ph.clear();
        arrayList2.addAll(bVar.pj);
        bVar.pj.clear();
        ArrayList arrayList3 = new ArrayList(bVar.pi);
        bVar.pi.clear();
        ArrayMap arrayMap = new ArrayMap();
        if (!arrayList2.isEmpty()) {
            a(new LauncherModel.a() { // from class: com.android.launcher3.model.m.1
                @Override // com.android.launcher3.LauncherModel.a
                public void execute(LauncherModel.b bVar2) {
                    bVar2.e(arrayList2);
                }
            });
            Iterator it = arrayList2.iterator();
            while (it.hasNext()) {
                com.android.launcher3.e eVar2 = (com.android.launcher3.e) it.next();
                arrayMap.put(eVar2.componentName, eVar2);
            }
        }
        com.android.launcher3.util.n nVar = new com.android.launcher3.util.n();
        if (this.adf == 1 || eVar != com.android.launcher3.util.e.alS) {
            ArrayList<bb> arrayList4 = new ArrayList<>();
            final ArrayList arrayList5 = new ArrayList();
            boolean z5 = this.adf == 1 || this.adf == 2;
            synchronized (cVar) {
                Iterator<aa> it2 = cVar.acS.iterator();
                while (it2.hasNext()) {
                    Iterator<aa> it3 = it2;
                    aa next = it2.next();
                    ArrayList arrayList6 = arrayList3;
                    if (next instanceof bb) {
                        i3 = length;
                        if (this.xA.equals(next.yl)) {
                            bb bbVar = (bb) next;
                            if (bbVar.Iv == null || !hashSet.contains(bbVar.Iv.packageName) || (createIconBitmap = LauncherIcons.createIconBitmap(bbVar.Iv, context)) == null) {
                                z = false;
                            } else {
                                bbVar.zi = createIconBitmap;
                                z = true;
                            }
                            ComponentName iQ = bbVar.iQ();
                            if (iQ == null || !c.a(bbVar, iQ)) {
                                strArr2 = strArr4;
                                kVar = c;
                                z2 = z;
                                z3 = false;
                            } else {
                                com.android.launcher3.e eVar3 = (com.android.launcher3.e) arrayMap.get(iQ);
                                boolean z6 = z;
                                if (bbVar.av(16)) {
                                    strArr2 = strArr4;
                                    kVar = c;
                                    nVar.put(bbVar.id, false);
                                    if (this.adf == 3) {
                                        it2 = it3;
                                        arrayList3 = arrayList6;
                                        length = i3;
                                        strArr4 = strArr2;
                                        c = kVar;
                                    }
                                } else {
                                    strArr2 = strArr4;
                                    kVar = c;
                                }
                                if (bbVar.mr() && z5) {
                                    if (bbVar.av(2)) {
                                        if (!com.android.launcher3.compat.i.an(context).d(iQ, this.xA)) {
                                            Intent l = new com.android.launcher3.util.t(context).l(iQ.getPackageName(), this.xA);
                                            if (l != null) {
                                                eVar3 = (com.android.launcher3.e) arrayMap.get(l.getComponent());
                                            }
                                            if (l != null && eVar3 != null) {
                                                bbVar.intent = l;
                                                bbVar.status = 0;
                                            } else if (bbVar.ms()) {
                                                nVar.put(bbVar.id, true);
                                                it2 = it3;
                                                arrayList3 = arrayList6;
                                                length = i3;
                                                strArr4 = strArr2;
                                                c = kVar;
                                            }
                                        }
                                    } else {
                                        bbVar.status = 0;
                                    }
                                    z6 = true;
                                }
                                if (z5 && bbVar.ze == 0) {
                                    kw.a(bbVar, bbVar.zj);
                                    z2 = true;
                                } else {
                                    z2 = z6;
                                }
                                int i8 = bbVar.pt;
                                bbVar.pt = eVar.bB(bbVar.pt);
                                z3 = bbVar.pt != i8;
                                if (bbVar.ze == 6 && LauncherModel.a(adVar.getContext(), bbVar)) {
                                    z3 = true;
                                }
                            }
                            if (z2 || z3) {
                                arrayList4.add(bbVar);
                            }
                            if (z2) {
                                jz().m(bbVar);
                            }
                            it2 = it3;
                            arrayList3 = arrayList6;
                            length = i3;
                            strArr4 = strArr2;
                            c = kVar;
                        } else {
                            strArr2 = strArr4;
                        }
                    } else {
                        strArr2 = strArr4;
                        i3 = length;
                    }
                    kVar = c;
                    if ((next instanceof af) && z5) {
                        af afVar = (af) next;
                        if (this.xA.equals(afVar.yl) && afVar.ac(2) && hashSet.contains(afVar.Cm.getPackageName())) {
                            afVar.Cn &= -11;
                            afVar.Cn |= 4;
                            arrayList5.add(afVar);
                            jz().m(afVar);
                        }
                    }
                    it2 = it3;
                    arrayList3 = arrayList6;
                    length = i3;
                    strArr4 = strArr2;
                    c = kVar;
                }
                strArr = strArr4;
                i = length;
                arrayList = arrayList3;
            }
            b(arrayList4, this.xA);
            if (nVar.isEmpty()) {
                i2 = 0;
            } else {
                i2 = 0;
                d(com.android.launcher3.util.k.a((com.android.launcher3.util.n<Boolean>) nVar, (Boolean) false));
            }
            if (!arrayList5.isEmpty()) {
                a(new LauncherModel.a() { // from class: com.android.launcher3.model.m.2
                    @Override // com.android.launcher3.LauncherModel.a
                    public void execute(LauncherModel.b bVar2) {
                        bVar2.f(arrayList5);
                    }
                });
            }
        } else {
            strArr = strArr4;
            i = length;
            arrayList = arrayList3;
            i2 = 0;
        }
        HashSet hashSet2 = new HashSet();
        HashSet hashSet3 = new HashSet();
        if (this.adf == 3) {
            strArr3 = strArr;
            Collections.addAll(hashSet2, strArr3);
        } else {
            strArr3 = strArr;
            if (this.adf == 2) {
                com.android.launcher3.compat.i an = com.android.launcher3.compat.i.an(context);
                i4 = i;
                for (int i9 = 0; i9 < i4; i9++) {
                    if (!an.g(strArr3[i9], this.xA)) {
                        hashSet2.add(strArr3[i9]);
                    }
                }
                Iterator it4 = arrayList.iterator();
                while (it4.hasNext()) {
                    hashSet3.add(((com.android.launcher3.e) it4.next()).componentName);
                }
                kD = adVar.kD();
                if (kD != null && hashSet.contains(kD.amz())) {
                    if (this.adf != 3 || this.adf == 4) {
                        kD.eF(adVar.getContext());
                    } else if (this.adf != 2 || kD.amA() == bgp.T(adVar.getContext(), kD.amz())) {
                        z4 = false;
                        if (z4) {
                            a(new LauncherModel.a() { // from class: com.android.launcher3.model.-$$Lambda$R72Pu5U4P2fptiukv7XWEC_VM4c
                                @Override // com.android.launcher3.LauncherModel.a
                                public final void execute(LauncherModel.b bVar2) {
                                    bVar2.li();
                                }
                            });
                        }
                    }
                    z4 = true;
                    if (z4) {
                    }
                }
                if (hashSet2.isEmpty() || !hashSet3.isEmpty()) {
                    d(com.android.launcher3.util.k.c(hashSet2, this.xA).f(com.android.launcher3.util.k.b(hashSet3, this.xA)).g(com.android.launcher3.util.k.a((com.android.launcher3.util.n<Boolean>) nVar, (Boolean) true)));
                    InstallShortcutReceiver.a(context, (HashSet<String>) hashSet2, this.xA);
                }
                if (!arrayList.isEmpty()) {
                    final ArrayList arrayList7 = arrayList;
                    a(new LauncherModel.a() { // from class: com.android.launcher3.model.m.3
                        @Override // com.android.launcher3.LauncherModel.a
                        public void execute(LauncherModel.b bVar2) {
                            bVar2.g(arrayList7);
                        }
                    });
                }
                if (bf.Jt && (this.adf == 1 || this.adf == 3 || this.adf == 2)) {
                    a(new LauncherModel.a() { // from class: com.android.launcher3.model.m.4
                        @Override // com.android.launcher3.LauncherModel.a
                        public void execute(LauncherModel.b bVar2) {
                            bVar2.kf();
                        }
                    });
                    return;
                }
                if (bf.Jq || this.adf != 1) {
                }
                while (i2 < i4) {
                    cVar.adb.a(adVar, new u(strArr3[i2], this.xA));
                    i2++;
                }
                b(cVar);
                return;
            }
        }
        i4 = i;
        kD = adVar.kD();
        if (kD != null) {
            if (this.adf != 3) {
            }
            kD.eF(adVar.getContext());
            z4 = true;
            if (z4) {
            }
        }
        if (hashSet2.isEmpty()) {
        }
        d(com.android.launcher3.util.k.c(hashSet2, this.xA).f(com.android.launcher3.util.k.b(hashSet3, this.xA)).g(com.android.launcher3.util.k.a((com.android.launcher3.util.n<Boolean>) nVar, (Boolean) true)));
        InstallShortcutReceiver.a(context, (HashSet<String>) hashSet2, this.xA);
        if (!arrayList.isEmpty()) {
        }
        if (bf.Jt) {
        }
        if (bf.Jq) {
        }
    }
}
