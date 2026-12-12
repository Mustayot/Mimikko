package com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.beans;

import java.util.List;

/* loaded from: classes2.dex */
public class GreetingModel {
    private List<String> content;
    private int endTime;
    private int startTime;
    private int type;

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public int getStartTime() {
        return this.startTime;
    }

    public void setStartTime(int i) {
        this.startTime = i;
    }

    public int getEndTime() {
        return this.endTime;
    }

    public void setEndTime(int i) {
        this.endTime = i;
    }

    public List<String> getContent() {
        return this.content;
    }

    public void setContent(List<String> list) {
        this.content = list;
    }

    public String toString() {
        return "{ Type = " + this.type + "\tStartTime: " + this.startTime + "\tEndTime: " + this.endTime + "\tContent: " + this.content.toString() + " }";
    }
}
