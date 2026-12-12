package com.android.launcher3.popup;

import android.content.ComponentName;
import android.service.notification.StatusBarNotification;
import android.support.annotation.NonNull;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.bf;
import com.android.launcher3.notification.NotificationListener;
import com.android.launcher3.notification.c;
import com.android.launcher3.popup.b;
import com.android.launcher3.util.r;
import com.android.launcher3.util.u;
import def.gs;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* compiled from: PopupDataProvider.java */
/* loaded from: classes.dex */
public class a implements NotificationListener.b {
    private static final boolean LOGD = false;
    private static final String TAG = "PopupDataProvider";
    private static final b[] ahL = {new b.a(), new b.C0018b()};
    public static final b ahM = ahL[0];
    private r<com.android.launcher3.util.b, String> ahN = new r<>();
    private Map<u, gs> ahO = new HashMap();
    private final Launcher pD;

    public a(Launcher launcher) {
        this.pD = launcher;
    }

    @Override // com.android.launcher3.notification.NotificationListener.b
    public void a(u uVar, c cVar, boolean z) {
        boolean a;
        gs gsVar = this.ahO.get(uVar);
        if (gsVar != null) {
            if (z) {
                a = gsVar.b(cVar);
            } else {
                a = gsVar.a(cVar);
            }
            if (gsVar.oG().size() == 0) {
                this.ahO.remove(uVar);
            }
        } else if (z) {
            a = false;
        } else {
            gs gsVar2 = new gs(uVar);
            gsVar2.a(cVar);
            this.ahO.put(uVar, gsVar2);
            a = true;
        }
        a(bf.o(uVar), a);
    }

    @Override // com.android.launcher3.notification.NotificationListener.b
    public void a(u uVar, c cVar) {
        gs gsVar = this.ahO.get(uVar);
        if (gsVar == null || !gsVar.b(cVar)) {
            return;
        }
        if (gsVar.oG().size() == 0) {
            this.ahO.remove(uVar);
        }
        e(bf.o(uVar));
        PopupContainerWithArrow h = PopupContainerWithArrow.h(this.pD);
        if (h != null) {
            h.f(this.ahO);
        }
    }

    @Override // com.android.launcher3.notification.NotificationListener.b
    public void s(List<StatusBarNotification> list) {
        if (list == null) {
            return;
        }
        HashMap hashMap = new HashMap(this.ahO);
        this.ahO.clear();
        for (StatusBarNotification statusBarNotification : list) {
            u d = u.d(statusBarNotification);
            gs gsVar = this.ahO.get(d);
            if (gsVar == null) {
                gsVar = new gs(d);
                this.ahO.put(d, gsVar);
            }
            gsVar.a(c.a(statusBarNotification));
        }
        for (u uVar : this.ahO.keySet()) {
            gs gsVar2 = (gs) hashMap.get(uVar);
            gs gsVar3 = this.ahO.get(uVar);
            if (gsVar2 == null) {
                hashMap.put(uVar, gsVar3);
            } else if (!gsVar2.a(gsVar3)) {
                hashMap.remove(uVar);
            }
        }
        if (!hashMap.isEmpty()) {
            e(hashMap.keySet());
        }
        PopupContainerWithArrow h = PopupContainerWithArrow.h(this.pD);
        if (h != null) {
            h.f(hashMap);
        }
    }

    private void e(Set<u> set) {
        a(set, true);
    }

    private void a(Set<u> set, boolean z) {
        Iterator<u> it = set.iterator();
        while (it.hasNext()) {
            gs gsVar = this.ahO.get(it.next());
            if (gsVar != null && !d(gsVar) && !z) {
                it.remove();
            }
        }
        if (set.isEmpty()) {
            return;
        }
        this.pD.c(set);
    }

    private boolean d(gs gsVar) {
        boolean oI = gsVar.oI();
        NotificationListener rQ = NotificationListener.rQ();
        com.android.launcher3.notification.b bVar = null;
        if (rQ != null && gsVar.oG().size() >= 1) {
            Iterator<c> it = gsVar.oG().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                StatusBarNotification[] activeNotifications = rQ.getActiveNotifications(new String[]{it.next().afQ});
                if (activeNotifications != null && activeNotifications.length == 1) {
                    com.android.launcher3.notification.b bVar2 = new com.android.launcher3.notification.b(this.pD, activeNotifications[0]);
                    if (bVar2.rP()) {
                        bVar = bVar2;
                        break;
                    }
                }
            }
        }
        gsVar.a(bVar);
        return oI || gsVar.oI();
    }

    public void c(r<com.android.launcher3.util.b, String> rVar) {
        this.ahN = rVar;
    }

    public List<String> o(aa aaVar) {
        if (!bf.Jv) {
            return Collections.EMPTY_LIST;
        }
        if (!com.android.launcher3.shortcuts.a.s(aaVar)) {
            return Collections.EMPTY_LIST;
        }
        ComponentName iQ = aaVar.iQ();
        if (iQ == null) {
            return Collections.EMPTY_LIST;
        }
        List<String> list = (List) this.ahN.get(new com.android.launcher3.util.b(iQ, aaVar.yl));
        return list == null ? Collections.EMPTY_LIST : list;
    }

    public gs p(aa aaVar) {
        if (com.android.launcher3.shortcuts.a.s(aaVar)) {
            return this.ahO.get(u.u(aaVar));
        }
        return null;
    }

    @NonNull
    public List<c> q(aa aaVar) {
        gs p = p(aaVar);
        return p == null ? Collections.EMPTY_LIST : p.oG();
    }

    @NonNull
    public List<StatusBarNotification> t(List<c> list) {
        NotificationListener rQ = NotificationListener.rQ();
        if (rQ == null) {
            return Collections.EMPTY_LIST;
        }
        return rQ.r(list);
    }

    @NonNull
    public List<b> r(aa aaVar) {
        ArrayList arrayList = new ArrayList();
        for (b bVar : ahL) {
            if (bVar.b(this.pD, aaVar) != null) {
                arrayList.add(bVar);
            }
        }
        return arrayList;
    }

    public void cancelNotification(String str) {
        NotificationListener rQ = NotificationListener.rQ();
        if (rQ == null || !bf.Jv) {
            return;
        }
        rQ.cancelNotification(str);
    }
}
