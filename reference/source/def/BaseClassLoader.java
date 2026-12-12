/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqd
 * 原始类名 : BaseClassLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import dalvik.system.DexFile;
import java.util.HashMap;
import java.util.Map;

/* compiled from: BaseClassLoader.java */
/* loaded from: classes3.dex */
abstract class BaseClassLoader extends ClassLoader {
    protected final Context a;
    protected final Map<String, Class<?>> b;
    protected DexFile bCH;
    protected ast bCI;
    volatile boolean d;
    protected String f;

    public aqd(Context context, ast astVar) {
        super(context.getClassLoader());
        this.b = new HashMap();
        this.bCH = null;
        this.d = true;
        this.a = context;
        this.bCI = astVar;
    }

    public final boolean a() {
        return this.bCH != null;
    }

    protected final void b() {
        try {
            synchronized (this.b) {
                this.b.clear();
            }
            if (this.bCH != null) {
                this.bCH.close();
            }
        } catch (Throwable th) {
            atb.b(th, "BaseClassLoader", "releaseDexFile()");
        }
    }
}
