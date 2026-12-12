package com.mimikko.mimikkoui.launcher3;

import android.appwidget.AppWidgetHost;
import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.net.Uri;
import android.util.ArrayMap;
import android.util.Log;
import com.android.launcher3.al;
import com.android.launcher3.f;
import com.android.launcher3.j;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: MimikkoLayoutParser.java */
/* loaded from: classes2.dex */
public class a extends j {
    private static final int INVALID_ID = -1;
    private static final String TAG = "MimikkoLayoutParser";
    private static final String ckp = "folders";
    private static final String ckq = "folderapp";
    private static final String ckr = "componentName";

    public a(Context context, AppWidgetHost appWidgetHost, f.d dVar, Resources resources, int i) {
        super(context, appWidgetHost, dVar, resources, i);
    }

    @Override // com.android.launcher3.j, com.android.launcher3.f
    protected ArrayMap<String, f.g> gR() {
        ArrayMap<String, f.g> gR = super.gR();
        gR.put(ckp, new b());
        return gR;
    }

    @Override // com.android.launcher3.j, com.android.launcher3.f
    protected ArrayMap<String, f.g> gQ() {
        ArrayMap<String, f.g> gQ = super.gQ();
        gQ.put(ckq, new C0060a());
        return gQ;
    }

    /* compiled from: MimikkoLayoutParser.java */
    protected class b implements f.g {
        private final f.c ckt;

        protected b() {
            this.ckt = new f.c(a.this);
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            ContentValues contentValues = new ContentValues(a.this.rb);
            while (true) {
                int next = xmlResourceParser.next();
                if (next == 3) {
                    return 1L;
                }
                if (next == 2) {
                    String name = xmlResourceParser.getName();
                    if ("folder".equals(name)) {
                        a.this.rb.put(al.d.Es, (Integer) (-100));
                        a.this.rb.put(al.d.Ew, a.j(a.a(xmlResourceParser, "x"), a.this.qZ));
                        a.this.rb.put(al.d.Ex, a.j(a.a(xmlResourceParser, "y"), a.this.qY));
                        this.ckt.a(xmlResourceParser);
                    } else {
                        Log.e(a.TAG, "Fallback groups can contain only favorites, found " + name);
                    }
                    a.this.rb = contentValues;
                }
            }
        }
    }

    /* compiled from: MimikkoLayoutParser.java */
    /* renamed from: com.mimikko.mimikkoui.launcher3.a$a, reason: collision with other inner class name */
    protected class C0060a implements f.g {
        protected C0060a() {
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            ActivityInfo activityInfo;
            String a = a.a(xmlResourceParser, "componentName");
            ComponentName unflattenFromString = ComponentName.unflattenFromString(a);
            if (unflattenFromString != null) {
                try {
                    try {
                        activityInfo = a.this.qW.getActivityInfo(unflattenFromString, 0);
                    } catch (PackageManager.NameNotFoundException unused) {
                        ComponentName componentName = new ComponentName(a.this.qW.currentToCanonicalPackageNames(new String[]{unflattenFromString.getPackageName()})[0], unflattenFromString.getClassName());
                        activityInfo = a.this.qW.getActivityInfo(componentName, 0);
                        unflattenFromString = componentName;
                    }
                    return a.this.a(activityInfo.loadLabel(a.this.qW).toString(), new Intent("android.intent.action.MAIN", (Uri) null).addCategory("android.intent.category.LAUNCHER").setComponent(unflattenFromString).setFlags(270532608), 0);
                } catch (PackageManager.NameNotFoundException unused2) {
                    Log.e(a.TAG, "Favorite not found: " + a);
                    return -1L;
                }
            }
            return b(xmlResourceParser);
        }

        protected long b(XmlResourceParser xmlResourceParser) {
            Log.w(a.TAG, "Skipping invalid <folderapp> with no component");
            return -1L;
        }
    }
}
