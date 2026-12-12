package com.mimikko.mimikkoui.toolkit.applife;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ManifestParser.java */
/* loaded from: classes.dex */
public final class b {
    private static final String aHq = "AppLifeModule";
    private final Context context;

    public b(Context context) {
        this.context = context;
    }

    public List<a> Aa() {
        ArrayList arrayList = new ArrayList();
        try {
            ApplicationInfo applicationInfo = this.context.getPackageManager().getApplicationInfo(this.context.getPackageName(), 128);
            if (applicationInfo.metaData != null) {
                for (String str : applicationInfo.metaData.keySet()) {
                    if (aHq.equals(applicationInfo.metaData.get(str))) {
                        arrayList.add(hZ(str));
                    }
                }
            }
            return arrayList;
        } catch (PackageManager.NameNotFoundException e) {
            throw new RuntimeException("Unable to find metadata to parse GlideModules", e);
        }
    }

    private static a hZ(String str) {
        try {
            Class<?> cls = Class.forName(str);
            try {
                Object newInstance = cls.newInstance();
                if (!(newInstance instanceof a)) {
                    throw new RuntimeException("Expected instanceof AppLifeModule, but found: " + newInstance);
                }
                return (a) newInstance;
            } catch (IllegalAccessException e) {
                throw new RuntimeException("Unable to instantiate AppLifeModule implementation for " + cls, e);
            } catch (InstantiationException e2) {
                throw new RuntimeException("Unable to instantiate AppLifeModule implementation for " + cls, e2);
            }
        } catch (ClassNotFoundException e3) {
            throw new IllegalArgumentException("Unable to find AppLifeModule implementation", e3);
        }
    }
}
