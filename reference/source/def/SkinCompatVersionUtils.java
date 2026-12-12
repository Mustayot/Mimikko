/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmm
 * 原始类名 : SkinCompatVersionUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import java.lang.reflect.Method;

/* compiled from: SkinCompatVersionUtils.java */
/* loaded from: classes3.dex */
public final class SkinCompatVersionUtils {
    private static final String TAG = "SkinCompatUtils";
    private static Class<?> ehK;
    private static Method ehL;
    private static Method ehM;
    private static Class<?> ehN;
    private static Method ehO;
    private static Method ehP;

    static {
        try {
            ehN = Class.forName("android.support.v4.graphics.drawable.WrappedDrawable");
        } catch (ClassNotFoundException unused) {
            if (cmq.DEBUG) {
                cmq.i(TAG, "hasWrappedDrawable = false");
            }
        }
        try {
            ehK = Class.forName("android.support.v4.graphics.drawable.DrawableWrapper");
        } catch (ClassNotFoundException unused2) {
            if (cmq.DEBUG) {
                cmq.i(TAG, "hasDrawableWrapper = false");
            }
        }
    }

    public static boolean bck() {
        return ehN != null;
    }

    public static boolean J(Drawable drawable) {
        return ehN != null && ehN.isAssignableFrom(drawable.getClass());
    }

    public static Drawable K(Drawable drawable) {
        if (ehN != null) {
            if (ehO == null) {
                try {
                    ehO = ehN.getDeclaredMethod("getWrappedDrawable", new Class[0]);
                    ehO.setAccessible(true);
                } catch (Exception unused) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "getV4WrappedDrawableWrappedDrawable No Such Method");
                    }
                }
            }
            if (ehO != null) {
                try {
                    return (Drawable) ehO.invoke(drawable, new Object[0]);
                } catch (Exception e) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "getV4WrappedDrawableWrappedDrawable invoke error: " + e);
                    }
                }
            }
        }
        return drawable;
    }

    public static void c(Drawable drawable, Drawable drawable2) {
        if (ehN != null) {
            if (ehP == null) {
                try {
                    ehP = ehN.getDeclaredMethod("setWrappedDrawable", Drawable.class);
                    ehP.setAccessible(true);
                } catch (Exception unused) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "setV4WrappedDrawableWrappedDrawable No Such Method");
                    }
                }
            }
            if (ehP != null) {
                try {
                    ehP.invoke(drawable, drawable2);
                } catch (Exception e) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "setV4WrappedDrawableWrappedDrawable invoke error: " + e);
                    }
                }
            }
        }
    }

    public static boolean bcl() {
        return ehK != null;
    }

    public static boolean L(Drawable drawable) {
        return ehK != null && ehK.isAssignableFrom(drawable.getClass());
    }

    public static Drawable M(Drawable drawable) {
        if (ehK != null) {
            if (ehL == null) {
                try {
                    ehL = ehK.getDeclaredMethod("getWrappedDrawable", new Class[0]);
                    ehL.setAccessible(true);
                } catch (Exception unused) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "getV4DrawableWrapperWrappedDrawable No Such Method");
                    }
                }
            }
            if (ehL != null) {
                try {
                    return (Drawable) ehL.invoke(drawable, new Object[0]);
                } catch (Exception e) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "getV4DrawableWrapperWrappedDrawable invoke error: " + e);
                    }
                }
            }
        }
        return drawable;
    }

    public static void d(Drawable drawable, Drawable drawable2) {
        if (ehK != null) {
            if (ehM == null) {
                try {
                    ehM = ehK.getDeclaredMethod("setWrappedDrawable", Drawable.class);
                    ehM.setAccessible(true);
                } catch (Exception unused) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "setV4DrawableWrapperWrappedDrawable No Such Method");
                    }
                }
            }
            if (ehM != null) {
                try {
                    ehM.invoke(drawable, drawable2);
                } catch (Exception e) {
                    if (cmq.DEBUG) {
                        cmq.i(TAG, "setV4DrawableWrapperWrappedDrawable invoke error: " + e);
                    }
                }
            }
        }
    }
}
