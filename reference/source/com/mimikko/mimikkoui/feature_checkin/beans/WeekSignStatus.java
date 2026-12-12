package com.mimikko.mimikkoui.feature_checkin.beans;

import def.zt;

/* loaded from: classes.dex */
public class WeekSignStatus {

    @zt("continuousSignDays")
    private int continuousSignDays;

    @zt("guidid")
    private String guidid;

    @zt("reward")
    private int reward;

    @zt("signDate")
    private String signDate;

    @zt("userid")
    private String userid;

    public String getGuidid() {
        return this.guidid;
    }

    public void setGuidid(String str) {
        this.guidid = str;
    }

    public String getUserid() {
        return this.userid;
    }

    public void setUserid(String str) {
        this.userid = str;
    }

    public int getContinuousSignDays() {
        return this.continuousSignDays;
    }

    public void setContinuousSignDays(int i) {
        this.continuousSignDays = i;
    }

    public String getSignDate() {
        return this.signDate;
    }

    public void setSignDate(String str) {
        this.signDate = str;
    }

    public int getReward() {
        return this.reward;
    }

    public void setReward(int i) {
        this.reward = i;
    }
}
