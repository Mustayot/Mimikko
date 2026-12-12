package com.mimikko.common.bean;

import def.zt;
import java.util.Date;

/* compiled from: HotKeyWord.java */
/* loaded from: classes.dex */
public class b {

    @zt("CreationDate")
    private Date CreationDate;

    @zt("HotKeywordId")
    private String bHM;

    @zt("HotKeywordName")
    private String bHN;

    @zt("Editor")
    private String bHO;

    @zt("SearchTimes")
    private long bHP;

    @zt("Blocked")
    private boolean bHQ;

    @zt("Index")
    private int bHR;

    @zt("ChangeDate")
    private Date bHS;

    public void et(String str) {
        this.bHM = str;
    }

    public String Xy() {
        return this.bHM;
    }

    public void eu(String str) {
        this.bHN = str;
    }

    public String Xz() {
        return this.bHN;
    }

    public void setBlocked(boolean z) {
        this.bHQ = z;
    }

    public boolean XA() {
        return this.bHQ;
    }
}
