package com.liulishuo.filedownloader.event;

import def.apa;
import def.apc;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.concurrent.Executor;

/* compiled from: DownloadEventPoolImpl.java */
/* loaded from: classes.dex */
public class a implements d {
    private final Executor bzg = apa.p(10, "EventPool");
    private final HashMap<String, LinkedList<e>> bzh = new HashMap<>();

    @Override // com.liulishuo.filedownloader.event.d
    public boolean a(String str, e eVar) {
        boolean add;
        if (apc.bBo) {
            apc.e(this, "setListener %s", str);
        }
        if (eVar == null) {
            throw new IllegalArgumentException("listener must not be null!");
        }
        LinkedList<e> linkedList = this.bzh.get(str);
        if (linkedList == null) {
            synchronized (str.intern()) {
                linkedList = this.bzh.get(str);
                if (linkedList == null) {
                    HashMap<String, LinkedList<e>> hashMap = this.bzh;
                    LinkedList<e> linkedList2 = new LinkedList<>();
                    hashMap.put(str, linkedList2);
                    linkedList = linkedList2;
                }
            }
        }
        synchronized (str.intern()) {
            add = linkedList.add(eVar);
        }
        return add;
    }

    @Override // com.liulishuo.filedownloader.event.d
    public boolean b(String str, e eVar) {
        boolean remove;
        if (apc.bBo) {
            apc.e(this, "removeListener %s", str);
        }
        LinkedList<e> linkedList = this.bzh.get(str);
        if (linkedList == null) {
            synchronized (str.intern()) {
                linkedList = this.bzh.get(str);
            }
        }
        if (linkedList == null || eVar == null) {
            return false;
        }
        synchronized (str.intern()) {
            remove = linkedList.remove(eVar);
            if (linkedList.size() <= 0) {
                this.bzh.remove(str);
            }
        }
        return remove;
    }

    @Override // com.liulishuo.filedownloader.event.d
    public boolean b(c cVar) {
        if (apc.bBo) {
            apc.e(this, "publish %s", cVar.getId());
        }
        if (cVar == null) {
            throw new IllegalArgumentException("event must not be null!");
        }
        String id = cVar.getId();
        LinkedList<e> linkedList = this.bzh.get(id);
        if (linkedList == null) {
            synchronized (id.intern()) {
                linkedList = this.bzh.get(id);
                if (linkedList == null) {
                    if (apc.bBo) {
                        apc.c(this, "No listener for this event %s", id);
                    }
                    return false;
                }
            }
        }
        a(linkedList, cVar);
        return true;
    }

    @Override // com.liulishuo.filedownloader.event.d
    public void c(final c cVar) {
        if (apc.bBo) {
            apc.e(this, "asyncPublishInNewThread %s", cVar.getId());
        }
        if (cVar == null) {
            throw new IllegalArgumentException("event must not be null!");
        }
        this.bzg.execute(new Runnable() { // from class: com.liulishuo.filedownloader.event.a.1
            @Override // java.lang.Runnable
            public void run() {
                a.this.b(cVar);
            }
        });
    }

    private void a(LinkedList<e> linkedList, c cVar) {
        for (Object obj : linkedList.toArray()) {
            if (obj != null && ((e) obj).a(cVar)) {
                break;
            }
        }
        if (cVar.bzo != null) {
            cVar.bzo.run();
        }
    }
}
