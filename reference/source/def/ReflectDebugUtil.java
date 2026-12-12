/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.baz
 * 原始类名 : ReflectDebugUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/baz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import dalvik.system.DexClassLoader;
import java.io.File;

/* compiled from: ReflectDebugUtil.java */
/* loaded from: classes3.dex */
public class ReflectDebugUtil {
    public static final String bMh = "com.mimikko.mimikkoui.debug";
    public static final String bMi = "com.mimikko.mimikkoui.debug.reflection.StethoReflection";

    public static void cs(Context context) {
        try {
            Context createPackageContext = context.createPackageContext("com.mimikko.mimikkoui.debug", 3);
            String str = context.getFilesDir() + File.separator + "debug";
            if (!new File(str).exists()) {
                new File(str).mkdirs();
            }
            Class loadClass = new DexClassLoader(createPackageContext.getApplicationInfo().sourceDir, str, context.getApplicationInfo().nativeLibraryDir, context.getClassLoader()).loadClass("com.mimikko.mimikkoui.debug.reflection.StethoReflection");
            loadClass.getMethod("initStetho", Context.class).invoke(loadClass.newInstance(), context);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
