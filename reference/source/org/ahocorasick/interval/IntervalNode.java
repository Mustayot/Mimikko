package org.ahocorasick.interval;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* loaded from: classes2.dex */
public class IntervalNode {
    private IntervalNode dZg;
    private IntervalNode dZh;
    private int dZi;
    private List<c> dZj = new ArrayList();

    private enum Direction {
        LEFT,
        RIGHT
    }

    public IntervalNode(List<c> list) {
        this.dZg = null;
        this.dZh = null;
        this.dZi = cj(list);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (c cVar : list) {
            if (cVar.getEnd() < this.dZi) {
                arrayList.add(cVar);
            } else if (cVar.getStart() > this.dZi) {
                arrayList2.add(cVar);
            } else {
                this.dZj.add(cVar);
            }
        }
        if (arrayList.size() > 0) {
            this.dZg = new IntervalNode(arrayList);
        }
        if (arrayList2.size() > 0) {
            this.dZh = new IntervalNode(arrayList2);
        }
    }

    public int cj(List<c> list) {
        int i = -1;
        int i2 = -1;
        for (c cVar : list) {
            int start = cVar.getStart();
            int end = cVar.getEnd();
            if (i == -1 || start < i) {
                i = start;
            }
            if (i2 == -1 || end > i2) {
                i2 = end;
            }
        }
        return (i + i2) / 2;
    }

    public List<c> a(c cVar) {
        ArrayList arrayList = new ArrayList();
        if (this.dZi < cVar.getStart()) {
            a(cVar, arrayList, a(this.dZh, cVar));
            a(cVar, arrayList, c(cVar));
        } else if (this.dZi > cVar.getEnd()) {
            a(cVar, arrayList, a(this.dZg, cVar));
            a(cVar, arrayList, b(cVar));
        } else {
            a(cVar, arrayList, this.dZj);
            a(cVar, arrayList, a(this.dZg, cVar));
            a(cVar, arrayList, a(this.dZh, cVar));
        }
        return arrayList;
    }

    protected void a(c cVar, List<c> list, List<c> list2) {
        for (c cVar2 : list2) {
            if (!cVar2.equals(cVar)) {
                list.add(cVar2);
            }
        }
    }

    protected List<c> b(c cVar) {
        return a(cVar, Direction.LEFT);
    }

    protected List<c> c(c cVar) {
        return a(cVar, Direction.RIGHT);
    }

    protected List<c> a(c cVar, Direction direction) {
        ArrayList arrayList = new ArrayList();
        for (c cVar2 : this.dZj) {
            switch (direction) {
                case LEFT:
                    if (cVar2.getStart() <= cVar.getEnd()) {
                        arrayList.add(cVar2);
                        break;
                    } else {
                        break;
                    }
                case RIGHT:
                    if (cVar2.getEnd() >= cVar.getStart()) {
                        arrayList.add(cVar2);
                        break;
                    } else {
                        break;
                    }
            }
        }
        return arrayList;
    }

    protected List<c> a(IntervalNode intervalNode, c cVar) {
        if (intervalNode != null) {
            return intervalNode.a(cVar);
        }
        return Collections.emptyList();
    }
}
