/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ko
 * 原始类名 : Compose
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ko.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.Closeable;

/* compiled from: Compose.java */
/* loaded from: classes3.dex */
public final class Compose {
    private ko() {
    }

    public static Runnable a(final Runnable runnable, final Runnable runnable2) {
        return new Runnable() { // from class: def.ko.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    runnable.run();
                    runnable2.run();
                } catch (Throwable th) {
                    try {
                        runnable2.run();
                    } catch (Throwable unused) {
                    }
                    if (th instanceof RuntimeException) {
                        throw ((RuntimeException) th);
                    }
                    throw ((Error) th);
                }
            }
        };
    }

    public static Runnable a(final Closeable closeable, final Closeable closeable2) {
        return new Runnable() { // from class: def.ko.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    closeable.close();
                    try {
                        closeable2.close();
                    } catch (Throwable th) {
                        if (th instanceof RuntimeException) {
                            throw ((RuntimeException) th);
                        }
                        if (th instanceof Error) {
                            throw ((Error) th);
                        }
                        throw new RuntimeException(th);
                    }
                } catch (Throwable th2) {
                    try {
                        closeable2.close();
                    } catch (Throwable unused) {
                    }
                    if (th2 instanceof RuntimeException) {
                        throw ((RuntimeException) th2);
                    }
                    throw ((Error) th2);
                }
            }
        };
    }
}
