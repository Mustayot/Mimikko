package com.android.launcher3.model;

import android.content.Context;
import android.os.UserHandle;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.bb;
import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.util.r;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* compiled from: ShortcutsChangedTask.java */
/* loaded from: classes.dex */
public class n extends b {
    private final List<com.android.launcher3.shortcuts.e> afc;
    private final boolean afd;
    private final String mPackageName;
    private final UserHandle xA;

    public n(String str, List<com.android.launcher3.shortcuts.e> list, UserHandle userHandle, boolean z) {
        this.mPackageName = str;
        this.afc = list;
        this.xA = userHandle;
        this.afd = z;
    }

    @Override // com.android.launcher3.model.b
    public void a(ad adVar, c cVar, com.android.launcher3.b bVar) {
        Context context = adVar.getContext();
        com.android.launcher3.shortcuts.a aM = com.android.launcher3.shortcuts.a.aM(context);
        aM.u(this.afc);
        HashSet hashSet = new HashSet();
        r rVar = new r();
        HashSet hashSet2 = new HashSet();
        Iterator<aa> it = cVar.acS.iterator();
        while (it.hasNext()) {
            aa next = it.next();
            if (next.ze == 6) {
                bb bbVar = (bb) next;
                if (bbVar.getIntent().getPackage().equals(this.mPackageName) && bbVar.yl.equals(this.xA)) {
                    rVar.addToList(com.android.launcher3.shortcuts.f.t(bbVar), bbVar);
                    hashSet2.add(bbVar.mu());
                }
            }
        }
        ArrayList<bb> arrayList = new ArrayList<>();
        if (!rVar.isEmpty()) {
            for (com.android.launcher3.shortcuts.e eVar : aM.b(this.mPackageName, new ArrayList(hashSet2), this.xA)) {
                com.android.launcher3.shortcuts.f a = com.android.launcher3.shortcuts.f.a(eVar);
                List<bb> remove = rVar.remove(a);
                if (!eVar.isPinned()) {
                    hashSet.add(a);
                } else {
                    for (bb bbVar2 : remove) {
                        bbVar2.b(eVar, context);
                        bbVar2.zi = LauncherIcons.createShortcutIcon(eVar, context, bbVar2.zi);
                        arrayList.add(bbVar2);
                    }
                }
            }
        }
        hashSet.addAll(rVar.keySet());
        b(arrayList, this.xA);
        if (!rVar.isEmpty()) {
            d(com.android.launcher3.util.k.d(hashSet));
        }
        if (this.afd) {
            cVar.a(this.mPackageName, this.xA, this.afc);
            a(cVar);
        }
    }
}
