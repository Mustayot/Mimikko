package com.android.launcher3.shortcuts;

import android.annotation.TargetApi;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.al;
import com.tencent.sonic.sdk.SonicSession;
import java.io.IOException;
import java.util.HashMap;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: ShortcutInfoBackport.java */
@TargetApi(24)
/* loaded from: classes.dex */
public class d extends e {
    private static final String ajk = "com.android.launcher3.DEEP_SHORTCUT";
    private HashMap<String, String> ajl;
    private String ajm;
    private String ajn;
    private ComponentName mActivity;
    private Context mContext;
    private String mPackageName;

    @Override // com.android.launcher3.shortcuts.e
    public CharSequence getDisabledMessage() {
        return "Disabled";
    }

    @Override // com.android.launcher3.shortcuts.e
    public int getRank() {
        return 1;
    }

    @Override // com.android.launcher3.shortcuts.e
    public boolean isDeclaredInManifest() {
        return true;
    }

    @Override // com.android.launcher3.shortcuts.e
    public boolean isDynamic() {
        return false;
    }

    @Override // com.android.launcher3.shortcuts.e
    public boolean isPinned() {
        return false;
    }

    @Override // com.android.launcher3.shortcuts.e
    public String toString() {
        return "";
    }

    public d(Context context, Resources resources, String str, ComponentName componentName, XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
        super(null);
        this.ajl = new HashMap<>();
        this.ajm = "";
        this.mContext = context;
        this.mPackageName = str;
        this.mActivity = componentName;
        for (int i = 0; i < xmlResourceParser.getAttributeCount(); i++) {
            this.ajl.put(xmlResourceParser.getAttributeName(i), xmlResourceParser.getAttributeValue(i));
        }
        xmlResourceParser.nextToken();
        for (int i2 = 0; i2 < xmlResourceParser.getAttributeCount(); i2++) {
            this.ajl.put(xmlResourceParser.getAttributeName(i2), xmlResourceParser.getAttributeValue(i2));
        }
        if (this.ajl.containsKey("shortcutShortLabel")) {
            this.ajm = resources.getString(Integer.valueOf(this.ajl.get("shortcutShortLabel").substring(1)).intValue());
        }
        if (this.ajl.containsKey("shortcutLongLabel")) {
            this.ajn = resources.getString(Integer.valueOf(this.ajl.get("shortcutLongLabel").substring(1)).intValue());
        } else {
            this.ajn = this.ajm;
        }
    }

    public Drawable getIcon(int i) {
        try {
            if (this.ajl.containsKey(al.b.ICON)) {
                return this.mContext.getPackageManager().getResourcesForApplication(this.mPackageName).getDrawableForDensity(Integer.valueOf(this.ajl.get(al.b.ICON).substring(1)).intValue(), i, this.mContext.getTheme());
            }
            return null;
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return null;
        } catch (Resources.NotFoundException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    @Override // com.android.launcher3.shortcuts.e
    public Intent sq() {
        return new Intent(this.ajl.containsKey("action") ? this.ajl.get("action") : "android.intent.action.MAIN").addCategory(ajk).setComponent(sr()).setPackage(getPackage()).setFlags(268484608).putExtra(e.ajo, getId()).setData(getData());
    }

    private Uri getData() {
        if (this.ajl.containsKey("data")) {
            return Uri.parse(this.ajl.get("data"));
        }
        return null;
    }

    @Override // com.android.launcher3.shortcuts.e
    public String getPackage() {
        if (this.ajl.containsKey("targetPackage")) {
            return this.ajl.get("targetPackage");
        }
        return this.mPackageName;
    }

    @Override // com.android.launcher3.shortcuts.e
    public String getId() {
        return this.ajl.get("shortcutId");
    }

    @Override // com.android.launcher3.shortcuts.e
    public CharSequence getShortLabel() {
        return this.ajm;
    }

    @Override // com.android.launcher3.shortcuts.e
    public CharSequence getLongLabel() {
        return this.ajn;
    }

    @Override // com.android.launcher3.shortcuts.e
    public ComponentName getActivity() {
        return this.mActivity;
    }

    public ComponentName sr() {
        if (this.ajl.containsKey("targetClass")) {
            return new ComponentName(getPackage(), this.ajl.get("targetClass"));
        }
        return getActivity();
    }

    @Override // com.android.launcher3.shortcuts.e
    public UserHandle getUserHandle() {
        return Process.myUserHandle();
    }

    @Override // com.android.launcher3.shortcuts.e
    public boolean isEnabled() {
        if (this.ajl.containsKey("enabled")) {
            return this.ajl.get("enabled").toLowerCase().equals(SonicSession.OFFLINE_MODE_TRUE);
        }
        return true;
    }
}
