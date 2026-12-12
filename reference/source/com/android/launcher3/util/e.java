package com.android.launcher3.util;

/* compiled from: FlagOp.java */
/* loaded from: classes.dex */
public abstract class e {
    public static e alS = new e() { // from class: com.android.launcher3.util.e.1
    };

    public int bB(int i) {
        return i;
    }

    private e() {
    }

    public static e bC(final int i) {
        return new e() { // from class: com.android.launcher3.util.e.2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super();
            }

            @Override // com.android.launcher3.util.e
            public int bB(int i2) {
                return i2 | i;
            }
        };
    }

    public static e bD(final int i) {
        return new e() { // from class: com.android.launcher3.util.e.3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super();
            }

            @Override // com.android.launcher3.util.e
            public int bB(int i2) {
                return i2 & (i ^ (-1));
            }
        };
    }
}
