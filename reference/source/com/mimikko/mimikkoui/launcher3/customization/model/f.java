package com.mimikko.mimikkoui.launcher3.customization.model;

import android.content.ComponentName;
import android.content.Context;
import android.os.UserHandle;
import android.util.Log;
import android.util.Pair;
import com.android.launcher3.aa;
import com.android.launcher3.ab;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.compat.r;
import com.android.launcher3.model.h;
import com.android.launcher3.model.i;
import com.android.launcher3.model.j;
import com.android.launcher3.q;
import com.android.launcher3.util.n;
import com.android.launcher3.y;
import def.bgp;
import def.bhr;
import def.bjm;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* compiled from: MimikkoLoaderTask.java */
/* loaded from: classes2.dex */
public class f extends i {
    public static final boolean cqW = false;
    private a cqX;

    public f(ad adVar, com.android.launcher3.b bVar, com.android.launcher3.model.c cVar, h hVar) {
        super(adVar, bVar, cVar, hVar);
        this.cqX = this.CG.ky();
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:77)
        */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    @Override // com.android.launcher3.model.i
    protected void rD() {
        /*
            Method dump skipped, instructions count: 2862
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimikko.mimikkoui.launcher3.customization.model.f.rD():void");
    }

    /* JADX WARN: Multi-variable type inference failed */
    private Pair<Long, int[]> alB() {
        long j;
        n nVar;
        long j2;
        int i;
        int i2;
        long j3;
        n nVar2 = new n();
        ArrayList arrayList = new ArrayList(this.aei.acT);
        arrayList.addAll(this.aei.acU);
        y kA = this.CG.kA();
        int i3 = kA.numColumns;
        int i4 = kA.numRows;
        Iterator it = arrayList.iterator();
        while (true) {
            j = -100;
            if (!it.hasNext()) {
                break;
            }
            aa aaVar = (aa) it.next();
            if (aaVar.tH == -100 || aaVar.ze == 2) {
                aa[][] aaVarArr = (aa[][]) nVar2.get(aaVar.tG);
                if (aaVarArr == null) {
                    aaVarArr = (aa[][]) Array.newInstance((Class<?>) aa.class, i3 + 1, i4 + 1);
                    nVar2.put(aaVar.tG, aaVarArr);
                }
                for (int i5 = aaVar.tN; i5 < aaVar.tN + aaVar.spanX; i5++) {
                    for (int i6 = aaVar.tO; i6 < aaVar.tO + aaVar.spanY; i6++) {
                        aaVarArr[i5][i6] = aaVar;
                    }
                }
            }
        }
        ArrayList<Long> arrayList2 = this.aei.acX;
        ArrayList<aa> arrayList3 = new ArrayList<>();
        int[] iArr = new int[2];
        int[] iArr2 = new int[2];
        long j4 = 0;
        Iterator<Long> it2 = arrayList2.iterator();
        while (true) {
            char c = 0;
            if (!it2.hasNext()) {
                break;
            }
            Long next = it2.next();
            aa[][] aaVarArr2 = (aa[][]) nVar2.get(next.longValue());
            if (aaVarArr2 == null) {
                Log.e("LoaderTask", "reorderScreenItems occupied not contain this page screenId=" + next);
            } else {
                long longValue = next.longValue();
                iArr[0] = 0;
                iArr[1] = 0;
                iArr2[0] = iArr[0];
                iArr2[1] = iArr[1];
                int i7 = 0;
                while (i7 < i4 && i7 >= 0) {
                    int i8 = 0;
                    while (i8 < i3 && i8 >= 0) {
                        if (aaVarArr2[i8][i7] == null) {
                            iArr[c] = i8;
                            iArr[1] = i7;
                            i = i8;
                            i2 = i7;
                            nVar = nVar2;
                            if (!a(true, iArr, iArr2, aaVarArr2, i3, i4)) {
                                j2 = -100;
                                break;
                            }
                            int i9 = iArr2[0];
                            int i10 = iArr2[1];
                            aa aaVar2 = aaVarArr2[i9][i10];
                            aaVarArr2[i9][i10] = null;
                            aaVarArr2[i][i2] = aaVar2;
                            j3 = -100;
                            aaVar2.tH = -100L;
                            aaVar2.tN = i;
                            aaVar2.tO = i2;
                            arrayList3.add(aaVar2);
                        } else {
                            nVar = nVar2;
                            long j5 = j;
                            i = i8;
                            i2 = i7;
                            j3 = j5;
                        }
                        int i11 = i + 1;
                        i7 = i2;
                        nVar2 = nVar;
                        c = 0;
                        j = j3;
                        i8 = i11;
                    }
                    i7++;
                    j = j;
                    nVar2 = nVar2;
                    c = 0;
                }
                nVar = nVar2;
                j2 = j;
                j = j2;
                j4 = longValue;
                nVar2 = nVar;
            }
        }
        if (!arrayList3.isEmpty()) {
            new j(this.CG.getContext(), this.aei, false).o(arrayList3);
        }
        return new Pair<>(Long.valueOf(j4), iArr);
    }

    private boolean a(boolean z, int[] iArr, int[] iArr2, aa[][] aaVarArr, int i, int i2) {
        int i3 = (iArr2[1] * i) + iArr2[0];
        int i4 = (iArr[1] * i) + iArr[0];
        if ((i3 < i4 && z) || (i3 > i4 && !z)) {
            iArr2[0] = iArr[0];
            iArr2[1] = iArr[1];
        }
        int i5 = iArr2[1];
        int i6 = z ? 1 : -1;
        while (i5 < i2 && i5 >= 0) {
            for (int i7 = i5 != iArr2[1] ? z ? 0 : i - 1 : iArr2[0]; i7 < i && i7 >= 0; i7 += i6) {
                if (x(aaVarArr[i7][i5])) {
                    iArr2[0] = i7;
                    iArr2[1] = i5;
                    return true;
                }
            }
            i5 += i6;
        }
        return false;
    }

    private boolean x(aa aaVar) {
        return aaVar != null && aaVar.spanX == 1 && aaVar.spanY == 1;
    }

    private void a(Pair<Long, int[]> pair) {
        bhr.ix("LoaderTask#addSystemAppFolder");
        long longValue = ((Long) pair.first).longValue();
        int[] iArr = (int[]) pair.second;
        if (longValue < 0 || iArr[0] < 0 || iArr[1] < 0) {
            return;
        }
        UserHandle oY = r.oY();
        List<com.android.launcher3.compat.f> activityList = this.xo.getActivityList(null, r.oY());
        if (activityList == null || activityList.isEmpty()) {
            return;
        }
        HashSet hashSet = new HashSet();
        Iterator<aa> it = this.aei.acS.iterator();
        while (it.hasNext()) {
            ComponentName iQ = it.next().iQ();
            if (iQ != null) {
                hashSet.add(iQ);
            }
        }
        Context context = this.CG.getContext();
        ArrayList arrayList = new ArrayList();
        for (com.android.launcher3.compat.f fVar : activityList) {
            ComponentName componentName = fVar.getComponentName();
            if (componentName != null && !hashSet.contains(componentName) && bgp.U(context, componentName.getPackageName())) {
                com.android.launcher3.e eVar = new com.android.launcher3.e(context, fVar, oY);
                this.pk.a((ab) eVar, fVar, true);
                arrayList.add(eVar.gI());
            }
        }
        if (arrayList.isEmpty()) {
            bjm.d("LoaderTask", "system app is empty");
            return;
        }
        q qVar = new q();
        qVar.title = context.getString(ba.q.mimikko_default_folder_system_app);
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            qVar.b((bb) it2.next(), false);
        }
        j jVar = new j(context, this.aei, false);
        jVar.b(qVar, -100L, longValue, iArr[0], iArr[1]);
        Iterator it3 = arrayList.iterator();
        while (it3.hasNext()) {
            jVar.b((bb) it3.next(), qVar.id, longValue, 0, 0);
        }
        bhr.end("LoaderTask#addSystemAppFolder");
    }

    @Override // com.android.launcher3.model.i
    protected void rF() {
        HashSet<com.android.launcher3.util.b> alu = this.cqX.alu();
        List<UserHandle> userProfiles = this.xn.getUserProfiles();
        this.CN.clear();
        for (UserHandle userHandle : userProfiles) {
            List<com.android.launcher3.compat.f> activityList = this.xo.getActivityList(null, userHandle);
            if (activityList == null || activityList.isEmpty()) {
                return;
            }
            boolean isQuietModeEnabled = this.xn.isQuietModeEnabled(userHandle);
            String packageName = this.CG.getContext().getPackageName();
            for (int i = 0; i < activityList.size(); i++) {
                com.android.launcher3.compat.f fVar = activityList.get(i);
                if (fVar.getComponentName() == null || !fVar.getComponentName().getPackageName().equals(packageName)) {
                    ((com.mimikko.mimikkoui.launcher3.customization.b) this.CN).a(new com.android.launcher3.e(fVar, userHandle, isQuietModeEnabled), fVar, alu);
                }
            }
            com.android.launcher3.util.q.a(this.CG.getContext(), activityList, userHandle);
        }
        this.CN.ph = new ArrayList<>();
    }
}
