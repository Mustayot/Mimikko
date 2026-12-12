package com.android.launcher3;

import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.Log;
import com.android.launcher3.al;
import com.android.launcher3.f;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.bfi;
import java.io.IOException;
import java.net.URISyntaxException;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: DefaultLayoutParser.java */
/* loaded from: classes.dex */
public class j extends com.android.launcher3.f {
    private static final String TAG = "DefaultLayoutParser";
    private static final String qA = "appwidget";
    protected static final String qB = "shortcut";
    private static final String qD = "container";
    private static final String qI = "screen";
    private static final String qT = "com.android.launcher.action.APPWIDGET_DEFAULT_WORKSPACE_CONFIGURE";
    protected static final String qz = "folder";
    protected static final String uK = "resolve";
    private static final String uL = "favorites";
    protected static final String uM = "favorite";
    private static final String uN = "partner-folder";
    protected static final String uO = "uri";
    private static final String uP = "folderItems";

    public j(Context context, AppWidgetHost appWidgetHost, f.d dVar, Resources resources, int i) {
        super(context, appWidgetHost, dVar, resources, i, "favorites");
    }

    @Override // com.android.launcher3.f
    protected ArrayMap<String, f.g> gQ() {
        return a(this.mSourceRes);
    }

    ArrayMap<String, f.g> a(Resources resources) {
        ArrayMap<String, f.g> arrayMap = new ArrayMap<>();
        arrayMap.put(uM, new a());
        arrayMap.put(qB, new f(resources));
        return arrayMap;
    }

    @Override // com.android.launcher3.f
    protected ArrayMap<String, f.g> gR() {
        ArrayMap<String, f.g> arrayMap = new ArrayMap<>();
        arrayMap.put(uM, new a());
        arrayMap.put(qA, new b());
        arrayMap.put(qB, new f(this.mSourceRes));
        arrayMap.put(uK, new e());
        arrayMap.put(qz, new c());
        arrayMap.put(uN, new d());
        return arrayMap;
    }

    @Override // com.android.launcher3.f
    protected void a(XmlResourceParser xmlResourceParser, long[] jArr) {
        jArr[0] = -100;
        String a2 = a(xmlResourceParser, "container");
        if (a2 != null) {
            jArr[0] = Long.valueOf(a2).longValue();
        }
        jArr[1] = Long.parseLong(a(xmlResourceParser, "screen"));
    }

    /* compiled from: DefaultLayoutParser.java */
    public class a extends f.a {
        public a() {
            super();
        }

        @Override // com.android.launcher3.f.a, com.android.launcher3.f.g
        public /* bridge */ /* synthetic */ long a(XmlResourceParser xmlResourceParser) {
            return super.a(xmlResourceParser);
        }

        @Override // com.android.launcher3.f.a
        protected long b(XmlResourceParser xmlResourceParser) {
            String a = com.android.launcher3.f.a(xmlResourceParser, "uri");
            if (TextUtils.isEmpty(a)) {
                Log.e(j.TAG, "Skipping invalid <favorite> with no component or uri");
                return -1L;
            }
            try {
                Intent parseUri = Intent.parseUri(a, 0);
                ResolveInfo resolveActivity = j.this.qW.resolveActivity(parseUri, 65536);
                List<ResolveInfo> queryIntentActivities = j.this.qW.queryIntentActivities(parseUri, 65536);
                if (a(resolveActivity, queryIntentActivities) && (resolveActivity = j(queryIntentActivities)) == null) {
                    Log.w(j.TAG, "No preference or single system activity found for " + parseUri.toString());
                    return -1L;
                }
                ActivityInfo activityInfo = resolveActivity.activityInfo;
                Intent launchIntentForPackage = j.this.qW.getLaunchIntentForPackage(activityInfo.packageName);
                if (launchIntentForPackage == null) {
                    return -1L;
                }
                launchIntentForPackage.setFlags(270532608);
                return j.this.a(activityInfo.loadLabel(j.this.qW).toString(), launchIntentForPackage, 0);
            } catch (URISyntaxException e) {
                Log.e(j.TAG, "Unable to add meta-favorite: " + a, e);
                return -1L;
            }
        }

        private ResolveInfo j(List<ResolveInfo> list) {
            int size = list.size();
            ResolveInfo resolveInfo = null;
            for (int i = 0; i < size; i++) {
                try {
                    if ((j.this.qW.getApplicationInfo(list.get(i).activityInfo.packageName, 0).flags & 1) != 0) {
                        if (resolveInfo != null) {
                            return null;
                        }
                        resolveInfo = list.get(i);
                    }
                } catch (PackageManager.NameNotFoundException e) {
                    Log.w(j.TAG, "Unable to get info about resolve results", e);
                    return null;
                }
            }
            return resolveInfo;
        }

        private boolean a(ResolveInfo resolveInfo, List<ResolveInfo> list) {
            for (int i = 0; i < list.size(); i++) {
                ResolveInfo resolveInfo2 = list.get(i);
                if (resolveInfo2.activityInfo.name.equals(resolveInfo.activityInfo.name) && resolveInfo2.activityInfo.packageName.equals(resolveInfo.activityInfo.packageName)) {
                    return false;
                }
            }
            return true;
        }
    }

    /* compiled from: DefaultLayoutParser.java */
    public class f extends f.C0017f {
        @Override // com.android.launcher3.f.C0017f, com.android.launcher3.f.g
        public /* bridge */ /* synthetic */ long a(XmlResourceParser xmlResourceParser) {
            return super.a(xmlResourceParser);
        }

        public f(Resources resources) {
            super(resources);
        }

        @Override // com.android.launcher3.f.C0017f
        protected Intent c(XmlResourceParser xmlResourceParser) {
            String str;
            try {
                str = com.android.launcher3.f.a(xmlResourceParser, "uri");
            } catch (URISyntaxException unused) {
                str = null;
            }
            try {
                return Intent.parseUri(str, 0);
            } catch (URISyntaxException unused2) {
                Log.w(j.TAG, "Shortcut has malformed uri: " + str);
                return null;
            }
        }
    }

    /* compiled from: DefaultLayoutParser.java */
    public class e implements f.g {
        private final a uR;

        public e() {
            this.uR = j.this.new a();
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            int depth = xmlResourceParser.getDepth();
            long j = -1;
            while (true) {
                int next = xmlResourceParser.next();
                if (next == 3 && xmlResourceParser.getDepth() <= depth) {
                    return j;
                }
                if (next == 2 && j <= -1) {
                    String name = xmlResourceParser.getName();
                    if (j.uM.equals(name)) {
                        j = this.uR.a(xmlResourceParser);
                    } else {
                        Log.e(j.TAG, "Fallback groups can contain only favorites, found " + name);
                    }
                }
            }
        }
    }

    /* compiled from: DefaultLayoutParser.java */
    class d implements f.g {
        d() {
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            Resources resources;
            int identifier;
            au b = au.b(j.this.qW);
            if (b == null || (identifier = (resources = b.getResources()).getIdentifier(au.Hb, bfi.cRr, b.getPackageName())) == 0) {
                return -1L;
            }
            XmlResourceParser xml = resources.getXml(identifier);
            com.android.launcher3.f.a((XmlPullParser) xml, j.qz);
            return new f.c(j.this.a(resources)).a(xml);
        }
    }

    /* compiled from: DefaultLayoutParser.java */
    class c extends f.c {
        c() {
            super(j.this);
        }

        @Override // com.android.launcher3.f.c, com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            int a = com.android.launcher3.f.a(xmlResourceParser, j.uP, 0);
            if (a != 0) {
                xmlResourceParser = j.this.mSourceRes.getXml(a);
                com.android.launcher3.f.a((XmlPullParser) xmlResourceParser, j.qz);
            }
            return super.a(xmlResourceParser);
        }
    }

    /* compiled from: DefaultLayoutParser.java */
    protected class b extends f.e {
        protected b() {
            super();
        }

        @Override // com.android.launcher3.f.e
        protected long a(ComponentName componentName, Bundle bundle) {
            long j;
            int allocateAppWidgetId;
            try {
                j.this.qW.getReceiverInfo(componentName, 0);
            } catch (Exception unused) {
                ComponentName componentName2 = new ComponentName(j.this.qW.currentToCanonicalPackageNames(new String[]{componentName.getPackageName()})[0], componentName.getClassName());
                try {
                    j.this.qW.getReceiverInfo(componentName2, 0);
                    componentName = componentName2;
                } catch (Exception unused2) {
                    Log.d(j.TAG, "Can't find widget provider: " + componentName2.getClassName());
                    return -1L;
                }
            }
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(j.this.mContext);
            try {
                allocateAppWidgetId = j.this.qU.allocateAppWidgetId();
            } catch (RuntimeException e) {
                e = e;
                j = -1;
            }
            if (!appWidgetManager.bindAppWidgetIdIfAllowed(allocateAppWidgetId, componentName)) {
                Log.e(j.TAG, "Unable to bind app widget id " + componentName);
                j.this.qU.deleteAppWidgetId(allocateAppWidgetId);
                return -1L;
            }
            j.this.rb.put(al.d.EH, Integer.valueOf(allocateAppWidgetId));
            j.this.rb.put(al.d.EI, componentName.flattenToString());
            j.this.rb.put(FileDownloadModel.ID, Long.valueOf(j.this.qV.gS()));
            j = j.this.qV.a(j.this.rd, j.this.rb);
            try {
            } catch (RuntimeException e2) {
                e = e2;
                Log.e(j.TAG, "Problem allocating appWidgetId", e);
                return j;
            }
            if (j < 0) {
                j.this.qU.deleteAppWidgetId(allocateAppWidgetId);
                return j;
            }
            if (!bundle.isEmpty()) {
                Intent intent = new Intent(j.qT);
                intent.setComponent(componentName);
                intent.putExtras(bundle);
                intent.putExtra(al.d.EH, allocateAppWidgetId);
                j.this.mContext.sendBroadcast(intent);
            }
            return j;
        }
    }
}
