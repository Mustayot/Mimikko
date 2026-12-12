package com.android.launcher3;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Looper;
import android.os.Parcelable;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.util.Pair;
import com.android.launcher3.al;
import com.android.launcher3.graphics.LauncherIcons;
import com.mimikko.mimikkoui.launcher3.customization.model.MimikkoLauncherModel;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONStringer;

/* loaded from: classes.dex */
public class InstallShortcutReceiver extends BroadcastReceiver {
    private static final String ACTION_INSTALL_SHORTCUT = "com.android.launcher.action.INSTALL_SHORTCUT";
    private static final boolean DBG = false;
    private static final String ICON_KEY = "icon";
    private static final String NAME_KEY = "name";
    private static final String TAG = "InstallShortcutReceiver";
    private static final Object sLock = new Object();
    public static final int xV = 1;
    public static final int xW = 2;
    public static final int xX = 4;
    public static final int xY = 4;
    private static int xZ = 0;
    private static final String ya = "intent.launch";
    private static final String yb = "iconResource";
    private static final String yc = "iconResourcePackage";
    private static final String yd = "isAppShortcut";
    private static final String ye = "isDeepShortcut";
    private static final String yf = "isAppWidget";
    private static final String yg = "userHandle";
    private static final String yh = "apps_to_install";
    public static final int yi = 450;
    public static final int yj = 85;

    private static void a(SharedPreferences sharedPreferences, c cVar) {
        synchronized (sLock) {
            String iI = cVar.iI();
            if (iI != null) {
                Set<String> stringSet = sharedPreferences.getStringSet(yh, null);
                HashSet hashSet = stringSet != null ? new HashSet(stringSet) : new HashSet(1);
                hashSet.add(iI);
                sharedPreferences.edit().putStringSet(yh, hashSet).apply();
            }
        }
    }

    public static void a(Context context, HashSet<String> hashSet, UserHandle userHandle) {
        if (hashSet.isEmpty()) {
            return;
        }
        SharedPreferences prefs = bf.getPrefs(context);
        synchronized (sLock) {
            Set<String> stringSet = prefs.getStringSet(yh, null);
            if (bf.a(stringSet)) {
                return;
            }
            HashSet hashSet2 = new HashSet(stringSet);
            Iterator<String> it = hashSet2.iterator();
            while (it.hasNext()) {
                try {
                    a aVar = new a(it.next(), context);
                    if (hashSet.contains(c(aVar.yk)) && userHandle.equals(aVar.yl)) {
                        it.remove();
                    }
                } catch (URISyntaxException | JSONException e) {
                    Log.d(TAG, "Exception reading shortcut to add: " + e);
                    it.remove();
                }
            }
            prefs.edit().putStringSet(yh, hashSet2).apply();
        }
    }

    private static ArrayList<c> M(Context context) {
        SharedPreferences prefs = bf.getPrefs(context);
        synchronized (sLock) {
            ArrayList<c> arrayList = new ArrayList<>();
            Set<String> stringSet = prefs.getStringSet(yh, null);
            if (stringSet == null) {
                return arrayList;
            }
            Iterator<String> it = stringSet.iterator();
            while (it.hasNext()) {
                c b2 = b(it.next(), context);
                if (b2 != null) {
                    arrayList.add(b2);
                }
            }
            prefs.edit().putStringSet(yh, new HashSet()).apply();
            return arrayList;
        }
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        c d;
        if (ACTION_INSTALL_SHORTCUT.equals(intent.getAction()) && (d = d(context, intent)) != null) {
            if (!d.iK() && !new com.android.launcher3.util.t(context).b(d.yr, null)) {
                Log.e(TAG, "Ignoring malicious intent " + d.yr.toUri(0));
                return;
            }
            a(d, context);
        }
    }

    private static boolean a(Intent intent, String str, Class cls) {
        Parcelable parcelableExtra = intent.getParcelableExtra(str);
        return parcelableExtra == null || cls.isInstance(parcelableExtra);
    }

    private static c d(Context context, Intent intent) {
        if (!a(intent, "android.intent.extra.shortcut.INTENT", Intent.class) || !a(intent, "android.intent.extra.shortcut.ICON_RESOURCE", Intent.ShortcutIconResource.class) || !a(intent, "android.intent.extra.shortcut.ICON", Bitmap.class)) {
            return null;
        }
        c cVar = new c(intent, Process.myUserHandle(), context);
        if (cVar.yr == null || cVar.label == null) {
            return null;
        }
        return a(cVar);
    }

    public static bb e(Context context, Intent intent) {
        c d = d(context, intent);
        if (d == null) {
            return null;
        }
        return (bb) d.iJ().first;
    }

    public static bb a(com.android.launcher3.compat.f fVar, Context context) {
        return (bb) new c(fVar, context).iJ().first;
    }

    public static void a(com.android.launcher3.shortcuts.e eVar, Context context) {
        a(new c(eVar, context), context);
    }

    public static void a(AppWidgetProviderInfo appWidgetProviderInfo, int i, Context context) {
        a(new c(appWidgetProviderInfo, i, context), context);
    }

    public static void b(com.android.launcher3.compat.f fVar, Context context) {
        a(new c(fVar, context), context);
    }

    public static HashSet<com.android.launcher3.shortcuts.f> N(Context context) {
        HashSet<com.android.launcher3.shortcuts.f> hashSet = new HashSet<>();
        Set<String> stringSet = bf.getPrefs(context).getStringSet(yh, null);
        if (bf.a(stringSet)) {
            return hashSet;
        }
        Iterator<String> it = stringSet.iterator();
        while (it.hasNext()) {
            try {
                a aVar = new a(it.next(), context);
                if (aVar.optBoolean(ye)) {
                    hashSet.add(com.android.launcher3.shortcuts.f.c(aVar.yk, aVar.yl));
                }
            } catch (URISyntaxException | JSONException e) {
                Log.d(TAG, "Exception reading shortcut to add: " + e);
            }
        }
        return hashSet;
    }

    private static void a(c cVar, Context context) {
        a(bf.getPrefs(context), cVar);
        O(context);
    }

    public static void W(int i) {
        xZ = i | xZ;
    }

    public static void a(int i, Context context) {
        xZ = (i ^ (-1)) & xZ;
        O(context);
    }

    static void O(Context context) {
        MimikkoLauncherModel kx = ad.T(context).kx();
        boolean z = kx.le() == null;
        if (xZ != 0 || z) {
            return;
        }
        ArrayList<c> M = M(context);
        if (M.isEmpty()) {
            return;
        }
        kx.a(new b(context.getApplicationContext(), M));
    }

    static CharSequence a(Context context, Intent intent, CharSequence charSequence) {
        if (charSequence != null) {
            return charSequence;
        }
        try {
            PackageManager packageManager = context.getPackageManager();
            return packageManager.getActivityInfo(intent.getComponent(), 0).loadLabel(packageManager);
        } catch (PackageManager.NameNotFoundException unused) {
            return "";
        }
    }

    private static class c {
        final String label;
        final Context mContext;
        final UserHandle yl;
        final com.android.launcher3.compat.f yn;
        final com.android.launcher3.shortcuts.e yo;
        final AppWidgetProviderInfo yp;
        final Intent yq;
        final Intent yr;

        public c(Intent intent, UserHandle userHandle, Context context) {
            this.yn = null;
            this.yo = null;
            this.yp = null;
            this.yq = intent;
            this.yl = userHandle;
            this.mContext = context;
            this.yr = (Intent) intent.getParcelableExtra("android.intent.extra.shortcut.INTENT");
            this.label = intent.getStringExtra("android.intent.extra.shortcut.NAME");
        }

        public c(com.android.launcher3.compat.f fVar, Context context) {
            this.yn = fVar;
            this.yo = null;
            this.yp = null;
            this.yq = null;
            this.yl = fVar.oL().getUser();
            this.mContext = context;
            this.yr = e.a(fVar);
            this.label = fVar.getLabel().toString();
        }

        public c(com.android.launcher3.shortcuts.e eVar, Context context) {
            this.yn = null;
            this.yo = eVar;
            this.yp = null;
            this.yq = null;
            this.mContext = context;
            this.yl = eVar.getUserHandle();
            this.yr = eVar.sq();
            this.label = eVar.getShortLabel().toString();
        }

        public c(AppWidgetProviderInfo appWidgetProviderInfo, int i, Context context) {
            this.yn = null;
            this.yo = null;
            this.yp = appWidgetProviderInfo;
            this.yq = null;
            this.mContext = context;
            this.yl = appWidgetProviderInfo.getProfile();
            this.yr = new Intent().setComponent(appWidgetProviderInfo.provider).putExtra(al.d.EH, i);
            this.label = appWidgetProviderInfo.label;
        }

        public String iI() {
            try {
                if (this.yn != null) {
                    return new JSONStringer().object().key(InstallShortcutReceiver.ya).value(this.yr.toUri(0)).key(InstallShortcutReceiver.yd).value(true).key(InstallShortcutReceiver.yg).value(com.android.launcher3.compat.s.ap(this.mContext).getSerialNumberForUser(this.yl)).endObject().toString();
                }
                if (this.yo != null) {
                    return new JSONStringer().object().key(InstallShortcutReceiver.ya).value(this.yr.toUri(0)).key(InstallShortcutReceiver.ye).value(true).key(InstallShortcutReceiver.yg).value(com.android.launcher3.compat.s.ap(this.mContext).getSerialNumberForUser(this.yl)).endObject().toString();
                }
                if (this.yp != null) {
                    return new JSONStringer().object().key(InstallShortcutReceiver.ya).value(this.yr.toUri(0)).key(InstallShortcutReceiver.yf).value(true).key(InstallShortcutReceiver.yg).value(com.android.launcher3.compat.s.ap(this.mContext).getSerialNumberForUser(this.yl)).endObject().toString();
                }
                if (this.yr.getAction() == null) {
                    this.yr.setAction("android.intent.action.VIEW");
                } else if (this.yr.getAction().equals("android.intent.action.MAIN") && this.yr.getCategories() != null && this.yr.getCategories().contains("android.intent.category.LAUNCHER")) {
                    this.yr.addFlags(270532608);
                }
                String charSequence = InstallShortcutReceiver.a(this.mContext, this.yr, this.label).toString();
                Bitmap bitmap = (Bitmap) this.yq.getParcelableExtra("android.intent.extra.shortcut.ICON");
                Intent.ShortcutIconResource shortcutIconResource = (Intent.ShortcutIconResource) this.yq.getParcelableExtra("android.intent.extra.shortcut.ICON_RESOURCE");
                JSONStringer value = new JSONStringer().object().key(InstallShortcutReceiver.ya).value(this.yr.toUri(0)).key("name").value(charSequence);
                if (bitmap != null) {
                    byte[] i = bf.i(bitmap);
                    value = value.key("icon").value(Base64.encodeToString(i, 0, i.length, 0));
                }
                if (shortcutIconResource != null) {
                    value = value.key("iconResource").value(shortcutIconResource.resourceName).key(InstallShortcutReceiver.yc).value(shortcutIconResource.packageName);
                }
                return value.endObject().toString();
            } catch (JSONException e) {
                Log.d(InstallShortcutReceiver.TAG, "Exception when adding shortcut: " + e);
                return null;
            }
        }

        public Pair<aa, Object> iJ() {
            if (this.yn != null) {
                e eVar = new e(this.mContext, this.yn, this.yl);
                final ad T = ad.T(this.mContext);
                eVar.title = "";
                eVar.zi = T.kw().b(this.yl);
                final bb gI = eVar.gI();
                if (Looper.myLooper() == LauncherModel.lf()) {
                    T.kw().a((ab) gI, this.yn, false);
                } else {
                    T.kx().b(new com.android.launcher3.util.w<bb>() { // from class: com.android.launcher3.InstallShortcutReceiver.c.1
                        @Override // com.android.launcher3.util.w
                        /* renamed from: iL, reason: merged with bridge method [inline-methods] */
                        public bb get() {
                            T.kw().a((ab) gI, c.this.yn, false);
                            return gI;
                        }
                    });
                }
                return Pair.create(gI, this.yn);
            }
            if (this.yo != null) {
                bb bbVar = new bb(this.yo, this.mContext);
                bbVar.zi = LauncherIcons.createShortcutIcon(this.yo, this.mContext);
                return Pair.create(bbVar, this.yo);
            }
            if (this.yp != null) {
                LauncherAppWidgetProviderInfo a = LauncherAppWidgetProviderInfo.a(this.mContext, this.yp);
                af afVar = new af(this.yr.getIntExtra(al.d.EH, 0), a.provider);
                y U = ad.U(this.mContext);
                afVar.zf = a.zf;
                afVar.zg = a.zg;
                afVar.spanX = Math.min(a.spanX, U.numColumns);
                afVar.spanY = Math.min(a.spanY, U.numRows);
                return Pair.create(afVar, this.yp);
            }
            return Pair.create(InstallShortcutReceiver.a(this.yq, ad.T(this.mContext)), null);
        }

        public boolean iK() {
            return this.yn != null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String c(Intent intent) {
        return intent.getComponent() == null ? intent.getPackage() : intent.getComponent().getPackageName();
    }

    private static c b(String str, Context context) {
        try {
            a aVar = new a(str, context);
            if (aVar.optBoolean(yd)) {
                com.android.launcher3.compat.f b2 = com.android.launcher3.compat.i.an(context).b(aVar.yk, aVar.yl);
                if (b2 == null) {
                    return null;
                }
                return new c(b2, context);
            }
            if (aVar.optBoolean(ye)) {
                List<com.android.launcher3.shortcuts.e> b3 = com.android.launcher3.shortcuts.a.aM(context).b(aVar.yk.getPackage(), Arrays.asList(aVar.yk.getStringExtra(com.android.launcher3.shortcuts.e.ajo)), aVar.yl);
                if (b3.isEmpty()) {
                    return null;
                }
                return new c(b3.get(0), context);
            }
            if (aVar.optBoolean(yf)) {
                int intExtra = aVar.yk.getIntExtra(al.d.EH, 0);
                AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(context).getAppWidgetInfo(intExtra);
                if (appWidgetInfo != null && appWidgetInfo.provider.equals(aVar.yk.getComponent()) && appWidgetInfo.getProfile().equals(aVar.yl)) {
                    return new c(appWidgetInfo, intExtra, context);
                }
                return null;
            }
            Intent intent = new Intent();
            intent.putExtra("android.intent.extra.shortcut.INTENT", aVar.yk);
            intent.putExtra("android.intent.extra.shortcut.NAME", aVar.getString("name"));
            String optString = aVar.optString("icon");
            String optString2 = aVar.optString("iconResource");
            String optString3 = aVar.optString(yc);
            if (optString != null && !optString.isEmpty()) {
                byte[] decode = Base64.decode(optString, 0);
                intent.putExtra("android.intent.extra.shortcut.ICON", BitmapFactory.decodeByteArray(decode, 0, decode.length));
            } else if (optString2 != null && !optString2.isEmpty()) {
                Intent.ShortcutIconResource shortcutIconResource = new Intent.ShortcutIconResource();
                shortcutIconResource.resourceName = optString2;
                shortcutIconResource.packageName = optString3;
                intent.putExtra("android.intent.extra.shortcut.ICON_RESOURCE", shortcutIconResource);
            }
            return new c(intent, aVar.yl, context);
        } catch (URISyntaxException | JSONException e) {
            Log.d(TAG, "Exception reading shortcut to add: " + e);
            return null;
        }
    }

    private static class a extends JSONObject {
        public final Intent yk;
        public final UserHandle yl;

        private a(String str, Context context) throws JSONException, URISyntaxException {
            super(str);
            UserHandle myUserHandle;
            this.yk = Intent.parseUri(getString(InstallShortcutReceiver.ya), 0);
            if (has(InstallShortcutReceiver.yg)) {
                myUserHandle = com.android.launcher3.compat.s.ap(context).getUserForSerialNumber(getLong(InstallShortcutReceiver.yg));
            } else {
                myUserHandle = Process.myUserHandle();
            }
            this.yl = myUserHandle;
            if (this.yl == null) {
                throw new JSONException("Invalid user");
            }
        }
    }

    private static c a(c cVar) {
        com.android.launcher3.compat.f b2;
        return (cVar.iK() || !bf.e(cVar.yr) || (b2 = com.android.launcher3.compat.i.an(cVar.mContext).b(cVar.yr, cVar.yl)) == null) ? cVar : new c(b2, cVar.mContext);
    }

    private static class b extends com.android.launcher3.util.w<List<Pair<aa, Object>>> {
        private final Context mContext;
        private final ArrayList<c> ym;

        public b(Context context, ArrayList<c> arrayList) {
            this.mContext = context;
            this.ym = arrayList;
        }

        @Override // com.android.launcher3.util.w
        /* renamed from: iH, reason: merged with bridge method [inline-methods] */
        public ArrayList<Pair<aa, Object>> get() {
            com.android.launcher3.util.v.tb();
            ArrayList<Pair<aa, Object>> arrayList = new ArrayList<>();
            com.android.launcher3.compat.i an = com.android.launcher3.compat.i.an(this.mContext);
            Iterator<c> it = this.ym.iterator();
            while (it.hasNext()) {
                c next = it.next();
                String c = InstallShortcutReceiver.c(next.yr);
                if (TextUtils.isEmpty(c) || an.g(c, next.yl)) {
                    arrayList.add(next.iJ());
                }
            }
            return arrayList;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static bb a(Intent intent, ad adVar) {
        Intent intent2 = (Intent) intent.getParcelableExtra("android.intent.extra.shortcut.INTENT");
        String stringExtra = intent.getStringExtra("android.intent.extra.shortcut.NAME");
        Parcelable parcelableExtra = intent.getParcelableExtra("android.intent.extra.shortcut.ICON");
        if (intent2 == null) {
            Log.e(TAG, "Can't construct ShorcutInfo with null intent");
            return null;
        }
        String a2 = bf.a(adVar.getContext(), stringExtra, intent2);
        bb bbVar = new bb();
        bbVar.yl = Process.myUserHandle();
        if (parcelableExtra instanceof Bitmap) {
            bbVar.zi = LauncherIcons.createIconBitmap((Bitmap) parcelableExtra, adVar.getContext());
        } else {
            Parcelable parcelableExtra2 = intent.getParcelableExtra("android.intent.extra.shortcut.ICON_RESOURCE");
            if (parcelableExtra2 instanceof Intent.ShortcutIconResource) {
                bbVar.Iv = (Intent.ShortcutIconResource) parcelableExtra2;
                bbVar.zi = LauncherIcons.createIconBitmap(bbVar.Iv, adVar.getContext());
            }
        }
        if (bbVar.zi == null) {
            bbVar.zi = adVar.kw().b(bbVar.yl);
        }
        bbVar.title = bf.b(a2);
        bbVar.xC = com.android.launcher3.compat.s.ap(adVar.getContext()).a(bbVar.title, bbVar.yl);
        bbVar.intent = intent2;
        return bbVar;
    }
}
