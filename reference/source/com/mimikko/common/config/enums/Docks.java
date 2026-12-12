package com.mimikko.common.config.enums;

import com.mimikko.common.c;

/* loaded from: classes.dex */
public enum Docks {
    DOCK_DEF(0, c.h.ic_dock_default),
    DOCK_1(1, c.h.ic_dock_1),
    DOCK_2(2, c.h.ic_dock_2),
    DOCK_3(4, c.h.ic_dock_3);

    private int resId;
    private int type;

    Docks(int i, int i2) {
        this.type = i;
        this.resId = i2;
    }

    public static int getResId(int i) {
        for (Docks docks : values()) {
            if (docks.getType() == i) {
                return docks.getResId();
            }
        }
        return 0;
    }

    public static Docks from(int i) {
        for (Docks docks : values()) {
            if (docks.getType() == i) {
                return docks;
            }
        }
        return null;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public int getResId() {
        return this.resId;
    }

    public void setResId(int i) {
        this.resId = i;
    }
}
