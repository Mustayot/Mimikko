/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfi
 * 原始类名 : IconPackHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.ArrayMap;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.util.SparseIntArray;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.R;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* compiled from: IconPackHelper.java */
/* loaded from: classes3.dex */
public class IconPackHelper {
    private static final String TAG = "IconPackHelper";
    public static final String cRf = "appfilter";
    public static final String cRg = "appfilter.xml";
    public static final String cRh = "scale";
    public static final String cRi = "iconback";
    public static final String cRj = "iconupon";
    public static final String cRk = "iconmask";
    public static final String cRl = "item";
    public static final String cRm = "calendar";
    public static final String cRn = ":CALENDAR";
    public static final String cRo = "component";
    public static final String cRp = "ComponentInfo{";
    public static final String cRq = "prefix";
    public static final String cRr = "xml";
    public static final String cRs = "drawable";

    /* JADX WARN: Removed duplicated region for block: B:128:0x029f A[ADDED_TO_REGION, ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:13:0x00a0 A[ADDED_TO_REGION] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean a(@NonNull Context context, @NonNull String str, @NonNull bfj bfjVar) {
        Resources resources;
        int i;
        XmlPullParser xmlPullParser;
        int i2;
        int i3;
        int i4;
        float f;
        SparseIntArray sparseIntArray;
        int i5;
        int i6;
        boolean z;
        PackageManager packageManager = context.getPackageManager();
        int i7 = 1;
        String str2 = null;
        int i8 = 0;
        try {
            i = packageManager.getPackageInfo(str, 0).versionCode;
            try {
                resources = packageManager.getResourcesForApplication(str);
                try {
                    int identifier = resources.getIdentifier(cRf, cRr, str);
                    if (identifier != 0) {
                        xmlPullParser = resources.getXml(identifier);
                    } else {
                        InputStream open = resources.getAssets().open(cRg);
                        XmlPullParserFactory newInstance = XmlPullParserFactory.newInstance();
                        newInstance.setNamespaceAware(true);
                        XmlPullParser newPullParser = newInstance.newPullParser();
                        newPullParser.setInput(open, "UTF-8");
                        xmlPullParser = newPullParser;
                    }
                } catch (PackageManager.NameNotFoundException e) {
                    e = e;
                    Log.e(TAG, "NameNotFoundException e=" + e);
                    xmlPullParser = null;
                    return resources == null ? false : false;
                } catch (IOException e2) {
                    e = e2;
                    Log.e(TAG, "IOException e=" + e);
                    xmlPullParser = null;
                    if (resources == null) {
                    }
                } catch (XmlPullParserException e3) {
                    e = e3;
                    Log.e(TAG, "XmlPullParserException e=" + e);
                    xmlPullParser = null;
                    if (resources == null) {
                    }
                }
            } catch (PackageManager.NameNotFoundException e4) {
                e = e4;
                resources = null;
            } catch (IOException e5) {
                e = e5;
                resources = null;
            } catch (XmlPullParserException e6) {
                e = e6;
                resources = null;
            }
        } catch (PackageManager.NameNotFoundException e7) {
            e = e7;
            resources = null;
            i = 0;
        } catch (IOException e8) {
            e = e8;
            resources = null;
            i = 0;
        } catch (XmlPullParserException e9) {
            e = e9;
            resources = null;
            i = 0;
        }
        if (resources == null && xmlPullParser != null) {
            ArrayMap<ComponentName, Integer> arrayMap = new ArrayMap<>();
            ArrayMap<ComponentName, SparseIntArray> arrayMap2 = new ArrayMap<>();
            SparseArray<String> sparseArray = new SparseArray<>();
            ArrayMap arrayMap3 = new ArrayMap();
            try {
                int eventType = xmlPullParser.getEventType();
                sparseIntArray = null;
                i2 = 0;
                i3 = 0;
                i4 = 0;
                f = 1.0f;
                while (eventType != i7) {
                    if (eventType != 2) {
                        try {
                            eventType = xmlPullParser.next();
                            i7 = 1;
                        } catch (IOException e10) {
                            e = e10;
                            Log.e(TAG, "IOException2 e=" + e);
                            bfjVar.cRt = i;
                            bfjVar.mResources = resources;
                            bfjVar.mPackageName = str;
                            bfjVar.cRu = i2;
                            bfjVar.cRv = i3;
                            bfjVar.cRw = i4;
                            bfjVar.mIconScale = f;
                            bfjVar.cRy = arrayMap;
                            bfjVar.cRx = arrayMap2;
                            bfjVar.cRC = sparseArray;
                            a(context, arrayMap, arrayMap2, sparseIntArray, (ArrayMap<String, Integer>) arrayMap3);
                            return true;
                        } catch (XmlPullParserException e11) {
                            e = e11;
                            Log.e(TAG, "XmlPullParserException2 e=" + e);
                            bfjVar.cRt = i;
                            bfjVar.mResources = resources;
                            bfjVar.mPackageName = str;
                            bfjVar.cRu = i2;
                            bfjVar.cRv = i3;
                            bfjVar.cRw = i4;
                            bfjVar.mIconScale = f;
                            bfjVar.cRy = arrayMap;
                            bfjVar.cRx = arrayMap2;
                            bfjVar.cRC = sparseArray;
                            a(context, arrayMap, arrayMap2, sparseIntArray, (ArrayMap<String, Integer>) arrayMap3);
                            return true;
                        }
                    } else {
                        try {
                            String name = xmlPullParser.getName();
                            if (cRh.equals(name)) {
                                String attributeValue = xmlPullParser.getAttributeValue(i8);
                                if (!TextUtils.isEmpty(attributeValue)) {
                                    try {
                                        f = Float.parseFloat(attributeValue);
                                    } catch (NumberFormatException unused) {
                                    }
                                }
                            } else if (cRi.equals(name)) {
                                i2 = a(str, resources, xmlPullParser, str2, sparseArray);
                            } else if (cRj.equals(name)) {
                                i3 = a(str, resources, xmlPullParser, str2, sparseArray);
                            } else if (cRk.equals(name)) {
                                i4 = a(str, resources, xmlPullParser, str2, sparseArray);
                            } else {
                                if (cRl.equals(name)) {
                                    String attributeValue2 = xmlPullParser.getAttributeValue(str2, cRo);
                                    int a = a(str, resources, xmlPullParser, "drawable", sparseArray);
                                    if (!TextUtils.isEmpty(attributeValue2) && a != 0) {
                                        if (attributeValue2.startsWith(cRp)) {
                                            ComponentName unflattenFromString = ComponentName.unflattenFromString(attributeValue2.substring(14, attributeValue2.length() - 1));
                                            if (unflattenFromString != null) {
                                                arrayMap.put(unflattenFromString, Integer.valueOf(a));
                                            }
                                        } else if (attributeValue2.startsWith(":")) {
                                            arrayMap3.put(attributeValue2.substring(0, attributeValue2.length()), Integer.valueOf(a));
                                        }
                                    }
                                } else if (cRm.equals(name)) {
                                    String attributeValue3 = xmlPullParser.getAttributeValue(null, cRo);
                                    String attributeValue4 = xmlPullParser.getAttributeValue(null, "prefix");
                                    if (!TextUtils.isEmpty(attributeValue3) && !TextUtils.isEmpty(attributeValue3)) {
                                        i5 = i2;
                                        int i9 = 31;
                                        try {
                                            SparseIntArray sparseIntArray2 = new SparseIntArray(31);
                                            i6 = i3;
                                            int i10 = 0;
                                            while (true) {
                                                if (i10 >= i9) {
                                                    z = true;
                                                    break;
                                                }
                                                try {
                                                    StringBuilder sb = new StringBuilder();
                                                    sb.append(attributeValue4);
                                                    int i11 = i10 + 1;
                                                    String str3 = attributeValue4;
                                                    sb.append(String.valueOf(i11));
                                                    String sb2 = sb.toString();
                                                    int identifier2 = resources.getIdentifier(sb2, "drawable", str);
                                                    sparseIntArray2.put(i10, identifier2);
                                                    if (identifier2 == 0) {
                                                        z = false;
                                                        break;
                                                    }
                                                    sparseArray.put(identifier2, sb2);
                                                    i10 = i11;
                                                    attributeValue4 = str3;
                                                    i9 = 31;
                                                } catch (IOException e12) {
                                                    e = e12;
                                                    i2 = i5;
                                                    i3 = i6;
                                                    Log.e(TAG, "IOException2 e=" + e);
                                                    bfjVar.cRt = i;
                                                    bfjVar.mResources = resources;
                                                    bfjVar.mPackageName = str;
                                                    bfjVar.cRu = i2;
                                                    bfjVar.cRv = i3;
                                                    bfjVar.cRw = i4;
                                                    bfjVar.mIconScale = f;
                                                    bfjVar.cRy = arrayMap;
                                                    bfjVar.cRx = arrayMap2;
                                                    bfjVar.cRC = sparseArray;
                                                    a(context, arrayMap, arrayMap2, sparseIntArray, (ArrayMap<String, Integer>) arrayMap3);
                                                    return true;
                                                } catch (XmlPullParserException e13) {
                                                    e = e13;
                                                    i2 = i5;
                                                    i3 = i6;
                                                    Log.e(TAG, "XmlPullParserException2 e=" + e);
                                                    bfjVar.cRt = i;
                                                    bfjVar.mResources = resources;
                                                    bfjVar.mPackageName = str;
                                                    bfjVar.cRu = i2;
                                                    bfjVar.cRv = i3;
                                                    bfjVar.cRw = i4;
                                                    bfjVar.mIconScale = f;
                                                    bfjVar.cRy = arrayMap;
                                                    bfjVar.cRx = arrayMap2;
                                                    bfjVar.cRC = sparseArray;
                                                    a(context, arrayMap, arrayMap2, sparseIntArray, (ArrayMap<String, Integer>) arrayMap3);
                                                    return true;
                                                }
                                            }
                                            if (z && attributeValue3.startsWith(cRp)) {
                                                ComponentName unflattenFromString2 = ComponentName.unflattenFromString(attributeValue3.substring(14, attributeValue3.length() - 1));
                                                if (unflattenFromString2 != null) {
                                                    arrayMap2.put(unflattenFromString2, sparseIntArray2);
                                                }
                                            } else if (z && cRn.equals(name)) {
                                                sparseIntArray = sparseIntArray2;
                                            }
                                            i2 = i5;
                                            i3 = i6;
                                        } catch (IOException e14) {
                                            e = e14;
                                            i2 = i5;
                                        } catch (XmlPullParserException e15) {
                                            e = e15;
                                            i2 = i5;
                                        }
                                    }
                                }
                                i5 = i2;
                                i6 = i3;
                                i2 = i5;
                                i3 = i6;
                            }
                            eventType = xmlPullParser.next();
                            i7 = 1;
                            str2 = null;
                            i8 = 0;
                        } catch (IOException e16) {
                            e = e16;
                        } catch (XmlPullParserException e17) {
                            e = e17;
                        }
                    }
                }
            } catch (IOException e18) {
                e = e18;
                i2 = 0;
                i3 = 0;
                i4 = 0;
                f = 1.0f;
                sparseIntArray = null;
            } catch (XmlPullParserException e19) {
                e = e19;
                i2 = 0;
                i3 = 0;
                i4 = 0;
                f = 1.0f;
                sparseIntArray = null;
            }
            bfjVar.cRt = i;
            bfjVar.mResources = resources;
            bfjVar.mPackageName = str;
            bfjVar.cRu = i2;
            bfjVar.cRv = i3;
            bfjVar.cRw = i4;
            bfjVar.mIconScale = f;
            bfjVar.cRy = arrayMap;
            bfjVar.cRx = arrayMap2;
            bfjVar.cRC = sparseArray;
            a(context, arrayMap, arrayMap2, sparseIntArray, (ArrayMap<String, Integer>) arrayMap3);
            return true;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static void a(@NonNull Context context, @NonNull Map<ComponentName, Integer> map, @NonNull Map<ComponentName, SparseIntArray> map2, @Nullable SparseIntArray sparseIntArray, @NonNull ArrayMap<String, Integer> arrayMap) {
        ArrayMap arrayMap2 = new ArrayMap();
        try {
            XmlResourceParser xml = context.getResources().getXml(bex.m.icon_pack_extention);
            int eventType = xml.getEventType();
            while (eventType != 1) {
                if (eventType != 2) {
                    eventType = xml.next();
                } else {
                    if ("cns".equals(xml.getName())) {
                        String attributeValue = xml.getAttributeValue(null, "name");
                        String attributeValue2 = xml.getAttributeValue(null, "cn");
                        ComponentName unflattenFromString = TextUtils.isEmpty(attributeValue2) ? null : ComponentName.unflattenFromString(attributeValue2);
                        if (!TextUtils.isEmpty(attributeValue) && unflattenFromString != null) {
                            ArrayList arrayList = (ArrayList) arrayMap2.get(attributeValue);
                            if (arrayList == null) {
                                arrayList = new ArrayList();
                                arrayMap2.put(attributeValue, arrayList);
                            }
                            arrayList.add(unflattenFromString);
                        }
                    }
                    eventType = xml.next();
                }
            }
        } catch (IOException e) {
            Log.e(TAG, "extendIconPacks IOException e=" + e);
        } catch (XmlPullParserException e2) {
            Log.e(TAG, "extendIconPacks XmlPullParserException e=" + e2);
        }
        if (arrayMap2.isEmpty()) {
            return;
        }
        ArrayList arrayList2 = new ArrayList();
        for (Map.Entry entry : arrayMap2.entrySet()) {
            String str = (String) entry.getKey();
            arrayList2.clear();
            ArrayList arrayList3 = (ArrayList) entry.getValue();
            if (cRm.equals(str.toLowerCase())) {
                Iterator it = arrayList3.iterator();
                SparseIntArray sparseIntArray2 = null;
                while (it.hasNext()) {
                    ComponentName componentName = (ComponentName) it.next();
                    if (!map2.containsKey(componentName)) {
                        arrayList2.add(componentName);
                    } else if (sparseIntArray2 == null) {
                        sparseIntArray2 = map2.get(componentName);
                    }
                }
                if (sparseIntArray != null) {
                    sparseIntArray2 = sparseIntArray;
                }
                if (sparseIntArray2 != null) {
                    Iterator it2 = arrayList2.iterator();
                    while (it2.hasNext()) {
                        map2.put((ComponentName) it2.next(), sparseIntArray2);
                    }
                }
            }
            int i = 0;
            Iterator it3 = arrayList3.iterator();
            while (it3.hasNext()) {
                ComponentName componentName2 = (ComponentName) it3.next();
                Integer num = map.get(componentName2);
                if (num == null || num.intValue() == 0) {
                    arrayList2.add(componentName2);
                } else if (i == 0) {
                    i = num.intValue();
                }
            }
            Integer num2 = arrayMap.get(str);
            if (num2 != null && num2.intValue() != 0) {
                i = num2.intValue();
            }
            Iterator it4 = arrayList2.iterator();
            while (it4.hasNext()) {
                map.put((ComponentName) it4.next(), Integer.valueOf(i));
            }
        }
    }

    private static int a(@NonNull String str, @NonNull Resources resources, @NonNull XmlPullParser xmlPullParser, @Nullable String str2, @NonNull SparseArray<String> sparseArray) {
        String attributeValue;
        if (TextUtils.isEmpty(str2)) {
            attributeValue = xmlPullParser.getAttributeValue(0);
        } else {
            attributeValue = xmlPullParser.getAttributeValue(null, str2);
        }
        if (TextUtils.isEmpty(attributeValue)) {
            return 0;
        }
        int a = a(sparseArray, attributeValue);
        if (a != -1) {
            return sparseArray.keyAt(a);
        }
        int identifier = resources.getIdentifier(attributeValue, "drawable", str);
        Log.d(TAG, "getAttrDrawableResId: name=" + str2 + ", value=" + attributeValue + ", resId=" + identifier);
        if (identifier == 0) {
            return identifier;
        }
        sparseArray.put(identifier, attributeValue);
        return identifier;
    }

    private static int a(@NonNull SparseArray<String> sparseArray, String str) {
        int size = sparseArray.size();
        for (int i = 0; i < size; i++) {
            if (str == null) {
                if (sparseArray.valueAt(i) == null) {
                    return i;
                }
            } else if (str.equals(sparseArray.valueAt(i))) {
                return i;
            }
        }
        return -1;
    }

    @NonNull
    public static ArrayList<bfh> fP(@NonNull Context context) {
        PackageManager packageManager = context.getPackageManager();
        ArrayList<bfh> arrayList = new ArrayList<>();
        a(packageManager, arrayList, new Intent("com.novalauncher.THEME"));
        a(packageManager, arrayList, new Intent("com.gau.go.launcherex.theme"));
        a(packageManager, arrayList, new Intent("android.intent.action.MAIN").addCategory("com.anddoes.launcher.THEME"));
        a(packageManager, arrayList, new Intent("org.adw.launcher.icons.ACTION_PICK_ICON"));
        Collections.sort(arrayList);
        return arrayList;
    }

    public static boolean fQ(@NonNull Context context) {
        PackageManager packageManager = context.getPackageManager();
        ArrayList arrayList = new ArrayList();
        a(packageManager, (ArrayList<bfh>) arrayList, new Intent("com.novalauncher.THEME"));
        if (arrayList.size() > 0) {
            return true;
        }
        a(packageManager, (ArrayList<bfh>) arrayList, new Intent("com.gau.go.launcherex.theme"));
        if (arrayList.size() > 0) {
            return true;
        }
        a(packageManager, (ArrayList<bfh>) arrayList, new Intent("android.intent.action.MAIN").addCategory("com.anddoes.launcher.THEME"));
        if (arrayList.size() > 0) {
            return true;
        }
        a(packageManager, (ArrayList<bfh>) arrayList, new Intent("org.adw.launcher.icons.ACTION_PICK_ICON"));
        return arrayList.size() > 0;
    }

    public static ArrayList<bfh> a(@NonNull PackageManager packageManager, @NonNull ArrayList<bfh> arrayList, @NonNull Intent intent) {
        int i;
        for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(intent, 0)) {
            String str = resolveInfo.activityInfo.packageName;
            if (resolveInfo.activityInfo.exported && !k(arrayList, str)) {
                String charSequence = resolveInfo.activityInfo.loadLabel(packageManager).toString();
                Drawable loadIcon = resolveInfo.activityInfo.loadIcon(packageManager);
                try {
                    i = packageManager.getPackageInfo(str, 0).versionCode;
                } catch (PackageManager.NameNotFoundException e) {
                    Log.e(TAG, "loadAppInfo NameNotFoundException e=" + e);
                    i = 0;
                }
                arrayList.add(new AppInfo(charSequence, str, i, loadIcon));
            }
        }
        return arrayList;
    }

    public static boolean k(List<bfh> list, String str) {
        Iterator<bfh> it = list.iterator();
        while (it.hasNext()) {
            if (TextUtils.equals(it.next().pkg, str)) {
                return true;
            }
        }
        return false;
    }

    public static void fR(@NonNull Context context) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        intent.setData(Uri.parse("market://search?q=" + context.getString(bex.j.theme_icon_pack)));
        if (intent.resolveActivity(context.getPackageManager()) != null) {
            context.startActivity(intent);
        }
    }
}
