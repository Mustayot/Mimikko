package com.mimikko.user.function.task;

import android.support.v4.app.NotificationCompat;
import def.aub;
import def.zt;

/* compiled from: TaskModel.java */
/* loaded from: classes2.dex */
public class d {

    @zt(aub.bOS)
    String cover;

    @zt("id")
    String dtV;

    @zt(NotificationCompat.CATEGORY_PROGRESS)
    int dtW;

    @zt("max")
    int dtX;

    @zt("rewardType")
    int dtY;

    @zt("exchangeable")
    boolean exchangeable;

    @zt("exchanged")
    boolean exchanged;

    @zt("name")
    String name;

    @zt("summary")
    String summary;

    @zt("taskId")
    int taskId;

    public String toString() {
        return "TaskModel{serverId='" + this.dtV + "', name='" + this.name + "', summary='" + this.summary + "', cover='" + this.cover + "', taskProgress=" + this.dtW + ", taskMaxProgress=" + this.dtX + ", exchangeable=" + this.exchangeable + ", exchanged=" + this.exchanged + ", taskId='" + this.taskId + "'}";
    }
}
