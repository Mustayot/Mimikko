package com.mimikko.user.beans;

import def.zt;

/* loaded from: classes2.dex */
public class ResignTimesViewInfo {

    @zt("CanResignTimes")
    private int canResignTimes;

    @zt("ExpireTime")
    private String expireTime;

    public String getExpireTime() {
        return this.expireTime;
    }

    public void setExpireTime(String str) {
        this.expireTime = str;
    }

    public int getCanResignTimes() {
        return this.canResignTimes;
    }

    public void setCanResignTimes(int i) {
        this.canResignTimes = i;
    }
}
