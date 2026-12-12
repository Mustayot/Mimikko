package com.liulishuo.filedownloader.model;

import android.content.ContentValues;
import def.apf;
import java.util.List;

/* compiled from: ConnectionModel.java */
/* loaded from: classes.dex */
public class a {
    public static final String ID = "id";
    public static final String bzS = "connectionIndex";
    public static final String bzT = "startOffset";
    public static final String bzU = "currentOffset";
    public static final String bzV = "endOffset";
    private long bxK;
    private long bxL;
    private long bxM;
    private int id;
    private int index;

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public int getIndex() {
        return this.index;
    }

    public void setIndex(int i) {
        this.index = i;
    }

    public long getStartOffset() {
        return this.bxK;
    }

    public void setStartOffset(long j) {
        this.bxK = j;
    }

    public long UH() {
        return this.bxL;
    }

    public void bN(long j) {
        this.bxL = j;
    }

    public long UI() {
        return this.bxM;
    }

    public void bO(long j) {
        this.bxM = j;
    }

    public ContentValues UJ() {
        ContentValues contentValues = new ContentValues();
        contentValues.put("id", Integer.valueOf(this.id));
        contentValues.put(bzS, Integer.valueOf(this.index));
        contentValues.put(bzT, Long.valueOf(this.bxK));
        contentValues.put(bzU, Long.valueOf(this.bxL));
        contentValues.put(bzV, Long.valueOf(this.bxM));
        return contentValues;
    }

    public static long ac(List<a> list) {
        long j = 0;
        for (a aVar : list) {
            j += aVar.UH() - aVar.getStartOffset();
        }
        return j;
    }

    public String toString() {
        return apf.h("id[%d] index[%d] range[%d, %d) current offset(%d)", Integer.valueOf(this.id), Integer.valueOf(this.index), Long.valueOf(this.bxK), Long.valueOf(this.bxM), Long.valueOf(this.bxL));
    }
}
