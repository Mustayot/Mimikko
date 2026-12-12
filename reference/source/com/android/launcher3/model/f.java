package com.android.launcher3.model;

import android.content.ComponentName;
import android.content.ContentProviderOperation;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.database.Cursor;
import android.graphics.Point;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.LauncherProvider;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.al;
import com.android.launcher3.bf;
import com.android.launcher3.y;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;

/* compiled from: GridSizeMigrationTask.java */
/* loaded from: classes.dex */
public class f {
    private static final boolean DEBUG = true;
    private static final String TAG = "GridSizeMigrationTask";
    public static boolean aci = false;
    private static final String adm = "migration_src_workspace_size";
    private static final String adn = "migration_src_hotseat_count";
    private static final float ado = 1.0f;
    private static final float adp = 0.8f;
    private static final float adq = 2.0f;
    private static final float adr = 0.6f;
    private static final float ads = 0.5f;
    private final int adA;
    private final int adB;
    private final boolean adC;
    private final boolean adD;
    private final int adE;
    private final int adF;
    private final ContentValues adt;
    protected final ArrayList<Long> adu;
    private final ArrayList<ContentProviderOperation> adv;
    protected final ArrayList<a> adw;
    private final HashSet<String> adx;
    private final int ady;
    private final int adz;
    private final Context mContext;
    private final y qX;

    protected f(Context context, y yVar, HashSet<String> hashSet, Point point, Point point2) {
        this.adt = new ContentValues();
        this.adu = new ArrayList<>();
        this.adv = new ArrayList<>();
        this.adw = new ArrayList<>();
        this.mContext = context;
        this.adx = hashSet;
        this.qX = yVar;
        this.ady = point.x;
        this.adz = point.y;
        this.adA = point2.x;
        this.adB = point2.y;
        this.adC = this.adA < this.ady;
        this.adD = this.adB < this.adz;
        this.adF = -1;
        this.adE = -1;
    }

    protected f(Context context, y yVar, HashSet<String> hashSet, int i, int i2) {
        this.adt = new ContentValues();
        this.adu = new ArrayList<>();
        this.adv = new ArrayList<>();
        this.adw = new ArrayList<>();
        this.mContext = context;
        this.qX = yVar;
        this.adx = hashSet;
        this.adE = i;
        this.adF = i2;
        this.adB = -1;
        this.adA = -1;
        this.adz = -1;
        this.ady = -1;
        this.adD = false;
        this.adC = false;
    }

    private boolean rj() throws Exception {
        if (!this.adv.isEmpty()) {
            this.mContext.getContentResolver().applyBatch(LauncherProvider.AUTHORITY, this.adv);
        }
        if (!this.adu.isEmpty()) {
            Log.d(TAG, "Removing items: " + TextUtils.join(", ", this.adu));
            this.mContext.getContentResolver().delete(al.d.CONTENT_URI, bf.a(FileDownloadModel.ID, this.adu), null);
        }
        return (this.adv.isEmpty() && this.adu.isEmpty()) ? false : true;
    }

    protected boolean rk() throws Exception {
        ArrayList<a> rm = rm();
        int i = this.adF - 1;
        while (rm.size() > i) {
            a aVar = rm.get(rm.size() / 2);
            Iterator<a> it = rm.iterator();
            while (it.hasNext()) {
                a next = it.next();
                if (next.weight < aVar.weight) {
                    aVar = next;
                }
            }
            this.adu.add(Long.valueOf(aVar.id));
            rm.remove(aVar);
        }
        Iterator<a> it2 = rm.iterator();
        int i2 = 0;
        while (it2.hasNext()) {
            a next2 = it2.next();
            long j = i2;
            if (next2.tG != j) {
                next2.tG = j;
                next2.tN = i2;
                next2.tO = 0;
                a(next2);
            }
            i2++;
            if (this.qX.Z(i2)) {
                i2++;
            }
        }
        return rj();
    }

    protected boolean rl() throws Exception {
        ArrayList<Long> Y = LauncherModel.Y(this.mContext);
        if (Y.isEmpty()) {
            throw new Exception("Unable to get workspace screens");
        }
        Iterator<Long> it = Y.iterator();
        while (it.hasNext()) {
            long longValue = it.next().longValue();
            Log.d(TAG, "Migrating " + longValue);
            A(longValue);
        }
        if (!this.adw.isEmpty()) {
            com.android.launcher3.util.n nVar = new com.android.launcher3.util.n();
            Iterator<a> it2 = this.adw.iterator();
            while (it2.hasNext()) {
                a next = it2.next();
                nVar.put(next.id, next);
            }
            do {
                c cVar = new c(new com.android.launcher3.util.h(this.adA, this.adB), l(this.adw), 0, true);
                cVar.ro();
                if (cVar.adL.size() > 0) {
                    long j = al.e.a(this.mContext.getContentResolver(), al.e.ES).getLong("value");
                    Y.add(Long.valueOf(j));
                    Iterator<a> it3 = cVar.adL.iterator();
                    while (it3.hasNext()) {
                        a next2 = it3.next();
                        if (!this.adw.remove(nVar.get(next2.id))) {
                            throw new Exception("Unable to find matching items");
                        }
                        next2.tG = j;
                        a(next2);
                    }
                } else {
                    throw new Exception("None of the items can be placed on an empty screen");
                }
            } while (!this.adw.isEmpty());
            Uri uri = al.f.CONTENT_URI;
            this.adv.add(ContentProviderOperation.newDelete(uri).build());
            int size = Y.size();
            for (int i = 0; i < size; i++) {
                ContentValues contentValues = new ContentValues();
                contentValues.put(FileDownloadModel.ID, Long.valueOf(Y.get(i).longValue()));
                contentValues.put(al.f.Fb, Integer.valueOf(i));
                this.adv.add(ContentProviderOperation.newInsert(uri).withValues(contentValues).build());
            }
        }
        return rj();
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void A(long j) {
        ArrayList<a> B = B(j);
        float[] fArr = new float[2];
        int i = Integer.MAX_VALUE;
        ArrayList<a> arrayList = null;
        int i2 = Integer.MAX_VALUE;
        float f = Float.MAX_VALUE;
        float f2 = Float.MAX_VALUE;
        for (int i3 = 0; i3 < this.ady; i3++) {
            int i4 = i2;
            int i5 = i;
            ArrayList<a> arrayList2 = arrayList;
            float f3 = f;
            float f4 = f2;
            for (int i6 = this.adz - 1; i6 >= 0; i6--) {
                ArrayList<a> a2 = a(i3, i6, 0, l(B), fArr);
                if (fArr[0] < f3 || (fArr[0] == f3 && fArr[1] < f4)) {
                    float f5 = fArr[0];
                    float f6 = fArr[1];
                    if (this.adC) {
                        i5 = i3;
                    }
                    if (this.adD) {
                        i4 = i6;
                    }
                    arrayList2 = a2;
                    f3 = f5;
                    f4 = f6;
                }
                if (!this.adD) {
                    break;
                }
            }
            f = f3;
            f2 = f4;
            i = i5;
            i2 = i4;
            arrayList = arrayList2;
            if (!this.adC) {
                break;
            }
        }
        Log.d(TAG, String.format("Removing row %d, column %d on screen %d", Integer.valueOf(i2), Integer.valueOf(i), Long.valueOf(j)));
        com.android.launcher3.util.n nVar = new com.android.launcher3.util.n();
        Iterator<a> it = l(B).iterator();
        while (it.hasNext()) {
            a next = it.next();
            nVar.put(next.id, next);
        }
        Iterator<a> it2 = arrayList.iterator();
        while (it2.hasNext()) {
            a next2 = it2.next();
            a aVar = (a) nVar.get(next2.id);
            nVar.remove(next2.id);
            if (!next2.c(aVar)) {
                a(next2);
            }
        }
        Iterator it3 = nVar.iterator();
        while (it3.hasNext()) {
            this.adw.add((a) it3.next());
        }
        if (this.adw.isEmpty() || f != 0.0f) {
            return;
        }
        com.android.launcher3.util.h hVar = new com.android.launcher3.util.h(this.adA, this.adB);
        hVar.a(0, 0, this.adA, 0, true);
        Iterator<a> it4 = arrayList.iterator();
        while (it4.hasNext()) {
            hVar.b(it4.next(), true);
        }
        c cVar = new c(hVar, l(this.adw), 0, true);
        cVar.ro();
        if (cVar.adJ == 0.0f) {
            Iterator<a> it5 = cVar.adL.iterator();
            while (it5.hasNext()) {
                a next3 = it5.next();
                next3.tG = j;
                a(next3);
            }
            this.adw.clear();
        }
    }

    protected void a(a aVar) {
        this.adt.clear();
        aVar.d(this.adt);
        this.adv.add(ContentProviderOperation.newUpdate(al.d.r(aVar.id)).withValues(this.adt).build());
    }

    private ArrayList<a> a(int i, int i2, int i3, ArrayList<a> arrayList, float[] fArr) {
        com.android.launcher3.util.h hVar = new com.android.launcher3.util.h(this.adA, this.adB);
        hVar.a(0, 0, this.adA, i3, true);
        if (!this.adC) {
            i = Integer.MAX_VALUE;
        }
        if (!this.adD) {
            i2 = Integer.MAX_VALUE;
        }
        ArrayList<a> arrayList2 = new ArrayList<>();
        ArrayList arrayList3 = new ArrayList();
        Iterator<a> it = arrayList.iterator();
        while (it.hasNext()) {
            a next = it.next();
            if ((next.tN <= i && next.spanX + next.tN > i) || (next.tO <= i2 && next.spanY + next.tO > i2)) {
                arrayList3.add(next);
                if (next.tN >= i) {
                    next.tN--;
                }
                if (next.tO >= i2) {
                    next.tO--;
                }
            } else {
                if (next.tN > i) {
                    next.tN--;
                }
                if (next.tO > i2) {
                    next.tO--;
                }
                arrayList2.add(next);
                hVar.b(next, true);
            }
        }
        c cVar = new c(this, hVar, arrayList3, i3);
        cVar.ro();
        arrayList2.addAll(cVar.adL);
        fArr[0] = cVar.adJ;
        fArr[1] = cVar.adK;
        return arrayList2;
    }

    /* compiled from: GridSizeMigrationTask.java */
    private class c {
        private final ArrayList<a> adG;
        private final com.android.launcher3.util.h adH;
        private final boolean adI;
        float adJ;
        float adK;
        ArrayList<a> adL;
        private final int startY;

        public c(f fVar, com.android.launcher3.util.h hVar, ArrayList<a> arrayList, int i) {
            this(hVar, arrayList, i, false);
        }

        public c(com.android.launcher3.util.h hVar, ArrayList<a> arrayList, int i, boolean z) {
            this.adJ = Float.MAX_VALUE;
            this.adK = Float.MAX_VALUE;
            this.adH = hVar;
            this.adG = arrayList;
            this.adI = z;
            this.startY = i;
            Collections.sort(this.adG);
        }

        public void ro() {
            a(0, 0.0f, 0.0f, new ArrayList<>());
        }

        public void a(int i, float f, float f2, ArrayList<a> arrayList) {
            float f3;
            float f4;
            int i2;
            float f5;
            float f6;
            int i3;
            int i4;
            float f7 = f;
            if (f7 < this.adJ) {
                if (f7 != this.adJ || f2 < this.adK) {
                    if (i >= this.adG.size()) {
                        this.adJ = f7;
                        this.adK = f2;
                        this.adL = f.l(arrayList);
                        return;
                    }
                    a aVar = this.adG.get(i);
                    int i5 = aVar.tN;
                    int i6 = aVar.tO;
                    ArrayList<a> arrayList2 = new ArrayList<>(arrayList.size() + 1);
                    arrayList2.addAll(arrayList);
                    arrayList2.add(aVar);
                    if (aVar.spanX > 1 || aVar.spanY > 1) {
                        int i7 = aVar.spanX;
                        int i8 = aVar.spanY;
                        for (int i9 = this.startY; i9 < f.this.adB; i9++) {
                            int i10 = 0;
                            while (i10 < f.this.adA) {
                                if (i10 != i5) {
                                    aVar.tN = i10;
                                    f3 = 1.0f;
                                    f4 = f2 + 1.0f;
                                } else {
                                    f3 = 1.0f;
                                    f4 = f2;
                                }
                                if (i9 != i6) {
                                    aVar.tO = i9;
                                    f4 += f3;
                                }
                                if (this.adI) {
                                    f4 = f2;
                                }
                                if (this.adH.b(i10, i9, i7, i8)) {
                                    this.adH.b(aVar, true);
                                    a(i + 1, f7, f4, arrayList2);
                                    this.adH.b(aVar, false);
                                }
                                if (i7 > aVar.zf && this.adH.b(i10, i9, i7 - 1, i8)) {
                                    aVar.spanX--;
                                    this.adH.b(aVar, true);
                                    a(i + 1, f7, f4 + 1.0f, arrayList2);
                                    this.adH.b(aVar, false);
                                    aVar.spanX++;
                                }
                                if (i8 > aVar.zg && this.adH.b(i10, i9, i7, i8 - 1)) {
                                    aVar.spanY--;
                                    this.adH.b(aVar, true);
                                    a(i + 1, f7, f4 + 1.0f, arrayList2);
                                    this.adH.b(aVar, false);
                                    aVar.spanY++;
                                }
                                if (i8 <= aVar.zg || i7 <= aVar.zf) {
                                    i2 = i7;
                                } else {
                                    i2 = i7;
                                    if (this.adH.b(i10, i9, i7 - 1, i8 - 1)) {
                                        aVar.spanX--;
                                        aVar.spanY--;
                                        this.adH.b(aVar, true);
                                        a(i + 1, f7, f4 + 2.0f, arrayList2);
                                        this.adH.b(aVar, false);
                                        aVar.spanX++;
                                        aVar.spanY++;
                                        aVar.tN = i5;
                                        aVar.tO = i6;
                                        i10++;
                                        i7 = i2;
                                    }
                                }
                                aVar.tN = i5;
                                aVar.tO = i6;
                                i10++;
                                i7 = i2;
                            }
                        }
                        a(i + 1, f7 + aVar.weight, f2, arrayList);
                        return;
                    }
                    int i11 = Integer.MAX_VALUE;
                    int i12 = Integer.MAX_VALUE;
                    int i13 = Integer.MAX_VALUE;
                    for (int i14 = this.startY; i14 < f.this.adB; i14++) {
                        for (int i15 = 0; i15 < f.this.adA; i15++) {
                            if (this.adH.amu[i15][i14]) {
                                i3 = i11;
                            } else {
                                if (this.adI) {
                                    i3 = i11;
                                    i4 = 0;
                                } else {
                                    i3 = i11;
                                    i4 = ((aVar.tN - i15) * (aVar.tN - i15)) + ((aVar.tO - i14) * (aVar.tO - i14));
                                }
                                if (i4 < i13) {
                                    i12 = i14;
                                    i13 = i4;
                                    i11 = i15;
                                }
                            }
                            i11 = i3;
                        }
                    }
                    if (i11 < f.this.adA && i12 < f.this.adB) {
                        if (i11 != i5) {
                            aVar.tN = i11;
                            f5 = 1.0f;
                            f6 = f2 + 1.0f;
                        } else {
                            f5 = 1.0f;
                            f6 = f2;
                        }
                        if (i12 != i6) {
                            aVar.tO = i12;
                            f6 += f5;
                        }
                        if (this.adI) {
                            f6 = f2;
                        }
                        this.adH.b(aVar, true);
                        int i16 = i + 1;
                        a(i16, f7, f6, arrayList2);
                        this.adH.b(aVar, false);
                        aVar.tN = i5;
                        aVar.tO = i6;
                        if (i16 >= this.adG.size() || this.adG.get(i16).weight < aVar.weight || this.adI) {
                            return;
                        }
                        a(i16, f7 + aVar.weight, f2, arrayList);
                        return;
                    }
                    for (int i17 = i + 1; i17 < this.adG.size(); i17++) {
                        f7 += this.adG.get(i17).weight;
                    }
                    a(this.adG.size(), f7 + aVar.weight, f2, arrayList);
                }
            }
        }
    }

    private ArrayList<a> rm() {
        Cursor query = this.mContext.getContentResolver().query(al.d.CONTENT_URI, new String[]{FileDownloadModel.ID, al.b.ITEM_TYPE, al.b.INTENT, al.d.Ev}, "container = -101", null, null, null);
        int columnIndexOrThrow = query.getColumnIndexOrThrow(FileDownloadModel.ID);
        int columnIndexOrThrow2 = query.getColumnIndexOrThrow(al.b.ITEM_TYPE);
        int columnIndexOrThrow3 = query.getColumnIndexOrThrow(al.b.INTENT);
        int columnIndexOrThrow4 = query.getColumnIndexOrThrow(al.d.Ev);
        ArrayList<a> arrayList = new ArrayList<>();
        while (query.moveToNext()) {
            a aVar = new a();
            aVar.id = query.getLong(columnIndexOrThrow);
            aVar.ze = query.getInt(columnIndexOrThrow2);
            aVar.tG = query.getLong(columnIndexOrThrow4);
            if (aVar.tG >= this.adE) {
                this.adu.add(Long.valueOf(aVar.id));
            } else {
                try {
                    int i = aVar.ze;
                    if (i != 6) {
                        switch (i) {
                            case 0:
                            case 1:
                                break;
                            case 2:
                                int C = C(aVar.id);
                                if (C == 0) {
                                    throw new Exception("Folder is empty");
                                }
                                aVar.weight = C * 0.5f;
                                break;
                            default:
                                throw new Exception("Invalid item type");
                        }
                        arrayList.add(aVar);
                    }
                    aJ(query.getString(columnIndexOrThrow3));
                    aVar.weight = aVar.ze == 0 ? adp : 1.0f;
                    arrayList.add(aVar);
                } catch (Exception e) {
                    Log.d(TAG, "Removing item " + aVar.id, e);
                    this.adu.add(Long.valueOf(aVar.id));
                }
            }
        }
        query.close();
        return arrayList;
    }

    protected ArrayList<a> B(long j) {
        ArrayList<a> arrayList;
        long j2 = j;
        Cursor a2 = a(new String[]{FileDownloadModel.ID, al.b.ITEM_TYPE, al.d.Ew, al.d.Ex, al.d.Ey, al.d.Ez, al.b.INTENT, al.d.EI, al.d.EH}, "container = -100 AND screen = " + j2);
        int columnIndexOrThrow = a2.getColumnIndexOrThrow(FileDownloadModel.ID);
        int columnIndexOrThrow2 = a2.getColumnIndexOrThrow(al.b.ITEM_TYPE);
        int columnIndexOrThrow3 = a2.getColumnIndexOrThrow(al.d.Ew);
        int columnIndexOrThrow4 = a2.getColumnIndexOrThrow(al.d.Ex);
        int columnIndexOrThrow5 = a2.getColumnIndexOrThrow(al.d.Ey);
        int columnIndexOrThrow6 = a2.getColumnIndexOrThrow(al.d.Ez);
        int columnIndexOrThrow7 = a2.getColumnIndexOrThrow(al.b.INTENT);
        int columnIndexOrThrow8 = a2.getColumnIndexOrThrow(al.d.EI);
        int columnIndexOrThrow9 = a2.getColumnIndexOrThrow(al.d.EH);
        ArrayList<a> arrayList2 = new ArrayList<>();
        while (a2.moveToNext()) {
            a aVar = new a();
            int i = columnIndexOrThrow9;
            ArrayList<a> arrayList3 = arrayList2;
            aVar.id = a2.getLong(columnIndexOrThrow);
            aVar.ze = a2.getInt(columnIndexOrThrow2);
            aVar.tN = a2.getInt(columnIndexOrThrow3);
            aVar.tO = a2.getInt(columnIndexOrThrow4);
            aVar.spanX = a2.getInt(columnIndexOrThrow5);
            aVar.spanY = a2.getInt(columnIndexOrThrow6);
            aVar.tG = j2;
            try {
                int i2 = aVar.ze;
                if (i2 != 4) {
                    if (i2 != 6) {
                        switch (i2) {
                            case 0:
                            case 1:
                                break;
                            case 2:
                                int C = C(aVar.id);
                                if (C == 0) {
                                    throw new Exception("Folder is empty");
                                }
                                aVar.weight = C * 0.5f;
                                break;
                            default:
                                switch (i2) {
                                    case al.d.EE /* 8214 */:
                                    case al.d.EF /* 8215 */:
                                        aVar.weight = Math.max(2.0f, aVar.spanX * 0.6f * aVar.spanY);
                                        break;
                                    default:
                                        throw new Exception("Invalid item type");
                                }
                        }
                        columnIndexOrThrow9 = i;
                    }
                    aJ(a2.getString(columnIndexOrThrow7));
                    aVar.weight = aVar.ze == 0 ? adp : 1.0f;
                    columnIndexOrThrow9 = i;
                } else {
                    aK(ComponentName.unflattenFromString(a2.getString(columnIndexOrThrow8)).getPackageName());
                    aVar.weight = Math.max(2.0f, aVar.spanX * 0.6f * aVar.spanY);
                    columnIndexOrThrow9 = i;
                    try {
                        LauncherAppWidgetProviderInfo aU = com.android.launcher3.compat.b.am(this.mContext).aU(a2.getInt(columnIndexOrThrow9));
                        Point a3 = aU != null ? aU.a(this.qX, this.mContext) : null;
                        if (a3 != null) {
                            aVar.zf = a3.x > 0 ? a3.x : aVar.spanX;
                            aVar.zg = a3.y > 0 ? a3.y : aVar.spanY;
                        } else {
                            aVar.zg = 2;
                            aVar.zf = 2;
                        }
                        if (aVar.zf > this.adA || aVar.zg > this.adB) {
                            arrayList = arrayList3;
                            try {
                                throw new Exception("Widget can't be resized down to fit the grid");
                            } catch (Exception e) {
                                e = e;
                                Log.d(TAG, "Removing item " + aVar.id, e);
                                this.adu.add(Long.valueOf(aVar.id));
                                arrayList2 = arrayList;
                                columnIndexOrThrow = columnIndexOrThrow;
                                columnIndexOrThrow2 = columnIndexOrThrow2;
                                j2 = j;
                            }
                        }
                    } catch (Exception e2) {
                        e = e2;
                        arrayList = arrayList3;
                        Log.d(TAG, "Removing item " + aVar.id, e);
                        this.adu.add(Long.valueOf(aVar.id));
                        arrayList2 = arrayList;
                        columnIndexOrThrow = columnIndexOrThrow;
                        columnIndexOrThrow2 = columnIndexOrThrow2;
                        j2 = j;
                    }
                }
                arrayList3.add(aVar);
                arrayList2 = arrayList3;
            } catch (Exception e3) {
                e = e3;
                columnIndexOrThrow9 = i;
            }
            j2 = j;
        }
        ArrayList<a> arrayList4 = arrayList2;
        a2.close();
        return arrayList4;
    }

    private int C(long j) {
        Cursor a2 = a(new String[]{FileDownloadModel.ID, al.b.INTENT}, "container = " + j);
        int i = 0;
        while (a2.moveToNext()) {
            try {
                aJ(a2.getString(1));
                i++;
            } catch (Exception unused) {
                this.adu.add(Long.valueOf(a2.getLong(0)));
            }
        }
        a2.close();
        return i;
    }

    protected Cursor a(String[] strArr, String str) {
        return this.mContext.getContentResolver().query(al.d.CONTENT_URI, strArr, str, null, null, null);
    }

    private void aJ(String str) throws Exception {
        Intent parseUri = Intent.parseUri(str, 0);
        if (parseUri.getComponent() != null) {
            aK(parseUri.getComponent().getPackageName());
        } else if (parseUri.getPackage() != null) {
            aK(parseUri.getPackage());
        }
    }

    private void aK(String str) throws Exception {
        if (!this.adx.contains(str)) {
            throw new Exception("Package not available");
        }
    }

    /* compiled from: GridSizeMigrationTask.java */
    protected static class a extends aa implements Comparable<a> {
        public float weight;

        public a rn() {
            a aVar = new a();
            aVar.c((aa) this);
            aVar.weight = this.weight;
            aVar.zf = this.zf;
            aVar.zg = this.zg;
            return aVar;
        }

        @Override // java.lang.Comparable
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public int compareTo(a aVar) {
            if (this.ze == 4) {
                if (aVar.ze == 4) {
                    return (aVar.spanY * aVar.spanX) - (this.spanX * this.spanY);
                }
                return -1;
            }
            if (aVar.ze == 4) {
                return 1;
            }
            return Float.compare(aVar.weight, this.weight);
        }

        public boolean c(a aVar) {
            return aVar.tN == this.tN && aVar.tO == this.tO && aVar.spanX == this.spanX && aVar.spanY == this.spanY && aVar.tG == this.tG;
        }

        public void d(ContentValues contentValues) {
            contentValues.put(al.d.Ev, Long.valueOf(this.tG));
            contentValues.put(al.d.Ew, Integer.valueOf(this.tN));
            contentValues.put(al.d.Ex, Integer.valueOf(this.tO));
            contentValues.put(al.d.Ey, Integer.valueOf(this.spanX));
            contentValues.put(al.d.Ez, Integer.valueOf(this.spanY));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ArrayList<a> l(ArrayList<a> arrayList) {
        ArrayList<a> arrayList2 = new ArrayList<>(arrayList.size());
        Iterator<a> it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(it.next().rn());
        }
        return arrayList2;
    }

    private static Point aL(String str) {
        String[] split = str.split(",");
        return new Point(Integer.parseInt(split[0]), Integer.parseInt(split[1]));
    }

    private static String R(int i, int i2) {
        return String.format(Locale.ENGLISH, "%d,%d", Integer.valueOf(i), Integer.valueOf(i2));
    }

    public static void b(Context context, int i, int i2, int i3) {
        bf.getPrefs(context).edit().putString(adm, R(i, i2)).putInt(adn, i3).apply();
    }

    public static boolean aC(Context context) {
        SharedPreferences prefs = bf.getPrefs(context);
        y U = ad.U(context);
        String R = R(U.numColumns, U.numRows);
        if (R.equals(prefs.getString(adm, "")) && U.numHotseatIcons == prefs.getInt(adn, U.numHotseatIcons)) {
            return true;
        }
        long currentTimeMillis = System.currentTimeMillis();
        try {
            try {
                HashSet<String> aD = aD(context);
                int i = prefs.getInt(adn, U.numHotseatIcons);
                boolean rk = i != U.numHotseatIcons ? new f(context, ad.U(context), aD, i, U.numHotseatIcons).rk() : false;
                if (new b(aD, context).a(aL(prefs.getString(adm, R)), new Point(U.numColumns, U.numRows))) {
                    rk = true;
                }
                if (rk) {
                    Cursor query = context.getContentResolver().query(al.d.CONTENT_URI, null, null, null, null);
                    boolean moveToNext = query.moveToNext();
                    query.close();
                    if (!moveToNext) {
                        throw new Exception("Removed every thing during grid resize");
                    }
                }
                Log.v(TAG, "Workspace migration completed in " + (System.currentTimeMillis() - currentTimeMillis));
                prefs.edit().putString(adm, R).putInt(adn, U.numHotseatIcons).apply();
                return true;
            } catch (Exception e) {
                Log.e(TAG, "Error during grid migration", e);
                Log.v(TAG, "Workspace migration completed in " + (System.currentTimeMillis() - currentTimeMillis));
                prefs.edit().putString(adm, R).putInt(adn, U.numHotseatIcons).apply();
                return false;
            }
        } catch (Throwable th) {
            Log.v(TAG, "Workspace migration completed in " + (System.currentTimeMillis() - currentTimeMillis));
            prefs.edit().putString(adm, R).putInt(adn, U.numHotseatIcons).apply();
            throw th;
        }
    }

    protected static HashSet<String> aD(Context context) {
        HashSet<String> hashSet = new HashSet<>();
        Iterator<PackageInfo> it = context.getPackageManager().getInstalledPackages(8192).iterator();
        while (it.hasNext()) {
            hashSet.add(it.next().packageName);
        }
        hashSet.addAll(com.android.launcher3.compat.m.ao(context).oP().keySet());
        return hashSet;
    }

    public static com.android.launcher3.util.n<Object> aE(Context context) throws Exception {
        f fVar = new f(context, ad.U(context), aD(context), Integer.MAX_VALUE, Integer.MAX_VALUE);
        ArrayList<a> rm = fVar.rm();
        fVar.rj();
        com.android.launcher3.util.n<Object> nVar = new com.android.launcher3.util.n<>();
        Iterator<a> it = rm.iterator();
        while (it.hasNext()) {
            a next = it.next();
            nVar.put(next.tG, next);
        }
        return nVar;
    }

    /* compiled from: GridSizeMigrationTask.java */
    protected static class b {
        private final HashSet<String> adx;
        private final Context mContext;

        public b(HashSet<String> hashSet, Context context) {
            this.adx = hashSet;
            this.mContext = context;
        }

        public boolean a(Point point, Point point2) throws Exception {
            boolean z = false;
            if (!point2.equals(point)) {
                if (point.x < point2.x) {
                    point.x = point2.x;
                }
                if (point.y < point2.y) {
                    point.y = point2.y;
                }
                while (!point2.equals(point)) {
                    Point point3 = new Point(point);
                    if (point2.x < point3.x) {
                        point3.x--;
                    }
                    if (point2.y < point3.y) {
                        point3.y--;
                    }
                    if (b(point, point3)) {
                        z = true;
                    }
                    point.set(point3.x, point3.y);
                }
            }
            return z;
        }

        protected boolean b(Point point, Point point2) throws Exception {
            return new f(this.mContext, ad.U(this.mContext), this.adx, point, point2).rl();
        }
    }
}
