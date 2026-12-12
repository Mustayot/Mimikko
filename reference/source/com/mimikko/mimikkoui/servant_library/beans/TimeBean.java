package com.mimikko.mimikkoui.servant_library.beans;

/* loaded from: classes2.dex */
public class TimeBean {
    private int beginHour;
    private int beginMinute;
    private String code;
    private int endHour;
    private int endMinute;

    public TimeBean() {
    }

    public TimeBean(int i, int i2, int i3, int i4, String str) {
        this.beginHour = i;
        this.beginMinute = i2;
        this.endHour = i3;
        this.endMinute = i4;
        this.code = str;
    }

    public int getBeginHour() {
        return this.beginHour;
    }

    public void setBeginHour(int i) {
        this.beginHour = i;
    }

    public int getBeginMinute() {
        return this.beginMinute;
    }

    public void setBeginMinute(int i) {
        this.beginMinute = i;
    }

    public int getEndHour() {
        return this.endHour;
    }

    public void setEndHour(int i) {
        this.endHour = i;
    }

    public int getEndMinute() {
        return this.endMinute;
    }

    public void setEndMinute(int i) {
        this.endMinute = i;
    }

    public String getCode() {
        return this.code;
    }

    public void setCode(String str) {
        this.code = str;
    }
}
