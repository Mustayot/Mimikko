package com.mimikko.mimikkoui.compressor.compression;

/* compiled from: Sample.java */
/* loaded from: classes.dex */
public class e {
    private long offset;
    private long size;

    public e(long j, long j2) {
        this.offset = 0L;
        this.size = 0L;
        this.offset = j;
        this.size = j2;
    }

    public long BW() {
        return this.offset;
    }

    public long getSize() {
        return this.size;
    }
}
