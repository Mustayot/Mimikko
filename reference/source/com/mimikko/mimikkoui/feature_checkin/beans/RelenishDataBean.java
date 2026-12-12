package com.mimikko.mimikkoui.feature_checkin.beans;

import def.zt;

/* loaded from: classes.dex */
public class RelenishDataBean {

    @zt("signDate")
    private String signDate;

    @zt("signDay")
    private String signDay;

    @zt("signWeek")
    private String signWeek;

    @zt("isSign")
    private boolean isSign = false;

    @zt("isReplenishDate")
    private boolean isReplenishDate = false;

    public String getSignWeek() {
        return this.signWeek;
    }

    public void setSignWeek(String str) {
        this.signWeek = str;
    }

    public String getSignDay() {
        return this.signDay;
    }

    public void setSignDay(String str) {
        this.signDay = str;
    }

    public boolean isSign() {
        return this.isSign;
    }

    public void setSign(boolean z) {
        this.isSign = z;
    }

    public boolean isReplenishDate() {
        return this.isReplenishDate;
    }

    public void setReplenishDate(boolean z) {
        this.isReplenishDate = z;
    }

    public String getSignDate() {
        return this.signDate;
    }

    public void setSignDate(String str) {
        this.signDate = str;
    }
}
