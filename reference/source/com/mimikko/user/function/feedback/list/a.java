package com.mimikko.user.function.feedback.list;

import def.zt;

/* compiled from: FeedbackListItem.java */
/* loaded from: classes2.dex */
public class a {

    @zt("createTime")
    public long createTime;

    @zt("issueIid")
    public int dnE;

    @zt("issueState")
    public String dpe;

    @zt("issueTitle")
    public String dpf;

    @zt("content")
    public String dpg;

    @zt("updateTime")
    public long updateTime;

    @zt("userId")
    public String userId;

    public String toString() {
        return "FeedbackListItem{createTime=" + this.createTime + ", updateTime=" + this.updateTime + ", userId='" + this.userId + "', issueId=" + this.dnE + ", issueState='" + this.dpe + "', issueTitle='" + this.dpf + "', issueContent='" + this.dpg + "'}";
    }
}
