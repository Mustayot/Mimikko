package com.mimikko.mimikkoui.feature_checkin.function.resignin;

/* compiled from: ReSignBean.java */
/* loaded from: classes.dex */
public class a {
    public static final int STATUS_NONE = 0;
    public static final int bWS = 1;
    public static final int bWT = 2;
    public static final int bWU = 3;
    private int bWV;
    private int status;
    private long timeStamp;

    public a(long j, int i, int i2) {
        this.status = 0;
        this.timeStamp = j;
        this.bWV = i;
        this.status = i2;
    }

    public long getTimeStamp() {
        return this.timeStamp;
    }

    public void setTimeStamp(long j) {
        this.timeStamp = j;
    }

    public int acu() {
        return this.bWV;
    }

    public void jY(int i) {
        this.bWV = i;
    }

    public int getStatus() {
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public String toString() {
        return "ReSignBean{timeStamp=" + this.timeStamp + ", dayStamp=" + this.bWV + ", status=" + this.status + '}';
    }
}
