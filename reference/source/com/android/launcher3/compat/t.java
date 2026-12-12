package com.android.launcher3.compat;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.UserHandle;
import android.os.UserManager;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* compiled from: UserManagerCompatV17.java */
/* loaded from: classes.dex */
public class t extends s {
    private static final String SS = "user_creation_time_";
    protected com.android.launcher3.util.n<UserHandle> ST;
    protected HashMap<UserHandle, Long> SU;
    protected UserManager Sm;
    private final Context mContext;

    @Override // com.android.launcher3.compat.s
    public CharSequence a(CharSequence charSequence, UserHandle userHandle) {
        return null;
    }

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

    t(Context context) {
        this.Sm = (UserManager) context.getSystemService("user");
        this.mContext = context;
    }

    public long a(r rVar) {
        synchronized (this) {
            if (this.SU != null) {
                Long l = this.SU.get(rVar);
                return l == null ? 0L : l.longValue();
            }
            return this.Sm.getSerialNumberForUser(rVar.getUser());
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
    public long getUserCreationTime(UserHandle userHandle) {
        SharedPreferences aR = com.android.launcher3.util.q.aR(this.mContext);
        String str = SS + getSerialNumberForUser(userHandle);
        if (!aR.contains(str)) {
            aR.edit().putLong(str, System.currentTimeMillis()).apply();
        }
        return aR.getLong(str, 0L);
    }

    @Override // com.android.launcher3.compat.s
    public List<UserHandle> getUserProfiles() {
        return new ArrayList<UserHandle>() { // from class: com.android.launcher3.compat.t.1
            {
                add(r.oX().getUser());
            }
        };
    }

    @Override // com.android.launcher3.compat.s
    public long getSerialNumberForUser(UserHandle userHandle) {
        synchronized (this) {
            if (this.SU != null) {
                Long l = this.SU.get(userHandle);
                return l == null ? 0L : l.longValue();
            }
            return this.Sm.getSerialNumberForUser(userHandle);
        }
    }

    @Override // com.android.launcher3.compat.s
    public void oZ() {
        synchronized (this) {
            this.ST = new com.android.launcher3.util.n<>();
            this.SU = new HashMap<>(4);
            r oX = r.oX();
            long serialNumberForUser = this.Sm.getSerialNumberForUser(oX.getUser());
            this.ST.put(serialNumberForUser, oX.getUser());
            this.SU.put(oX.getUser(), Long.valueOf(serialNumberForUser));
        }
    }
}
