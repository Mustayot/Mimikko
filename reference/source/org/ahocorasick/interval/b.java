package org.ahocorasick.interval;

import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.TreeSet;

/* compiled from: IntervalTree.java */
/* loaded from: classes2.dex */
public class b {
    private IntervalNode dZm;

    public b(List<c> list) {
        this.dZm = null;
        this.dZm = new IntervalNode(list);
    }

    public List<c> ck(List<c> list) {
        Collections.sort(list, new e());
        TreeSet treeSet = new TreeSet();
        for (c cVar : list) {
            if (!treeSet.contains(cVar)) {
                treeSet.addAll(a(cVar));
            }
        }
        Iterator it = treeSet.iterator();
        while (it.hasNext()) {
            list.remove((c) it.next());
        }
        Collections.sort(list, new d());
        return list;
    }

    public List<c> a(c cVar) {
        return this.dZm.a(cVar);
    }
}
