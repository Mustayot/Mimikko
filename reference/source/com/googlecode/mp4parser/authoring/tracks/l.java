package com.googlecode.mp4parser.authoring.tracks;

import def.aay;
import def.abd;
import def.abf;
import def.abg;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import def.uv;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;
import java.util.ListIterator;

/* compiled from: CroppedTrack.java */
/* loaded from: classes.dex */
public class l extends aay {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    abf bcN;
    private int bcO;
    private int bcP;

    public l(abf abfVar, long j, long j2) {
        super("crop(" + abfVar.getName() + ")");
        this.bcN = abfVar;
        this.bcO = (int) j;
        this.bcP = (int) j2;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bcN.close();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.bcN.JY().subList(this.bcO, this.bcP);
    }

    @Override // def.abf
    public uk Dk() {
        return this.bcN.Dk();
    }

    @Override // def.abf
    public synchronized long[] JZ() {
        long[] jArr;
        jArr = new long[this.bcP - this.bcO];
        System.arraycopy(this.bcN.JZ(), this.bcO, jArr, 0, jArr.length);
        return jArr;
    }

    static List<uv.a> a(List<uv.a> list, long j, long j2) {
        uv.a next;
        if (list == null || list.isEmpty()) {
            return null;
        }
        long j3 = 0;
        ListIterator<uv.a> listIterator = list.listIterator();
        LinkedList linkedList = new LinkedList();
        while (true) {
            next = listIterator.next();
            if (next.getCount() + j3 > j) {
                break;
            }
            j3 += next.getCount();
        }
        if (next.getCount() + j3 >= j2) {
            linkedList.add(new uv.a(j2 - j, next.DH()));
            return linkedList;
        }
        linkedList.add(new uv.a((next.getCount() + j3) - j, next.DH()));
        long count = next.getCount();
        while (true) {
            j3 += count;
            if (!listIterator.hasNext()) {
                break;
            }
            next = listIterator.next();
            if (next.getCount() + j3 >= j2) {
                break;
            }
            linkedList.add(next);
            count = next.getCount();
        }
        linkedList.add(new uv.a(j2 - j3, next.DH()));
        return linkedList;
    }

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        return b(this.bcN.JJ(), this.bcO, this.bcP);
    }

    static List<ta.a> b(List<ta.a> list, long j, long j2) {
        ta.a next;
        if (list == null || list.isEmpty()) {
            return null;
        }
        long j3 = 0;
        ListIterator<ta.a> listIterator = list.listIterator();
        ArrayList arrayList = new ArrayList();
        while (true) {
            next = listIterator.next();
            if (next.getCount() + j3 > j) {
                break;
            }
            j3 += next.getCount();
        }
        if (next.getCount() + j3 >= j2) {
            arrayList.add(new ta.a((int) (j2 - j), next.getOffset()));
            return arrayList;
        }
        arrayList.add(new ta.a((int) ((next.getCount() + j3) - j), next.getOffset()));
        int count = next.getCount();
        while (true) {
            j3 += count;
            if (!listIterator.hasNext()) {
                break;
            }
            next = listIterator.next();
            if (next.getCount() + j3 >= j2) {
                break;
            }
            arrayList.add(next);
            count = next.getCount();
        }
        arrayList.add(new ta.a((int) (j2 - j3), next.getOffset()));
        return arrayList;
    }

    @Override // def.aay, def.abf
    public synchronized long[] JK() {
        if (this.bcN.JK() == null) {
            return null;
        }
        long[] JK = this.bcN.JK();
        int length = JK.length;
        int i = 0;
        while (i < JK.length && JK[i] < this.bcO) {
            i++;
        }
        while (length > 0 && this.bcP < JK[length - 1]) {
            length--;
        }
        long[] copyOfRange = Arrays.copyOfRange(this.bcN.JK(), i, length);
        for (int i2 = 0; i2 < copyOfRange.length; i2++) {
            copyOfRange[i2] = copyOfRange[i2] - this.bcO;
        }
        return copyOfRange;
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        if (this.bcN.JL() == null || this.bcN.JL().isEmpty()) {
            return null;
        }
        return this.bcN.JL().subList(this.bcO, this.bcP);
    }

    @Override // def.abf
    public abg Ka() {
        return this.bcN.Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.bcN.getHandler();
    }

    @Override // def.aay, def.abf
    public us JM() {
        return this.bcN.JM();
    }
}
