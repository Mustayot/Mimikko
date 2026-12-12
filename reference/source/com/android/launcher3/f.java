package com.android.launcher3;

import android.appwidget.AppWidgetHost;
import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.Log;
import android.util.Pair;
import android.util.Patterns;
import com.android.launcher3.LauncherProvider;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.LauncherIcons;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.atp;
import def.bfi;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Locale;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: AutoInstallsLayout.java */
/* loaded from: classes.dex */
public class f {
    private static final boolean LOGD = false;
    private static final String TAG = "AutoInstalls";
    private static final String qA = "appwidget";
    private static final String qB = "shortcut";
    private static final String qC = "extra";
    private static final String qD = "container";
    private static final String qE = "rank";
    private static final String qF = "packageName";
    private static final String qG = "className";
    private static final String qH = "title";
    private static final String qI = "screen";
    protected static final String qJ = "x";
    protected static final String qK = "y";
    private static final String qL = "spanX";
    private static final String qM = "spanY";
    private static final String qN = "icon";
    private static final String qO = "url";
    private static final String qP = "workspace";
    private static final String qQ = "key";
    private static final String qR = "value";
    private static final String qS = al.d.af(-101);
    private static final String qT = "com.android.launcher.action.APPWIDGET_DEFAULT_WORKSPACE_CONFIGURE";
    static final String qp = "android.autoinstalls.config.action.PLAY_AUTO_INSTALL";
    private static final String qr = "default_layout_%dx%d_h%s";
    private static final String qt = "default_layout_%dx%d";
    private static final String qu = "default_layout";
    private static final String qv = "include";
    private static final String qw = "workspace";
    private static final String qx = "appicon";
    private static final String qy = "autoinstall";
    private static final String qz = "folder";
    final Context mContext;
    protected final int mLayoutId;
    protected final Resources mSourceRes;
    final AppWidgetHost qU;
    protected final d qV;
    protected final PackageManager qW;
    private final y qX;
    protected final int qY;
    protected final int qZ;
    private final long[] ra = new long[2];
    protected ContentValues rb = new ContentValues();
    protected final String rc;
    protected SQLiteDatabase rd;

    /* compiled from: AutoInstallsLayout.java */
    public interface d {
        long a(SQLiteDatabase sQLiteDatabase, ContentValues contentValues);

        long gS();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* compiled from: AutoInstallsLayout.java */
    public interface g {
        long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException;
    }

    static f a(Context context, AppWidgetHost appWidgetHost, d dVar) {
        Pair<String, Resources> a2 = bf.a(qp, context.getPackageManager());
        if (a2 == null) {
            return null;
        }
        return a(context, (String) a2.first, (Resources) a2.second, appWidgetHost, dVar);
    }

    static f a(Context context, String str, Resources resources, AppWidgetHost appWidgetHost, d dVar) {
        y U = ad.U(context);
        String format = String.format(Locale.ENGLISH, qr, Integer.valueOf(U.numColumns), Integer.valueOf(U.numRows), Integer.valueOf(U.numHotseatIcons));
        int identifier = resources.getIdentifier(format, bfi.cRr, str);
        if (identifier == 0) {
            Log.d(TAG, "Formatted layout: " + format + " not found. Trying layout without hosteat");
            format = String.format(Locale.ENGLISH, qt, Integer.valueOf(U.numColumns), Integer.valueOf(U.numRows));
            identifier = resources.getIdentifier(format, bfi.cRr, str);
        }
        if (identifier == 0) {
            Log.d(TAG, "Formatted layout: " + format + " not found. Trying the default layout");
            identifier = resources.getIdentifier(qu, bfi.cRr, str);
        }
        int i = identifier;
        if (i == 0) {
            Log.e(TAG, "Layout definition not found in package: " + str);
            return null;
        }
        return new f(context, appWidgetHost, dVar, resources, i, "workspace");
    }

    public f(Context context, AppWidgetHost appWidgetHost, d dVar, Resources resources, int i, String str) {
        this.mContext = context;
        this.qU = appWidgetHost;
        this.qV = dVar;
        this.qW = context.getPackageManager();
        this.rc = str;
        this.mSourceRes = resources;
        this.mLayoutId = i;
        this.qX = ad.U(context);
        this.qY = this.qX.numRows;
        this.qZ = this.qX.numColumns;
    }

    public int a(SQLiteDatabase sQLiteDatabase, ArrayList<Long> arrayList) {
        this.rd = sQLiteDatabase;
        try {
            return a(this.mLayoutId, arrayList);
        } catch (Exception e2) {
            Log.e(TAG, "Error parsing layout: " + e2);
            return -1;
        }
    }

    protected int a(int i, ArrayList<Long> arrayList) throws XmlPullParserException, IOException {
        XmlResourceParser xml = this.mSourceRes.getXml(i);
        a((XmlPullParser) xml, this.rc);
        int depth = xml.getDepth();
        ArrayMap<String, g> gR = gR();
        int i2 = 0;
        while (true) {
            int next = xml.next();
            if ((next != 3 || xml.getDepth() > depth) && next != 1) {
                if (next == 2) {
                    i2 += a(xml, gR, arrayList);
                }
            }
        }
        return i2;
    }

    protected void a(XmlResourceParser xmlResourceParser, long[] jArr) {
        if (qS.equals(a(xmlResourceParser, "container"))) {
            jArr[0] = -101;
            long parseLong = Long.parseLong(a(xmlResourceParser, "rank"));
            if (parseLong >= this.qX.iP()) {
                parseLong++;
            }
            jArr[1] = parseLong;
            return;
        }
        jArr[0] = -100;
        jArr[1] = Long.parseLong(a(xmlResourceParser, "screen"));
    }

    protected int a(XmlResourceParser xmlResourceParser, ArrayMap<String, g> arrayMap, ArrayList<Long> arrayList) throws XmlPullParserException, IOException {
        if (qv.equals(xmlResourceParser.getName())) {
            int a2 = a(xmlResourceParser, "workspace", 0);
            if (a2 != 0) {
                return a(a2, arrayList);
            }
            return 0;
        }
        this.rb.clear();
        a(xmlResourceParser, this.ra);
        long j = this.ra[0];
        long j2 = this.ra[1];
        this.rb.put("container", Long.valueOf(j));
        this.rb.put("screen", Long.valueOf(j2));
        this.rb.put(al.d.Ew, j(a(xmlResourceParser, qJ), this.qZ));
        this.rb.put(al.d.Ex, j(a(xmlResourceParser, qK), this.qY));
        g gVar = arrayMap.get(xmlResourceParser.getName());
        if (gVar == null || gVar.a(xmlResourceParser) < 0) {
            return 0;
        }
        if (!arrayList.contains(Long.valueOf(j2)) && j == -100) {
            arrayList.add(Long.valueOf(j2));
        }
        return 1;
    }

    protected long a(String str, Intent intent, int i) {
        long gS = this.qV.gS();
        this.rb.put(al.b.INTENT, intent.toUri(0));
        this.rb.put("title", str);
        this.rb.put(al.b.ITEM_TYPE, Integer.valueOf(i));
        this.rb.put("spanX", (Integer) 1);
        this.rb.put("spanY", (Integer) 1);
        this.rb.put(FileDownloadModel.ID, Long.valueOf(gS));
        if (this.qV.a(this.rd, this.rb) < 0) {
            return -1L;
        }
        return gS;
    }

    protected ArrayMap<String, g> gQ() {
        ArrayMap<String, g> arrayMap = new ArrayMap<>();
        arrayMap.put(qx, new a());
        arrayMap.put(qy, new b());
        arrayMap.put(qB, new C0017f(this.mSourceRes));
        return arrayMap;
    }

    protected ArrayMap<String, g> gR() {
        ArrayMap<String, g> arrayMap = new ArrayMap<>();
        arrayMap.put(qx, new a());
        arrayMap.put(qy, new b());
        arrayMap.put(qz, new c(this));
        arrayMap.put(qA, new e());
        arrayMap.put(qB, new C0017f(this.mSourceRes));
        return arrayMap;
    }

    /* compiled from: AutoInstallsLayout.java */
    protected class a implements g {
        protected a() {
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) {
            ActivityInfo activityInfo;
            ComponentName componentName;
            String a = f.a(xmlResourceParser, f.qF);
            String a2 = f.a(xmlResourceParser, f.qG);
            if (!TextUtils.isEmpty(a) && !TextUtils.isEmpty(a2)) {
                try {
                    try {
                        componentName = new ComponentName(a, a2);
                        activityInfo = f.this.qW.getActivityInfo(componentName, 0);
                    } catch (PackageManager.NameNotFoundException unused) {
                        ComponentName componentName2 = new ComponentName(f.this.qW.currentToCanonicalPackageNames(new String[]{a})[0], a2);
                        activityInfo = f.this.qW.getActivityInfo(componentName2, 0);
                        componentName = componentName2;
                    }
                    return f.this.a(activityInfo.loadLabel(f.this.qW).toString(), new Intent("android.intent.action.MAIN", (Uri) null).addCategory("android.intent.category.LAUNCHER").setComponent(componentName).setFlags(270532608), 0);
                } catch (PackageManager.NameNotFoundException unused2) {
                    Log.e(f.TAG, "Favorite not found: " + a + atp.bKk + a2);
                    return -1L;
                }
            }
            return b(xmlResourceParser);
        }

        protected long b(XmlResourceParser xmlResourceParser) {
            Log.w(f.TAG, "Skipping invalid <favorite> with no component");
            return -1L;
        }
    }

    /* compiled from: AutoInstallsLayout.java */
    protected class b implements g {
        protected b() {
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) {
            String a = f.a(xmlResourceParser, f.qF);
            String a2 = f.a(xmlResourceParser, f.qG);
            if (TextUtils.isEmpty(a) || TextUtils.isEmpty(a2)) {
                return -1L;
            }
            f.this.rb.put(al.d.RESTORED, (Integer) 2);
            return f.this.a(f.this.mContext.getString(ba.q.package_state_unknown), new Intent("android.intent.action.MAIN", (Uri) null).addCategory("android.intent.category.LAUNCHER").setComponent(new ComponentName(a, a2)).setFlags(270532608), 0);
        }
    }

    /* compiled from: AutoInstallsLayout.java */
    /* renamed from: com.android.launcher3.f$f, reason: collision with other inner class name */
    protected class C0017f implements g {
        private final Resources rh;

        public C0017f(Resources resources) {
            this.rh = resources;
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) {
            Intent c;
            Drawable drawable;
            int a = f.a(xmlResourceParser, "title", 0);
            int a2 = f.a(xmlResourceParser, "icon", 0);
            if (a == 0 || a2 == 0 || (c = c(xmlResourceParser)) == null || (drawable = this.rh.getDrawable(a2)) == null) {
                return -1L;
            }
            f.this.rb.put("icon", bf.i(LauncherIcons.createIconBitmap(drawable, f.this.mContext)));
            f.this.rb.put(al.b.ICON_PACKAGE, this.rh.getResourcePackageName(a2));
            f.this.rb.put(al.b.ICON_RESOURCE, this.rh.getResourceName(a2));
            c.setFlags(270532608);
            return f.this.a(f.this.mSourceRes.getString(a), c, 1);
        }

        protected Intent c(XmlResourceParser xmlResourceParser) {
            String a = f.a(xmlResourceParser, "url");
            if (TextUtils.isEmpty(a) || !Patterns.WEB_URL.matcher(a).matches()) {
                return null;
            }
            return new Intent("android.intent.action.VIEW", (Uri) null).setData(Uri.parse(a));
        }
    }

    /* compiled from: AutoInstallsLayout.java */
    protected class e implements g {
        protected e() {
        }

        /* JADX WARN: Code restructure failed: missing block: B:27:0x0092, code lost:
        
            throw new java.lang.RuntimeException("Widget extras must have a key and value");
         */
        @Override // com.android.launcher3.f.g
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            String a = f.a(xmlResourceParser, f.qF);
            String a2 = f.a(xmlResourceParser, f.qG);
            if (TextUtils.isEmpty(a) || TextUtils.isEmpty(a2)) {
                return -1L;
            }
            f.this.rb.put("spanX", f.a(xmlResourceParser, "spanX"));
            f.this.rb.put("spanY", f.a(xmlResourceParser, "spanY"));
            f.this.rb.put(al.b.ITEM_TYPE, (Integer) 4);
            Bundle bundle = new Bundle();
            int depth = xmlResourceParser.getDepth();
            while (true) {
                int next = xmlResourceParser.next();
                if (next == 3 && xmlResourceParser.getDepth() <= depth) {
                    return a(new ComponentName(a, a2), bundle);
                }
                if (next == 2) {
                    if ("extra".equals(xmlResourceParser.getName())) {
                        String a3 = f.a(xmlResourceParser, f.qQ);
                        String a4 = f.a(xmlResourceParser, "value");
                        if (a3 == null || a4 == null) {
                            break;
                        }
                        bundle.putString(a3, a4);
                    } else {
                        throw new RuntimeException("Widgets can contain only extras");
                    }
                }
            }
        }

        protected long a(ComponentName componentName, Bundle bundle) {
            f.this.rb.put(al.d.EI, componentName.flattenToString());
            f.this.rb.put(al.d.RESTORED, (Integer) 35);
            f.this.rb.put(FileDownloadModel.ID, Long.valueOf(f.this.qV.gS()));
            if (!bundle.isEmpty()) {
                f.this.rb.put(al.b.INTENT, new Intent().putExtras(bundle).toUri(0));
            }
            long a = f.this.qV.a(f.this.rd, f.this.rb);
            if (a < 0) {
                return -1L;
            }
            return a;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* compiled from: AutoInstallsLayout.java */
    public class c implements g {
        private final ArrayMap<String, g> rf;

        public c(f fVar) {
            this(fVar.gQ());
        }

        public c(ArrayMap<String, g> arrayMap) {
            this.rf = arrayMap;
        }

        @Override // com.android.launcher3.f.g
        public long a(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
            String string;
            int a = f.a(xmlResourceParser, "title", 0);
            if (a != 0) {
                string = f.this.mSourceRes.getString(a);
            } else {
                string = f.this.mContext.getResources().getString(ba.q.folder_name);
            }
            f.this.rb.put("title", string);
            f.this.rb.put(al.b.ITEM_TYPE, (Integer) 2);
            f.this.rb.put("spanX", (Integer) 1);
            f.this.rb.put("spanY", (Integer) 1);
            f.this.rb.put(FileDownloadModel.ID, Long.valueOf(f.this.qV.gS()));
            long a2 = f.this.qV.a(f.this.rd, f.this.rb);
            if (a2 < 0) {
                return -1L;
            }
            ContentValues contentValues = new ContentValues(f.this.rb);
            ArrayList arrayList = new ArrayList();
            int depth = xmlResourceParser.getDepth();
            int i = 0;
            while (true) {
                int next = xmlResourceParser.next();
                if (next == 3 && xmlResourceParser.getDepth() <= depth) {
                    if (arrayList.size() >= 2) {
                        return a2;
                    }
                    LauncherProvider.c cVar = new LauncherProvider.c(al.d.r(a2), null, null);
                    f.this.rd.delete(cVar.Dx, cVar.Dy, cVar.Dz);
                    if (arrayList.size() != 1) {
                        return -1L;
                    }
                    ContentValues contentValues2 = new ContentValues();
                    f.a(contentValues, contentValues2, "container");
                    f.a(contentValues, contentValues2, "screen");
                    f.a(contentValues, contentValues2, al.d.Ew);
                    f.a(contentValues, contentValues2, al.d.Ex);
                    long longValue = ((Long) arrayList.get(0)).longValue();
                    f.this.rd.update(al.d.xF, contentValues2, "_id=" + longValue, null);
                    return longValue;
                }
                if (next == 2) {
                    f.this.rb.clear();
                    f.this.rb.put("container", Long.valueOf(a2));
                    f.this.rb.put("rank", Integer.valueOf(i));
                    g gVar = this.rf.get(xmlResourceParser.getName());
                    if (gVar != null) {
                        long a3 = gVar.a(xmlResourceParser);
                        if (a3 >= 0) {
                            arrayList.add(Long.valueOf(a3));
                            i++;
                        }
                    } else {
                        throw new RuntimeException("Invalid folder item " + xmlResourceParser.getName());
                    }
                }
            }
        }
    }

    protected static void a(XmlPullParser xmlPullParser, String str) throws XmlPullParserException, IOException {
        int next;
        do {
            next = xmlPullParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next != 2) {
            throw new XmlPullParserException("No start tag found");
        }
        if (xmlPullParser.getName().equals(str)) {
            return;
        }
        throw new XmlPullParserException("Unexpected start tag: found " + xmlPullParser.getName() + ", expected " + str);
    }

    protected static String j(String str, int i) {
        int parseInt;
        return (TextUtils.isEmpty(str) || (parseInt = Integer.parseInt(str)) >= 0) ? str : Integer.toString(i + parseInt);
    }

    protected static String a(XmlResourceParser xmlResourceParser, String str) {
        String attributeValue = xmlResourceParser.getAttributeValue("http://schemas.android.com/apk/res-auto/com.android.launcher3", str);
        return attributeValue == null ? xmlResourceParser.getAttributeValue(null, str) : attributeValue;
    }

    protected static int a(XmlResourceParser xmlResourceParser, String str, int i) {
        int attributeResourceValue = xmlResourceParser.getAttributeResourceValue("http://schemas.android.com/apk/res-auto/com.android.launcher3", str, i);
        return attributeResourceValue == i ? xmlResourceParser.getAttributeResourceValue(null, str, i) : attributeResourceValue;
    }

    static void a(ContentValues contentValues, ContentValues contentValues2, String str) {
        contentValues2.put(str, contentValues.getAsInteger(str));
    }
}
