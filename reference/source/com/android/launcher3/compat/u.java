package com.android.launcher3.compat;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.ArrayMap;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: UserManagerCompatVL.java */
/* loaded from: classes.dex */
public class u extends s {
    private static final String SS = "user_creation_time_";
    protected com.android.launcher3.util.n<UserHandle> ST;
    protected ArrayMap<UserHandle, Long> SV;
    protected final UserManager Sm;
    private final PackageManager Sp;
    private final Context mContext;

    @Override // com.android.launcher3.compat.s
    public boolean isDemoUser() {
        return false;
    }

    @Override // com.android.launcher3.compat.s
    public boolean isQuietModeEnabled(UserHandle userHandle) {
        return false;
    }

    @Override // com.android.launcher3.compat.s
    public boolean isUserUnlocked(UserHandle userHandle) {
        return true;
    }

    u(Context context) {
        this.Sm = (UserManager) context.getSystemService("user");
        this.Sp = context.getPackageManager();
        this.mContext = context;
    }

    @Override // com.android.launcher3.compat.s
    public long getSerialNumberForUser(UserHandle userHandle) {
        synchronized (this) {
            if (this.SV != null) {
                Long l = this.SV.get(userHandle);
                return l == null ? 0L : l.longValue();
            }
            return this.Sm.getSerialNumberForUser(userHandle);
        }
    }

    @Override // com.android.launcher3.compat.s
    public UserHandle getUserForSerialNumber(long j) {
        synchronized (this) {
            if (this.ST != null) {
                return this.ST.get(j);
            }
            return this.Sm.getUserForSerialNumber(j);
        }
    }

    @Override // com.android.launcher3.compat.s
    public void oZ() {
        synchronized (this) {
            this.ST = new com.android.launcher3.util.n<>();
            this.SV = new ArrayMap<>();
            List<UserHandle> userProfiles = this.Sm.getUserProfiles();
            if (userProfiles != null) {
                for (UserHandle userHandle : userProfiles) {
                    long serialNumberForUser = this.Sm.getSerialNumberForUser(userHandle);
                    this.ST.put(serialNumberForUser, userHandle);
                    this.SV.put(userHandle, Long.valueOf(serialNumberForUser));
                }
            }
        }
    }

    @Override // com.android.launcher3.compat.s
    public List<UserHandle> getUserProfiles() {
        synchronized (this) {
            if (this.ST != null) {
                return new ArrayList(this.SV.keySet());
            }
            List<UserHandle> userProfiles = this.Sm.getUserProfiles();
            return userProfiles == null ? Collections.emptyList() : userProfiles;
        }
    }

    @Override // com.android.launcher3.compat.s
    public CharSequence a(CharSequence charSequence, UserHandle userHandle) {
        return userHandle == null ? charSequence : this.Sp.getUserBadgedLabel(charSequence, userHandle);
    }

    @Override // com.android.launcher3.compat.s
    public long getUserCreationTime(UserHandle userHandle) {
        SharedPreferences aR = com.android.launcher3.util.q.aR(this.mContext);
        String str = SS + getSerialNumberForUser(userHandle);
        if (!aR.contains(str)) {
            aR.edit().putLong(str, System.currentTimeMillis()).apply();
        }
        return aR.getLong(str, 0L);
    }
}
