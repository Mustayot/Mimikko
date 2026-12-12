package com.android.launcher3.model;

import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.os.Process;
import android.os.UserHandle;
import android.util.ArrayMap;
import android.util.LongSparseArray;
import android.util.Pair;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.af;
import com.android.launcher3.al;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.util.q;
import com.android.launcher3.util.w;
import com.android.launcher3.y;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: AddWorkspaceItemsTask.java */
/* loaded from: classes.dex */
public class a extends b {
    protected final w<List<Pair<aa, Object>>> acE;

    public a(w<List<Pair<aa, Object>>> wVar) {
        this.acE = wVar;
    }

    @Override // com.android.launcher3.model.b
    public void a(ad adVar, c cVar, com.android.launcher3.b bVar) {
        List<Pair<aa, Object>> list = this.acE.get();
        if (list.isEmpty()) {
            return;
        }
        Context context = adVar.getContext();
        final ArrayList arrayList = new ArrayList();
        final ArrayList<Long> arrayList2 = new ArrayList<>();
        ArrayMap arrayMap = new ArrayMap();
        ArrayList<Long> Y = LauncherModel.Y(context);
        synchronized (cVar) {
            ArrayList<aa> arrayList3 = new ArrayList();
            for (Pair<aa, Object> pair : list) {
                aa aaVar = (aa) pair.first;
                if ((aaVar.ze != 0 && aaVar.ze != 1) || !a(cVar, aaVar.getIntent(), aaVar.yl)) {
                    if (aaVar.ze == 0) {
                        if (aaVar instanceof com.android.launcher3.e) {
                            aaVar = ((com.android.launcher3.e) aaVar).gI();
                        }
                        if (!Process.myUserHandle().equals(aaVar.yl)) {
                            if (pair.second instanceof LauncherActivityInfo) {
                                q.a aVar = (q.a) arrayMap.get(aaVar.yl);
                                if (aVar == null) {
                                    aVar = new q.a(context, aaVar.yl, cVar);
                                    arrayMap.put(aaVar.yl, aVar);
                                }
                                aaVar = aVar.a((bb) aaVar, (LauncherActivityInfo) pair.second);
                            }
                        }
                    }
                    if (aaVar != null) {
                        arrayList3.add(aaVar);
                    }
                }
            }
            for (aa aaVar2 : arrayList3) {
                aa aaVar3 = aaVar2;
                Pair<Long, int[]> a = a(adVar, cVar, Y, arrayList2, aaVar2.spanX, aaVar2.spanY);
                long longValue = ((Long) a.first).longValue();
                int[] iArr = (int[]) a.second;
                if (!(aaVar3 instanceof bb) && !(aaVar3 instanceof com.android.launcher3.q) && !(aaVar3 instanceof af)) {
                    if (aaVar3 instanceof com.android.launcher3.e) {
                        aaVar3 = ((com.android.launcher3.e) aaVar3).gI();
                    } else {
                        throw new RuntimeException("Unexpected info type");
                    }
                }
                jz().d(aaVar3, -100L, longValue, iArr[0], iArr[1]);
                arrayList.add(aaVar3);
            }
        }
        b(context, Y);
        if (!arrayList.isEmpty()) {
            a(new LauncherModel.a() { // from class: com.android.launcher3.model.a.1
                @Override // com.android.launcher3.LauncherModel.a
                public void execute(LauncherModel.b bVar2) {
                    ArrayList<aa> arrayList4 = new ArrayList<>();
                    ArrayList<aa> arrayList5 = new ArrayList<>();
                    if (!arrayList.isEmpty()) {
                        long j = ((aa) arrayList.get(arrayList.size() - 1)).tG;
                        Iterator it = arrayList.iterator();
                        while (it.hasNext()) {
                            aa aaVar4 = (aa) it.next();
                            if (aaVar4.tG == j) {
                                arrayList4.add(aaVar4);
                            } else {
                                arrayList5.add(aaVar4);
                            }
                        }
                    }
                    bVar2.a(arrayList2, arrayList5, arrayList4);
                }
            });
        }
        Iterator it = arrayMap.values().iterator();
        while (it.hasNext()) {
            ((q.a) it.next()).a(jz());
        }
    }

    protected void b(Context context, ArrayList<Long> arrayList) {
        LauncherModel.a(context, arrayList);
    }

    protected boolean a(c cVar, Intent intent, UserHandle userHandle) {
        String uri;
        String uri2;
        String str;
        if (intent == null) {
            return true;
        }
        if (intent.getComponent() != null) {
            str = intent.getComponent().getPackageName();
            if (intent.getPackage() != null) {
                uri = intent.toUri(0);
                uri2 = new Intent(intent).setPackage(null).toUri(0);
            } else {
                uri = new Intent(intent).setPackage(str).toUri(0);
                uri2 = intent.toUri(0);
            }
        } else {
            uri = intent.toUri(0);
            uri2 = intent.toUri(0);
            str = null;
        }
        boolean e = bf.e(intent);
        synchronized (cVar) {
            Iterator<aa> it = cVar.acS.iterator();
            while (it.hasNext()) {
                aa next = it.next();
                if (next instanceof bb) {
                    bb bbVar = (bb) next;
                    if (next.getIntent() != null && bbVar.yl.equals(userHandle)) {
                        Intent intent2 = new Intent(next.getIntent());
                        intent2.setSourceBounds(intent.getSourceBounds());
                        String uri3 = intent2.toUri(0);
                        if (!uri.equals(uri3) && !uri2.equals(uri3)) {
                            if (e && bbVar.mr() && bbVar.av(2) && bbVar.iQ() != null && str != null && str.equals(bbVar.iQ().getPackageName())) {
                                return true;
                            }
                        }
                        return true;
                    }
                }
            }
            return false;
        }
    }

    protected Pair<Long, int[]> a(ad adVar, c cVar, ArrayList<Long> arrayList, ArrayList<Long> arrayList2, int i, int i2) {
        long j;
        boolean z;
        long j2;
        LongSparseArray longSparseArray = new LongSparseArray();
        synchronized (cVar) {
            Iterator<aa> it = cVar.acS.iterator();
            while (it.hasNext()) {
                aa next = it.next();
                if (next.tH == -100) {
                    ArrayList arrayList3 = (ArrayList) longSparseArray.get(next.tG);
                    if (arrayList3 == null) {
                        arrayList3 = new ArrayList();
                        longSparseArray.put(next.tG, arrayList3);
                    }
                    arrayList3.add(next);
                }
            }
        }
        int[] iArr = new int[2];
        int size = arrayList.size();
        int i3 = !arrayList.isEmpty() ? 1 : 0;
        if (i3 < size) {
            long longValue = arrayList.get(i3).longValue();
            z = a(adVar, (ArrayList<aa>) longSparseArray.get(longValue), iArr, i, i2);
            j = longValue;
        } else {
            j = 0;
            z = false;
        }
        if (!z) {
            long j3 = j;
            int i4 = 1;
            while (true) {
                if (i4 >= size) {
                    j2 = j3;
                    break;
                }
                j2 = arrayList.get(i4).longValue();
                if (a(adVar, (ArrayList<aa>) longSparseArray.get(j2), iArr, i, i2)) {
                    z = true;
                    break;
                }
                i4++;
                j3 = j2;
            }
        } else {
            j2 = j;
        }
        if (!z) {
            j2 = al.e.a(adVar.getContext().getContentResolver(), al.e.ES).getLong("value");
            arrayList.add(Long.valueOf(j2));
            arrayList2.add(Long.valueOf(j2));
            if (!a(adVar, (ArrayList<aa>) longSparseArray.get(j2), iArr, i, i2)) {
                throw new RuntimeException("Can't find space to add the item");
            }
        }
        return Pair.create(Long.valueOf(j2), iArr);
    }

    protected boolean a(ad adVar, ArrayList<aa> arrayList, int[] iArr, int i, int i2) {
        y kA = adVar.kA();
        com.android.launcher3.util.h hVar = new com.android.launcher3.util.h(kA.numColumns, kA.numRows);
        if (arrayList != null) {
            Iterator<aa> it = arrayList.iterator();
            while (it.hasNext()) {
                hVar.b(it.next(), true);
            }
        }
        return hVar.b(iArr, i, i2);
    }
}
