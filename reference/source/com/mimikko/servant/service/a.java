package com.mimikko.servant.service;

import android.app.Service;
import android.content.Intent;
import android.support.annotation.NonNull;

/* compiled from: DelegateService.java */
/* loaded from: classes2.dex */
public abstract class a {
    public static final String diE = "command";
    protected Service diF;

    public abstract String ayt();

    public abstract void b(@NonNull String str, @NonNull Intent intent);

    public void onCreate() {
    }

    public void onDestroy() {
    }

    public a(@NonNull Service service) {
        this.diF = service;
    }

    public Service getService() {
        return this.diF;
    }
}
