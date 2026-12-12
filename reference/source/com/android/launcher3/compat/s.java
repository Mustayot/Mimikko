package com.android.launcher3.compat;

import android.content.Context;
import android.os.UserHandle;
import com.android.launcher3.bf;
import java.util.List;

/* compiled from: UserManagerCompat.java */
/* loaded from: classes.dex */
public abstract class s {
    private static s SR;
    private static final Object Ss = new Object();

    public abstract CharSequence a(CharSequence charSequence, UserHandle userHandle);

    public abstract long getSerialNumberForUser(UserHandle userHandle);

    public abstract long getUserCreationTime(UserHandle userHandle);

    public abstract UserHandle getUserForSerialNumber(long j);

    public abstract List<UserHandle> getUserProfiles();

    public abstract boolean isDemoUser();

    public abstract boolean isQuietModeEnabled(UserHandle userHandle);

    public abstract boolean isUserUnlocked(UserHandle userHandle);

    public abstract void oZ();

    protected s() {
    }

    public static s ap(Context context) {
        s sVar;
        synchronized (Ss) {
            if (SR == null) {
                if (bf.Jr) {
                    SR = new x(context.getApplicationContext());
                } else if (bf.Js) {
                    SR = new w(context.getApplicationContext());
                } else if (bf.Jt) {
                    SR = new v(context.getApplicationContext());
                } else if (bf.Jv) {
                    SR = new u(context.getApplicationContext());
                } else {
                    SR = new t(context.getApplicationContext());
                }
            }
            sVar = SR;
        }
        return sVar;
    }
}
