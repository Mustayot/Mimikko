package com.mimikko.mimikkoui.task;

import android.os.Build;
import android.support.annotation.Nullable;
import android.util.SparseArray;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes2.dex */
public enum TaskType {
    QUICK_MENU(1001, 6, f.cPt, false),
    SCHEDULE(2001, 7, f.cPu, false),
    LAUNCHER_APP_INFO(1004, 2, f.cPt, false),
    OVERVIEW(1003, 7, f.cPt, false),
    OVERVIEW_QUICK_ENTRY(f.cPl, 8, f.cPt, false),
    CHECK_IN(1006, 7, f.cPu, false),
    TASK_NOTE(f.cPc, 6, f.cPt, false),
    APP_DRAWER(1007, 6, f.cPt, false),
    MY_SERVANT(f.cPj, 7, f.cPu, false),
    USER_CENTER(f.cPh, 10, f.cPu, false),
    WALLPAPER(f.cPi, 8, f.cPu, false),
    BANGUMI(f.cPk, 7, f.cPu, false),
    STORE(f.cPn, 5, f.cPu, false),
    CUSTOM_SKIN(f.cPm, 4, f.cPu, false),
    AMWAY_DAILY(f.cPp, 5, f.cPu, false),
    NEWS(f.cPo, 4, f.cPu, false),
    MY_REWARD(f.cPq, 3, com.mimikko.user.c.dlw, true),
    GUIDE_SCHEDULE_BIRTHDAY(f.cPr, 1, "", true),
    STATION_WEATHER_PLUGIN(f.cPs, 1, "", true);

    public int maxStep;
    public String path;
    public boolean showFirst;
    public int taskId;
    private static final SparseArray<TaskType> cPD = new SparseArray<>();
    private static final Set<TaskType> cPC = new HashSet(Arrays.asList(QUICK_MENU, SCHEDULE, LAUNCHER_APP_INFO, OVERVIEW, OVERVIEW_QUICK_ENTRY, CHECK_IN, TASK_NOTE, APP_DRAWER, MY_SERVANT, USER_CENTER, BANGUMI, WALLPAPER, STORE, CUSTOM_SKIN, NEWS, MY_REWARD));

    static {
        if (Build.VERSION.SDK_INT < 21) {
            cPC.remove(TASK_NOTE);
        }
    }

    TaskType(int i, int i2, String str, boolean z) {
        this.taskId = i;
        this.maxStep = i2;
        this.path = str;
        this.showFirst = z;
    }

    @Nullable
    public static TaskType fromId(int i) {
        if (cPD.size() == 0) {
            for (TaskType taskType : values()) {
                cPD.put(taskType.taskId, taskType);
            }
        }
        return cPD.get(i);
    }

    public static boolean hasSupportedTask(int i) {
        return cPC.contains(fromId(i));
    }
}
