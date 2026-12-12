package com.mimikko.servant.beans;

import java.util.Date;

/* loaded from: classes2.dex */
public class ServantStatus {
    private Date lastRewardDate;
    private Date lastShareDate;
    private Date lastSignDate;
    private int level;
    private long love;
    private int signCount;

    public long getLove() {
        return this.love;
    }

    public void setLove(long j) {
        this.love = j;
    }

    public int getLevel() {
        return this.level;
    }

    public void setLevel(int i) {
        this.level = i;
    }

    public Date getLastRewardDate() {
        return this.lastRewardDate;
    }

    public void setLastRewardDate(Date date) {
        this.lastRewardDate = date;
    }

    public Date getLastShareDate() {
        return this.lastShareDate;
    }

    public void setLastShareDate(Date date) {
        this.lastShareDate = date;
    }

    public Date getLastSignDate() {
        return this.lastSignDate;
    }

    public void setLastSignDate(Date date) {
        this.lastSignDate = date;
    }

    public int getSignCount() {
        return this.signCount;
    }

    public void setSignCount(int i) {
        this.signCount = i;
    }
}
