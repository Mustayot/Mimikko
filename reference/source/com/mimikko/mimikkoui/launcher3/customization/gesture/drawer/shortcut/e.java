package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import android.util.Xml;
import com.android.launcher3.ba;
import com.mimikko.common.utils.h;
import def.bgl;
import def.bhr;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: ShortcutMenuUtils.java */
/* loaded from: classes2.dex */
class e {
    private static final String TAG = "ShortcutMenuUtils";
    public static final int bWq = 4;
    public static final int cpe = 16;
    private static final String cqt = "key_shortcut_menu";
    private static final String cqu = "key_shortcut_tip";
    private static final String cqv = "today_bangumi,shouer_broadcast,wallpaper,schedule,system_settings,qq,bilibili,wangyi_music,taobao,weibo,weixin,b612,tieba,qq_music";
    private static final String cqw = "today_bangumi";
    private static final int cqy = 1;
    private static final int cqz = 2;
    private List<c> cqB;
    private c cqC;
    private c cqD;
    private static final int[] cqx = {ba.h.ic_shortcut_today_bangumi_sunday, ba.h.ic_shortcut_today_bangumi_monday, ba.h.ic_shortcut_today_bangumi_tuesday, ba.h.ic_shortcut_today_bangumi_wednesday, ba.h.ic_shortcut_today_bangumi_thursday, ba.h.ic_shortcut_today_bangumi_friday, ba.h.ic_shortcut_today_bangumi_saturday};
    private static final e cqA = new e();

    static e alm() {
        return cqA;
    }

    private e() {
    }

    private String en(Context context) {
        String string = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.getPrefs(context).getString(cqt, null);
        return TextUtils.isEmpty(string) ? cqv : string;
    }

    @NonNull
    public List<c> eo(@NonNull Context context) {
        eq(context);
        et(context);
        List<String> gx = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.gx(en(context));
        ArrayList arrayList = new ArrayList(gx.size());
        Iterator<String> it = gx.iterator();
        while (it.hasNext()) {
            c g = g(this.cqB, it.next().trim());
            if (g != null) {
                arrayList.add(g);
            }
        }
        return arrayList;
    }

    @Nullable
    private c g(@NonNull List<c> list, String str) {
        for (c cVar : list) {
            if (TextUtils.equals(cVar.getId(), str)) {
                return cVar;
            }
        }
        return null;
    }

    @NonNull
    public c ep(@NonNull Context context) {
        if (this.cqC == null) {
            c cVar = new c();
            cVar.setIconResId(ba.h.ic_add_white_20dp);
            cVar.setBgColor(ContextCompat.getColor(context, ba.f.shortcut_menu_add_item_color));
            cVar.lG(3);
            cVar.lF(1);
            this.cqC = cVar;
        }
        return this.cqC;
    }

    public List<c> e(Context context, List<c> list) {
        eq(context);
        ArrayList arrayList = new ArrayList(this.cqB);
        arrayList.removeAll(list);
        return arrayList;
    }

    private void eq(Context context) {
        if (this.cqB == null) {
            this.cqB = Collections.unmodifiableList(er(context));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:55:? A[Catch: IOException | XmlPullParserException -> 0x0100, IOException | XmlPullParserException -> 0x0100, SYNTHETIC, TRY_LEAVE, TryCatch #4 {IOException | XmlPullParserException -> 0x0100, blocks: (B:63:0x00bd, B:48:0x00f2, B:48:0x00f2, B:44:0x00fc, B:44:0x00fc, B:53:0x00f8, B:53:0x00f8, B:45:0x00ff, B:45:0x00ff), top: B:2:0x000a }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private List<c> er(Context context) {
        Throwable th;
        Throwable th2;
        Throwable th3;
        bhr.ix("parseAllShortcutMenuItems");
        ArrayList arrayList = new ArrayList();
        try {
            try {
                XmlResourceParser xml = context.getResources().getXml(ba.t.shortcut_menu_entities);
                try {
                    try {
                        int depth = xml.getDepth();
                        while (true) {
                            int next = xml.next();
                            if (next == 3) {
                                try {
                                    if (xml.getDepth() <= depth) {
                                        break;
                                    }
                                } catch (Throwable th4) {
                                    th3 = th4;
                                    th2 = null;
                                    th = th3;
                                    if (xml == null) {
                                        throw th;
                                    }
                                    if (th2 == null) {
                                        xml.close();
                                        throw th;
                                    }
                                    try {
                                        xml.close();
                                        throw th;
                                    } catch (Throwable th5) {
                                        th2.addSuppressed(th5);
                                        throw th;
                                    }
                                }
                            }
                            int i = 1;
                            if (next == 1) {
                                break;
                            }
                            if (next == 2 && "ShortcutMenuItem".equals(xml.getName())) {
                                TypedArray obtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xml), ba.s.ShortcutMenuItem);
                                String string = obtainStyledAttributes.getString(ba.s.ShortcutMenuItem_sm_id);
                                String string2 = obtainStyledAttributes.getString(ba.s.ShortcutMenuItem_sm_itemName);
                                int color = obtainStyledAttributes.getColor(ba.s.ShortcutMenuItem_sm_bgColor, -1);
                                String string3 = obtainStyledAttributes.getString(ba.s.ShortcutMenuItem_sm_pkgName);
                                String string4 = obtainStyledAttributes.getString(ba.s.ShortcutMenuItem_sm_clsName);
                                String string5 = obtainStyledAttributes.getString(ba.s.ShortcutMenuItem_sm_path);
                                int resourceId = obtainStyledAttributes.getResourceId(ba.s.ShortcutMenuItem_sm_iconResId, 0);
                                int i2 = obtainStyledAttributes.getInt(ba.s.ShortcutMenuItem_sm_span, 1);
                                c cVar = new c(string, string2, resourceId, color, string3, string4, string5, i2, obtainStyledAttributes.getBoolean(ba.s.ShortcutMenuItem_sm_isBgWhite, false));
                                if (i2 != 1) {
                                    i = 2;
                                }
                                cVar.lG(i);
                                arrayList.add(cVar);
                                obtainStyledAttributes.recycle();
                                if (TextUtils.equals(string, cqw)) {
                                    try {
                                        this.cqD = cVar;
                                    } catch (Throwable th6) {
                                        th = th6;
                                        th = th;
                                        th2 = null;
                                        if (xml == null) {
                                        }
                                    }
                                }
                            }
                        }
                        if (xml != null) {
                            xml.close();
                        }
                        bhr.end("parseAllShortcutMenuItems");
                        bgl.d(TAG, " parseAllShortcutMenuItems all shortcutMenu size = " + arrayList.size());
                        return arrayList;
                    } catch (Throwable th7) {
                        th = th7;
                    }
                } catch (Throwable th8) {
                    th = th8;
                }
            } catch (IOException | XmlPullParserException e) {
                e = e;
                throw new RuntimeException(e);
            }
        } catch (IOException | XmlPullParserException e2) {
            e = e2;
            throw new RuntimeException(e);
        }
    }

    public static boolean aC(List<c> list) {
        return aD(list) <= 16;
    }

    public static int aD(List<c> list) {
        int i = 0;
        while (true) {
            int i2 = 0;
            for (c cVar : list) {
                if (!cVar.alj()) {
                    if (cVar.getSpan() + i2 < 4) {
                        i2 += cVar.getSpan();
                    } else {
                        if (i2 + cVar.getSpan() == 4) {
                            break;
                        }
                        i2 = cVar.getSpan();
                        i++;
                    }
                }
            }
            return (i * 4) + i2;
            i++;
        }
    }

    public void f(Context context, List<String> list) {
        String aA = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.aA(list);
        if (TextUtils.equals(aA, en(context))) {
            return;
        }
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.getPrefs(context).edit().putString(cqt, aA).apply();
        bgl.d(TAG, "setPrefsShortcutIds: ids=" + aA);
    }

    public c es(Context context) {
        eq(context);
        return this.cqD;
    }

    public boolean et(Context context) {
        eq(context);
        int i = cqx[Calendar.getInstance().get(7) - 1];
        c cVar = this.cqD;
        if (cVar == null || cVar.getIconResId() == i) {
            return false;
        }
        cVar.setIconResId(i);
        return true;
    }

    private int eu(Context context) {
        return com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.getPrefs(context).getInt(cqu, 0);
    }

    public boolean ev(Context context) {
        return (eu(context) & 1) != 0;
    }

    public boolean ew(Context context) {
        return (eu(context) & 2) != 0;
    }

    public void y(Context context, int i) {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.getPrefs(context).edit().putInt(cqu, i | eu(context)).apply();
    }

    public void ex(Context context) {
        y(context, 1);
    }

    public void ey(Context context) {
        y(context, 2);
    }

    public boolean ez(Context context) {
        return h.a(context, com.mimikko.common.settings.b.bLj, true);
    }
}
