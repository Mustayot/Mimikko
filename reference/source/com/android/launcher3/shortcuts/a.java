package com.android.launcher3.shortcuts;

import android.annotation.TargetApi;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import android.util.Log;
import com.android.launcher3.aa;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.compat.i;
import com.tencent.sonic.sdk.SonicSession;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* compiled from: DeepShortcutManager.java */
/* loaded from: classes.dex */
public class a {
    private static final Object Ss = new Object();
    private static final String TAG = "DeepShortcutManager";
    private static final int aiY = 11;
    private static a aiZ;
    private boolean aja;
    private Context mContext;
    private final i xo;

    public void u(List<e> list) {
    }

    public static a aM(Context context) {
        a aVar;
        synchronized (Ss) {
            if (aiZ == null) {
                aiZ = new a(context.getApplicationContext());
            }
            aVar = aiZ;
        }
        return aVar;
    }

    private a(Context context) {
        this.xo = i.an(context);
        this.mContext = context;
    }

    public static boolean s(aa aaVar) {
        return (aaVar.ze != 0 || aaVar.gK() || ((aaVar instanceof bb) && ((bb) aaVar).ms())) ? false : true;
    }

    public boolean sn() {
        return this.aja;
    }

    public List<e> b(String str, List<String> list, UserHandle userHandle) {
        return a(11, str, (ComponentName) null, list, userHandle);
    }

    public List<e> a(ComponentName componentName, List<String> list, UserHandle userHandle) {
        return a(9, componentName.getPackageName(), componentName, list, userHandle);
    }

    @TargetApi(25)
    public void a(f fVar) {
        if (bf.Jr) {
            String packageName = fVar.componentName.getPackageName();
            String id = fVar.getId();
            UserHandle userHandle = fVar.yl;
            List<String> v = v(h(packageName, userHandle));
            v.remove(id);
            try {
                this.xo.pinShortcuts(packageName, v, userHandle);
                this.aja = true;
            } catch (IllegalStateException | SecurityException e) {
                Log.w(TAG, "Failed to unpin shortcut", e);
                this.aja = false;
            }
        }
    }

    @TargetApi(25)
    public void b(f fVar) {
        if (bf.Jr) {
            String packageName = fVar.componentName.getPackageName();
            String id = fVar.getId();
            UserHandle userHandle = fVar.yl;
            List<String> v = v(h(packageName, userHandle));
            v.add(id);
            try {
                this.xo.pinShortcuts(packageName, v, userHandle);
                this.aja = true;
            } catch (IllegalStateException | SecurityException e) {
                Log.w(TAG, "Failed to pin shortcut", e);
                this.aja = false;
            }
        }
    }

    @TargetApi(25)
    public void a(String str, String str2, Intent intent, Bundle bundle, UserHandle userHandle) {
        if (bf.Jr) {
            try {
                this.xo.startShortcut(str, str2, intent.getSourceBounds(), bundle, userHandle);
                this.aja = true;
                return;
            } catch (IllegalStateException | SecurityException e) {
                Log.e(TAG, "Failed to start shortcut", e);
                this.aja = false;
                return;
            }
        }
        this.mContext.startActivity(intent, bundle);
    }

    @TargetApi(25)
    public Drawable a(e eVar, int i) {
        if (bf.Jr) {
            try {
                Drawable shortcutIconDrawable = this.xo.getShortcutIconDrawable(eVar.getShortcutInfo(), i);
                this.aja = true;
                return shortcutIconDrawable;
            } catch (IllegalStateException | SecurityException e) {
                Log.e(TAG, "Failed to get shortcut icon", e);
                this.aja = false;
                return null;
            }
        }
        return ((d) eVar).getIcon(i);
    }

    public List<e> h(String str, UserHandle userHandle) {
        return a(2, str, (ComponentName) null, (List<String>) null, userHandle);
    }

    public List<e> a(String str, String str2, UserHandle userHandle) {
        ArrayList arrayList = new ArrayList(2);
        arrayList.add(str2);
        return a(2, str, (ComponentName) null, arrayList, userHandle);
    }

    public List<e> d(UserHandle userHandle) {
        return a(11, (String) null, (ComponentName) null, (List<String>) null, userHandle);
    }

    private List<String> v(List<e> list) {
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<e> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getId());
        }
        return arrayList;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0032  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0035  */
    @TargetApi(25)
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private List<e> a(int i, String str, ComponentName componentName, List<String> list, UserHandle userHandle) {
        List<ShortcutInfo> list2;
        if (bf.Jr) {
            LauncherApps.ShortcutQuery shortcutQuery = new LauncherApps.ShortcutQuery();
            shortcutQuery.setQueryFlags(i);
            if (str != null) {
                shortcutQuery.setPackage(str);
                shortcutQuery.setActivity(componentName);
                shortcutQuery.setShortcutIds(list);
            }
            try {
                list2 = this.xo.getShortcuts(shortcutQuery, userHandle);
            } catch (IllegalStateException | SecurityException e) {
                e = e;
                list2 = null;
            }
            try {
                this.aja = true;
            } catch (IllegalStateException | SecurityException e2) {
                e = e2;
                Log.e(TAG, "Failed to query for shortcuts", e);
                this.aja = false;
                if (list2 != null) {
                }
            }
            if (list2 != null) {
                return Collections.EMPTY_LIST;
            }
            ArrayList arrayList = new ArrayList(list2.size());
            Iterator<ShortcutInfo> it = list2.iterator();
            while (it.hasNext()) {
                arrayList.add(new e(it.next()));
            }
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList();
        try {
            if (str == null) {
                for (com.android.launcher3.compat.f fVar : this.xo.getActivityList(null, Process.myUserHandle())) {
                    a(fVar.getComponentName().getPackageName(), fVar.getComponentName(), arrayList2);
                }
            } else {
                a(str, componentName, arrayList2);
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        return arrayList2;
    }

    private void a(String str, ComponentName componentName, List<e> list) throws Exception {
        Resources resourcesForApplication = this.mContext.getPackageManager().getResourcesForApplication(str);
        XmlResourceParser openXmlResourceParser = resourcesForApplication.getAssets().openXmlResourceParser("AndroidManifest.xml");
        String className = componentName.getClassName();
        ArrayList arrayList = new ArrayList();
        String str2 = "";
        String str3 = null;
        while (true) {
            int nextToken = openXmlResourceParser.nextToken();
            if (nextToken == 1) {
                break;
            }
            if (nextToken == 2) {
                int i = 0;
                if (openXmlResourceParser.getName().equals("activity") || openXmlResourceParser.getName().equals("activity-alias")) {
                    String str4 = str2;
                    boolean z = false;
                    while (i < openXmlResourceParser.getAttributeCount()) {
                        String attributeName = openXmlResourceParser.getAttributeName(i);
                        if (attributeName.equals("name")) {
                            str4 = openXmlResourceParser.getAttributeValue(i);
                        } else if (attributeName.equals("exported")) {
                            z = openXmlResourceParser.getAttributeValue(i).toLowerCase().equals(SonicSession.OFFLINE_MODE_TRUE);
                        }
                        i++;
                    }
                    if (z) {
                        arrayList.add(str4);
                    }
                    str2 = str4;
                } else if (openXmlResourceParser.getName().equals("meta-data") && str2.equals(className)) {
                    String str5 = null;
                    boolean z2 = false;
                    while (i < openXmlResourceParser.getAttributeCount()) {
                        if (openXmlResourceParser.getAttributeName(i).equals("name") && openXmlResourceParser.getAttributeValue(i).equals("android.app.shortcuts")) {
                            z2 = true;
                        } else if (openXmlResourceParser.getAttributeName(i).equals("resource")) {
                            str5 = openXmlResourceParser.getAttributeValue(i);
                        }
                        i++;
                    }
                    if (z2 && str5 != null) {
                        str3 = str5;
                    }
                }
            }
        }
        if (str3 == null) {
            return;
        }
        XmlResourceParser xml = resourcesForApplication.getXml(Integer.parseInt(str3.substring(1)));
        while (true) {
            int nextToken2 = xml.nextToken();
            if (nextToken2 == 1) {
                return;
            }
            if (nextToken2 == 2 && xml.getName().equals("shortcut")) {
                d dVar = new d(this.mContext, resourcesForApplication, str, componentName, xml);
                String className2 = dVar.sr().getClassName();
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    if (className2.equals((String) it.next())) {
                        list.add(dVar);
                        break;
                    }
                }
            }
        }
    }

    @TargetApi(25)
    public boolean so() {
        if (!bf.Jr) {
            return true;
        }
        try {
            return this.xo.hasShortcutHostPermission();
        } catch (IllegalStateException | SecurityException e) {
            Log.e(TAG, "Failed to make shortcut manager call", e);
            return false;
        }
    }
}
