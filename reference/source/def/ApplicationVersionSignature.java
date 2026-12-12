/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rk
 * 原始类名 : ApplicationVersionSignature
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* compiled from: ApplicationVersionSignature.java */
/* loaded from: classes.dex */
public final class ApplicationVersionSignature {
    private static final String TAG = "AppVersionSignature";
    private static final ConcurrentMap<String, com.bumptech.glide.load.d> aJz = new ConcurrentHashMap();

    @NonNull
    public static com.bumptech.glide.load.d bl(@NonNull Context context) {
        String packageName = context.getPackageName();
        com.bumptech.glide.load.d dVar = aJz.get(packageName);
        if (dVar != null) {
            return dVar;
        }
        com.bumptech.glide.load.d bm = bm(context);
        com.bumptech.glide.load.d putIfAbsent = aJz.putIfAbsent(packageName, bm);
        return putIfAbsent == null ? bm : putIfAbsent;
    }

    @VisibleForTesting
    static void reset() {
        aJz.clear();
    }

    @NonNull
    private static com.bumptech.glide.load.d bm(@NonNull Context context) {
        return new ObjectKey(c(G(context)));
    }

    @NonNull
    private static String c(@Nullable PackageInfo packageInfo) {
        if (packageInfo != null) {
            return String.valueOf(packageInfo.versionCode);
        }
        return UUID.randomUUID().toString();
    }

    @Nullable
    private static PackageInfo G(@NonNull Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
        } catch (PackageManager.NameNotFoundException e) {
            Log.e(TAG, "Cannot resolve info for" + context.getPackageName(), e);
            return null;
        }
    }

    private rk() {
    }
}
