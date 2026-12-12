/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfm
 * 原始类名 : ThemeImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/* compiled from: ThemeImpl.java */
/* loaded from: classes3.dex */
public class ThemeImpl implements ITheme {
    private static final String TAG = "ThemeImpl";
    bew cRG;
    Set<String> cRH = new HashSet();
    int cRI = -1;

    /* compiled from: ThemeImpl.java */
    interface R {
        @Nullable
        Bitmap obtain();
    }

    @Override // def.beu
    public void E(@NonNull Context context, int i) {
    }

    @Override // def.beu
    public boolean b(@NonNull Context context, @NonNull bfa bfaVar) {
        bew bfjVar;
        Log.d(TAG, "notifyThemeChanged: ");
        if (bfaVar.themeType == 2) {
            bfjVar = new IconPackThemePlugin();
        } else {
            bfjVar = new NoneThemePlugin();
        }
        if (!bfjVar.a(context, bfaVar)) {
            Log.d(TAG, "notifyThemeChanged error,  ThemeInfo=" + bfaVar);
            return false;
        }
        if (this.cRG != null) {
            this.cRG.onDestroy();
        }
        this.cRG = bfjVar;
        this.cRI = fS(context);
        this.cRH.clear();
        Set<String> fT = fT(context);
        if (fT == null) {
            return true;
        }
        this.cRH.addAll(fT);
        return true;
    }

    private void F(Context context, int i) {
        bfd.getPrefs(context).edit().putInt(bes.cQM, i).apply();
    }

    private int fS(Context context) {
        return bfd.getPrefs(context).getInt(bes.cQM, -1);
    }

    private void a(Context context, Set<String> set) {
        bfd.getPrefs(context).edit().putStringSet(bes.cQN, set).apply();
    }

    private Set<String> fT(Context context) {
        return bfd.getPrefs(context).getStringSet(bes.cQN, null);
    }

    private Bitmap a(@NonNull Context context, @Nullable ComponentName componentName, int i, int i2, @Nullable a aVar) {
        int i3;
        if (this.cRG == null) {
            return null;
        }
        int dayOfMonth = bfd.getDayOfMonth();
        Bitmap a2 = this.cRG.a(componentName, dayOfMonth);
        if (a2 != null && componentName != null) {
            this.cRI = dayOfMonth;
            F(context, dayOfMonth);
            if (!this.cRH.contains(componentName.getPackageName())) {
                this.cRH.add(componentName.getPackageName());
                a(context, this.cRH);
            }
        }
        if (a2 != null || componentName == null) {
            i3 = 1;
        } else {
            a2 = this.cRG.f(componentName);
            i3 = 2;
        }
        if (a2 == null) {
            i3 = 3;
            Bitmap obtain = aVar != null ? aVar.obtain() : null;
            if (obtain != null) {
                a2 = this.cRG.a(obtain, componentName);
                i3 = 4;
            }
        }
        bfn.d(TAG, "getThemeIcon  target#size=" + Arrays.toString(new int[]{i, i2}) + ", cn=" + componentName + ", icon#source flag=" + i3);
        if (i <= 0 || i2 <= 0 || a2 == null || (a2.getWidth() == i && a2.getHeight() == i2)) {
            return a2;
        }
        Bitmap a3 = bfd.a(a2, i, i2);
        bfd.F(a2);
        return a3;
    }

    @Override // def.beu
    public Bitmap a(@NonNull final Context context, @Nullable final ComponentName componentName, final Bitmap bitmap, int i, int i2) {
        return a(context, componentName, i, i2, new R() { // from class: def.-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM
            @Override // def.bfm.a
            public final Bitmap obtain() {
                Bitmap a2;
                a2 = bfm.this.a(bitmap, componentName, context);
                return a2;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Bitmap a(Bitmap bitmap, @Nullable ComponentName componentName, @NonNull Context context) {
        if (bitmap != null || componentName == null) {
            return bitmap;
        }
        Drawable b = b(context, componentName);
        if (b == null) {
            b = c(context, componentName);
        }
        return b != null ? bfd.v(b) : bitmap;
    }

    @Override // def.beu
    public Bitmap a(@NonNull Context context, @Nullable ComponentName componentName, Drawable drawable, int i, int i2) {
        return a(context, componentName, bfd.v(drawable), i, i2);
    }

    @Override // def.beu
    public Bitmap a(@NonNull Context context, @NonNull final bet betVar, final int i, int i2, int i3) {
        return a(context, betVar.getComponentName(), i2, i3, new R() { // from class: def.-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA
            @Override // def.bfm.a
            public final Bitmap obtain() {
                Bitmap a2;
                a2 = bfm.a(bet.this, i);
                return a2;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bitmap a(@NonNull bet betVar, int i) {
        return bfd.v(betVar.getBadgedIcon(i));
    }

    @Override // def.beu
    public Bitmap fL(@NonNull Context context) {
        if (this.cRG != null) {
            return this.cRG.nH(bfd.getDayOfMonth());
        }
        return null;
    }

    @Override // def.beu
    public Bitmap fM(@NonNull Context context) {
        if (this.cRG != null) {
            return this.cRG.atn();
        }
        return null;
    }

    @Override // def.beu
    public Bitmap D(@NonNull Context context, int i) {
        if (this.cRG != null) {
            return this.cRG.nG(i);
        }
        return null;
    }

    @Override // def.beu
    public Set<String> fN(@NonNull Context context) {
        int dayOfMonth;
        if (this.cRG == null || !this.cRG.atl() || this.cRH.isEmpty() || this.cRI == (dayOfMonth = bfd.getDayOfMonth())) {
            return null;
        }
        boolean z = false;
        for (String str : this.cRH) {
            if (!bfd.S(context, str)) {
                this.cRH.remove(str);
                z = true;
            }
        }
        if (z) {
            a(context, this.cRH);
        }
        this.cRI = dayOfMonth;
        F(context, dayOfMonth);
        return new HashSet(this.cRH);
    }

    private Drawable a(Context context, Resources resources, int i) {
        Drawable drawable;
        int launcherLargeIconDensity = ((ActivityManager) context.getSystemService("activity")).getLauncherLargeIconDensity();
        try {
            if (Build.VERSION.SDK_INT >= 15) {
                drawable = resources.getDrawableForDensity(i, launcherLargeIconDensity);
            } else {
                drawable = resources.getDrawable(i);
            }
            return drawable;
        } catch (Exception e) {
            bfn.e(TAG, "getFullResIcon iconId=" + i + " " + e.toString());
            return null;
        }
    }

    private Drawable b(Context context, ComponentName componentName) {
        ActivityInfo activityInfo;
        Resources resources;
        int iconResource;
        PackageManager packageManager = context.getPackageManager();
        if (componentName == null) {
            return null;
        }
        try {
            activityInfo = packageManager.getActivityInfo(componentName, 0);
        } catch (Exception e) {
            e = e;
            activityInfo = null;
        }
        try {
            resources = packageManager.getResourcesForApplication(activityInfo.applicationInfo);
        } catch (Exception e2) {
            e = e2;
            bfn.e(TAG, "getFullResIcon " + e.toString());
            resources = null;
            if (resources != null) {
            }
            return null;
        }
        if (resources != null || activityInfo == null || (iconResource = activityInfo.getIconResource()) == 0) {
            return null;
        }
        return a(context, resources, iconResource);
    }

    private Drawable c(Context context, ComponentName componentName) {
        PackageManager packageManager = context.getPackageManager();
        try {
            return packageManager.getApplicationInfo(componentName.getPackageName(), 0).loadIcon(packageManager);
        } catch (PackageManager.NameNotFoundException e) {
            bfn.e(TAG, "getFullResIconByApplicationInfo " + e.toString());
            return null;
        }
    }
}
