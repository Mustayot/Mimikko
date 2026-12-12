package com.android.launcher3.shortcuts;

import android.content.ComponentName;
import android.content.Intent;
import android.os.UserHandle;
import com.android.launcher3.aa;

/* compiled from: ShortcutKey.java */
/* loaded from: classes.dex */
public class f extends com.android.launcher3.util.b {
    public f(String str, UserHandle userHandle, String str2) {
        super(new ComponentName(str, str2), userHandle);
    }

    public String getId() {
        return this.componentName.getClassName();
    }

    public static f a(e eVar) {
        return new f(eVar.getPackage(), eVar.getUserHandle(), eVar.getId());
    }

    public static f c(Intent intent, UserHandle userHandle) {
        return new f(intent.getPackage(), userHandle, intent.getStringExtra(e.ajo));
    }

    public static f t(aa aaVar) {
        return c(aaVar.getIntent(), aaVar.yl);
    }
}
