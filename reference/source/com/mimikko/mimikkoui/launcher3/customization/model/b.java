package com.mimikko.mimikkoui.launcher3.customization.model;

import android.util.LongSparseArray;
import android.util.Pair;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.al;
import com.android.launcher3.util.w;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: MimikkoAddWorkspaceItemsTask.java */
/* loaded from: classes2.dex */
public class b extends com.android.launcher3.model.a {
    public b(w<List<Pair<aa, Object>>> wVar) {
        super(wVar);
    }

    @Override // com.android.launcher3.model.a
    protected Pair<Long, int[]> a(ad adVar, com.android.launcher3.model.c cVar, ArrayList<Long> arrayList, ArrayList<Long> arrayList2, int i, int i2) {
        long j;
        boolean z;
        long j2;
        LongSparseArray longSparseArray = new LongSparseArray();
        ArrayList arrayList3 = new ArrayList(4);
        synchronized (cVar) {
            try {
                try {
                    Iterator<aa> it = cVar.acS.iterator();
                    while (it.hasNext()) {
                        aa next = it.next();
                        if (next.tH == -100 && c(Long.valueOf(next.tG))) {
                            ArrayList arrayList4 = (ArrayList) longSparseArray.get(next.tG);
                            if (arrayList4 == null) {
                                arrayList4 = new ArrayList();
                                longSparseArray.put(next.tG, arrayList4);
                                arrayList3.add(Long.valueOf(next.tG));
                            }
                            arrayList4.add(next);
                        }
                    }
                    int[] iArr = new int[2];
                    int size = longSparseArray.size();
                    if (size > 0) {
                        long longValue = ((Long) arrayList3.get(0)).longValue();
                        z = a(adVar, (ArrayList<aa>) longSparseArray.get(longValue), iArr, i, i2);
                        j = longValue;
                    } else {
                        j = 0;
                        z = false;
                    }
                    if (!z) {
                        int i3 = 1;
                        while (true) {
                            if (i3 >= size) {
                                break;
                            }
                            long longValue2 = ((Long) arrayList3.get(0)).longValue();
                            if (a(adVar, (ArrayList<aa>) longSparseArray.get(longValue2), iArr, i, i2)) {
                                j = longValue2;
                                z = true;
                                break;
                            }
                            i3++;
                            j = longValue2;
                        }
                    }
                    if (z) {
                        j2 = j;
                    } else {
                        j2 = al.e.a(adVar.getContext().getContentResolver(), al.e.ES).getLong("value");
                        arrayList.add(Long.valueOf(j2));
                        arrayList2.add(Long.valueOf(j2));
                        if (!a(adVar, (ArrayList<aa>) longSparseArray.get(j2), iArr, i, i2)) {
                            throw new RuntimeException("Can't find space to add the item");
                        }
                    }
                    return Pair.create(Long.valueOf(j2), iArr);
                } catch (Throwable th) {
                    th = th;
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        }
    }

    private boolean c(Long l) {
        return l.longValue() != -1001;
    }
}
