package com.mimikko.mimikkoui.launcher3.customization;

import android.os.UserHandle;
import com.android.launcher3.ab;
import com.android.launcher3.ad;
import com.android.launcher3.compat.f;
import com.android.launcher3.d;
import com.android.launcher3.e;
import com.android.launcher3.t;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/* compiled from: MimikkoAllAppsList.java */
/* loaded from: classes2.dex */
public class b extends com.android.launcher3.b {
    private List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> ckE;

    public b(t tVar, d dVar) {
        super(tVar, dVar);
        this.ckE = new ArrayList();
    }

    @Override // com.android.launcher3.b
    public void clear() {
        super.clear();
        this.ckE.clear();
    }

    public void a(e eVar, f fVar, HashSet<com.android.launcher3.util.b> hashSet) {
        a(eVar, fVar);
        if (hashSet == null || hashSet.size() < 1) {
            return;
        }
        if (hashSet.contains(new com.android.launcher3.util.b(eVar.componentName, eVar.getUser()))) {
            eVar.N(true);
            this.pk.a((ab) eVar, fVar, false);
            this.ckE.add(eVar);
            return;
        }
        eVar.N(false);
    }

    public void a(com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        if (this.ckE.contains(bVar)) {
            this.ckE.remove(bVar);
        }
    }

    public void as(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        for (com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar : list) {
            if (!this.ckE.contains(bVar)) {
                this.ckE.add(bVar);
            }
        }
    }

    @Override // com.android.launcher3.b
    public void a(String str, UserHandle userHandle) {
        ArrayList<e> arrayList = this.pg;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            e eVar = arrayList.get(size);
            if (eVar.yl.equals(userHandle) && str.equals(eVar.componentName.getPackageName())) {
                this.pi.add(eVar);
                arrayList.remove(size);
                ad kv = ad.kv();
                if (kv != null) {
                    kv.kx().a(eVar);
                }
            }
        }
    }

    public List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> aiA() {
        return this.ckE;
    }

    public void at(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        this.ckE = list;
    }
}
