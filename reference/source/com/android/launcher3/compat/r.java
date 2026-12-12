package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.content.Intent;
import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.bf;

/* compiled from: UserHandleCompat.java */
/* loaded from: classes.dex */
public class r {
    private UserHandle xA;

    private r(UserHandle userHandle) {
        this.xA = userHandle;
    }

    private r() {
    }

    @TargetApi(17)
    public static r oX() {
        if (bf.Jy) {
            return new r(Process.myUserHandle());
        }
        return new r();
    }

    public static r c(UserHandle userHandle) {
        if (userHandle == null) {
            return null;
        }
        return new r(userHandle);
    }

    public UserHandle getUser() {
        return this.xA;
    }

    public static UserHandle oY() {
        return oX().getUser();
    }

    public String toString() {
        return bf.Jy ? this.xA.toString() : "";
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof r)) {
            return false;
        }
        if (bf.Jy) {
            return this.xA.equals(((r) obj).xA);
        }
        return true;
    }

    public int hashCode() {
        if (bf.Jy) {
            return this.xA.hashCode();
        }
        return 0;
    }

    public void a(Intent intent, String str) {
        if (!bf.Jv || this.xA == null) {
            return;
        }
        intent.putExtra(str, this.xA);
    }
}
