package com.android.launcher3.model;

import android.content.Context;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import android.util.MutableInt;
import com.android.launcher3.InstallShortcutReceiver;
import com.android.launcher3.aa;
import com.android.launcher3.af;
import com.android.launcher3.al;
import com.android.launcher3.bb;
import com.android.launcher3.util.r;
import def.aah;
import def.hb;
import def.hf;
import java.io.FileDescriptor;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: BgDataModel.java */
/* loaded from: classes.dex */
public class c {
    private static final String TAG = "BgDataModel";
    public boolean acZ;
    public final com.android.launcher3.util.n<aa> acS = new com.android.launcher3.util.n<>();
    public final ArrayList<aa> acT = new ArrayList<>();
    public final ArrayList<af> acU = new ArrayList<>();
    public final ArrayList<com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b> acV = new ArrayList<>();
    public final com.android.launcher3.util.n<com.android.launcher3.q> acW = new com.android.launcher3.util.n<>();
    public final ArrayList<Long> acX = new ArrayList<>();
    public final Map<com.android.launcher3.shortcuts.f, MutableInt> acY = new HashMap();
    public final r<com.android.launcher3.util.b, String> ada = new r<>();
    public final q adb = new com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.d();

    public synchronized void clear() {
        this.acT.clear();
        this.acU.clear();
        this.acW.clear();
        this.acS.clear();
        this.acX.clear();
        this.acY.clear();
        this.ada.clear();
        this.acV.clear();
    }

    public synchronized void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        if (strArr.length > 0 && TextUtils.equals(strArr[0], "--proto")) {
            b(str, fileDescriptor, printWriter, strArr);
            return;
        }
        printWriter.println(str + "Data Model:");
        printWriter.print(str + " ---- workspace screens: ");
        for (int i = 0; i < this.acX.size(); i++) {
            printWriter.print(" " + this.acX.get(i).toString());
        }
        printWriter.println();
        printWriter.println(str + " ---- workspace items ");
        for (int i2 = 0; i2 < this.acT.size(); i2++) {
            printWriter.println(str + '\t' + this.acT.get(i2).toString());
        }
        printWriter.println(str + " ---- appwidget items ");
        for (int i3 = 0; i3 < this.acU.size(); i3++) {
            printWriter.println(str + '\t' + this.acU.get(i3).toString());
        }
        printWriter.println(str + " --- mimikko spec widget ");
        for (int i4 = 0; i4 < this.acV.size(); i4++) {
            printWriter.println(str + '\t' + this.acV.get(i4).toString());
        }
        printWriter.println(str + " ---- folder items ");
        for (int i5 = 0; i5 < this.acW.size(); i5++) {
            printWriter.println(str + '\t' + this.acW.valueAt(i5).toString());
        }
        printWriter.println(str + " ---- items id map ");
        for (int i6 = 0; i6 < this.acS.size(); i6++) {
            printWriter.println(str + '\t' + this.acS.valueAt(i6).toString());
        }
        if (strArr.length > 0 && TextUtils.equals(strArr[0], "--all")) {
            printWriter.println(str + "shortcuts");
            Iterator<String> it = this.ada.values().iterator();
            while (it.hasNext()) {
                ArrayList arrayList = (ArrayList) it.next();
                printWriter.print(str + "  ");
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    printWriter.print(((String) it2.next()) + ", ");
                }
                printWriter.println();
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private synchronized void b(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        int i = 0;
        hb hbVar = new hb(2, 0);
        com.android.launcher3.util.n nVar = new com.android.launcher3.util.n();
        for (int i2 = 0; i2 < this.acX.size(); i2++) {
            nVar.put(this.acX.get(i2).longValue(), new hb(1, i2));
        }
        for (int i3 = 0; i3 < this.acW.size(); i3++) {
            com.android.launcher3.q valueAt = this.acW.valueAt(i3);
            hb hbVar2 = new hb(3, this.acW.size());
            hbVar2.j(valueAt);
            Iterator<bb> it = valueAt.wW.iterator();
            while (it.hasNext()) {
                bb next = it.next();
                hb hbVar3 = new hb(next);
                hbVar3.j(next);
                hbVar2.a(hbVar3);
            }
            if (valueAt.tH == -101) {
                hbVar.a(hbVar2);
            } else if (valueAt.tH == -100) {
                ((hb) nVar.get(valueAt.tG)).a(hbVar2);
            }
        }
        for (int i4 = 0; i4 < this.acT.size(); i4++) {
            aa aaVar = this.acT.get(i4);
            if (!(aaVar instanceof com.android.launcher3.q)) {
                hb hbVar4 = new hb(aaVar);
                hbVar4.j(aaVar);
                if (aaVar.tH == -101) {
                    hbVar.a(hbVar4);
                } else if (aaVar.tH == -100) {
                    ((hb) nVar.get(aaVar.tG)).a(hbVar4);
                }
            }
        }
        for (int i5 = 0; i5 < this.acU.size(); i5++) {
            af afVar = this.acU.get(i5);
            hb hbVar5 = new hb(afVar);
            hbVar5.j(afVar);
            if (afVar.tH == -101) {
                hbVar.a(hbVar5);
            } else if (afVar.tH == -100) {
                ((hb) nVar.get(afVar.tG)).a(hbVar5);
            }
        }
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(hbVar.rb());
        for (int i6 = 0; i6 < nVar.size(); i6++) {
            arrayList.addAll(((hb) nVar.valueAt(i6)).rb());
        }
        if (strArr.length > 1 && TextUtils.equals(strArr[1], "--debug")) {
            while (i < arrayList.size()) {
                printWriter.println(str + hb.a((hf.b) arrayList.get(i)));
                i++;
            }
            return;
        }
        hf.d dVar = new hf.d();
        dVar.afy = new hf.b[arrayList.size()];
        while (i < arrayList.size()) {
            dVar.afy[i] = (hf.b) arrayList.get(i);
            i++;
        }
        try {
            new FileOutputStream(fileDescriptor).write(aah.f(dVar));
            Log.d(TAG, aah.f(dVar).length + "Bytes");
        } catch (IOException e) {
            Log.e(TAG, "Exception writing dumpsys --proto", e);
        }
    }

    public synchronized void a(Context context, aa... aaVarArr) {
        a(context, Arrays.asList(aaVarArr));
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0031, code lost:
    
        if (r3 == 0) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void a(Context context, Iterable<? extends aa> iterable) {
        for (aa aaVar : iterable) {
            switch (aaVar.ze) {
                case 0:
                case 1:
                    break;
                case 2:
                    this.acW.remove(aaVar.id);
                    this.acT.remove(aaVar);
                    continue;
                case 4:
                case 5:
                    this.acU.remove(aaVar);
                    continue;
                case 6:
                    com.android.launcher3.shortcuts.f t = com.android.launcher3.shortcuts.f.t(aaVar);
                    MutableInt mutableInt = this.acY.get(t);
                    if (mutableInt != null) {
                        int i = mutableInt.value - 1;
                        mutableInt.value = i;
                        break;
                    }
                    if (!InstallShortcutReceiver.N(context).contains(t)) {
                        com.android.launcher3.shortcuts.a.aM(context).a(t);
                        break;
                    }
                    break;
                case al.d.EE /* 8214 */:
                case al.d.EF /* 8215 */:
                    this.acV.remove(aaVar);
                    continue;
                default:
                    continue;
            }
            this.acT.remove(aaVar);
            this.acS.remove(aaVar.id);
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0070 A[Catch: all -> 0x00aa, TryCatch #0 {, blocks: (B:3:0x0001, B:4:0x000a, B:9:0x000f, B:10:0x0018, B:12:0x0027, B:14:0x0039, B:16:0x003d, B:17:0x0032, B:18:0x0045, B:19:0x004d, B:20:0x005d, B:22:0x0065, B:26:0x0070, B:28:0x007a, B:29:0x0096, B:30:0x00a3), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0096 A[Catch: all -> 0x00aa, TryCatch #0 {, blocks: (B:3:0x0001, B:4:0x000a, B:9:0x000f, B:10:0x0018, B:12:0x0027, B:14:0x0039, B:16:0x003d, B:17:0x0032, B:18:0x0045, B:19:0x004d, B:20:0x005d, B:22:0x0065, B:26:0x0070, B:28:0x007a, B:29:0x0096, B:30:0x00a3), top: B:2:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void a(Context context, aa aaVar, boolean z) {
        this.acS.put(aaVar.id, aaVar);
        switch (aaVar.ze) {
            case 0:
            case 1:
                if (aaVar.tH != -100 && aaVar.tH != -101) {
                    if (!z) {
                        if (!this.acW.containsKey(aaVar.tH)) {
                            Log.e(TAG, "adding item: " + aaVar + " to a folder that  doesn't exist");
                            break;
                        }
                    } else {
                        z(aaVar.tH).b((bb) aaVar, false);
                        break;
                    }
                }
                this.acT.add(aaVar);
                break;
            case 2:
                this.acW.put(aaVar.id, (com.android.launcher3.q) aaVar);
                this.acT.add(aaVar);
                break;
            case 4:
            case 5:
                this.acU.add((af) aaVar);
                break;
            case 6:
                com.android.launcher3.shortcuts.f t = com.android.launcher3.shortcuts.f.t(aaVar);
                MutableInt mutableInt = this.acY.get(t);
                if (mutableInt == null) {
                    mutableInt = new MutableInt(1);
                    this.acY.put(t, mutableInt);
                } else {
                    mutableInt.value++;
                }
                if (z && mutableInt.value == 1) {
                    com.android.launcher3.shortcuts.a.aM(context).b(t);
                }
                if (aaVar.tH != -100) {
                    if (!z) {
                    }
                    break;
                }
                this.acT.add(aaVar);
                break;
            case al.d.EE /* 8214 */:
            case al.d.EF /* 8215 */:
                this.acV.add((com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b) aaVar);
                break;
        }
    }

    public synchronized com.android.launcher3.q z(long j) {
        com.android.launcher3.q qVar;
        qVar = this.acW.get(j);
        if (qVar == null) {
            qVar = new com.android.launcher3.q();
            this.acW.put(j, qVar);
        }
        return qVar;
    }

    public synchronized void a(String str, UserHandle userHandle, List<com.android.launcher3.shortcuts.e> list) {
        if (str != null) {
            try {
                Iterator<com.android.launcher3.util.b> it = this.ada.keySet().iterator();
                while (it.hasNext()) {
                    com.android.launcher3.util.b next = it.next();
                    if (next.componentName.getPackageName().equals(str) && next.yl.equals(userHandle)) {
                        it.remove();
                    }
                }
            } catch (Throwable th) {
                throw th;
            }
        }
        for (com.android.launcher3.shortcuts.e eVar : list) {
            if (eVar.isEnabled() && (eVar.isDeclaredInManifest() || eVar.isDynamic())) {
                this.ada.addToList(new com.android.launcher3.util.b(eVar.getActivity(), eVar.getUserHandle()), eVar.getId());
            }
        }
    }
}
