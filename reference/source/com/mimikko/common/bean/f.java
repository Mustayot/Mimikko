package com.mimikko.common.bean;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.zt;
import java.util.List;

/* compiled from: PagedDataSet.java */
/* loaded from: classes.dex */
public class f<T> {

    @zt(FileDownloadModel.bAf)
    private long bAd;

    @zt("page")
    private long bHT;

    @zt("rows")
    private List<T> rows;

    public List<T> getRows() {
        return this.rows;
    }

    public void setRows(List<T> list) {
        this.rows = list;
    }

    public long XC() {
        return this.bHT;
    }

    public void bX(long j) {
        this.bHT = j;
    }

    public long getTotal() {
        return this.bAd;
    }

    public void bR(long j) {
        this.bAd = j;
    }

    public String toString() {
        return "PagedDataSet{rows=" + this.rows + ", page=" + this.bHT + ", total=" + this.bAd + '}';
    }
}
