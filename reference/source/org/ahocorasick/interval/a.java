package org.ahocorasick.interval;

/* compiled from: Interval.java */
/* loaded from: classes2.dex */
public class a implements c {
    private int end;
    private int start;

    public a(int i, int i2) {
        this.start = i;
        this.end = i2;
    }

    @Override // org.ahocorasick.interval.c
    public int getStart() {
        return this.start;
    }

    @Override // org.ahocorasick.interval.c
    public int getEnd() {
        return this.end;
    }

    @Override // org.ahocorasick.interval.c
    public int size() {
        return (this.end - this.start) + 1;
    }

    public boolean a(a aVar) {
        return this.start <= aVar.getEnd() && this.end >= aVar.getStart();
    }

    public boolean sJ(int i) {
        return this.start <= i && i <= this.end;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.start == cVar.getStart() && this.end == cVar.getEnd();
    }

    public int hashCode() {
        return (this.start % 100) + (this.end % 100);
    }

    @Override // java.lang.Comparable
    public int compareTo(Object obj) {
        if (!(obj instanceof c)) {
            return -1;
        }
        c cVar = (c) obj;
        int start = this.start - cVar.getStart();
        return start != 0 ? start : this.end - cVar.getEnd();
    }

    public String toString() {
        return this.start + ":" + this.end;
    }
}
