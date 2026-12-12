/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avk
 * 原始类名 : ToastWindowInvoke
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.View;
import android.view.WindowManager;
import android.widget.Toast;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* compiled from: ToastWindowInvoke.java */
/* loaded from: classes3.dex */
public class ToastWindowInvoke {
    private Toast bUj;
    private Field bUl;
    private Method bUm;
    private Method bUn;
    private Object obj;

    private avk(Context context, View view, int i) {
        this.bUj = new Toast(context);
        this.bUj.setView(view);
        this.bUj.setDuration(1);
        this.bUj.setGravity(55, 0, 0);
        prepare();
    }

    public static avk a(Context context, View view, int i) {
        return new ToastWindowInvoke(context, view, i);
    }

    private void prepare() {
        try {
            this.bUl = this.bUj.getClass().getDeclaredField("mTN");
            this.bUl.setAccessible(true);
            this.obj = this.bUl.get(this.bUj);
            try {
                Field declaredField = this.obj.getClass().getDeclaredField("mNextView");
                declaredField.setAccessible(true);
                declaredField.set(this.obj, this.bUj.getView());
                Field declaredField2 = this.obj.getClass().getDeclaredField("mParams");
                declaredField2.setAccessible(true);
                WindowManager.LayoutParams layoutParams = (WindowManager.LayoutParams) declaredField2.get(this.obj);
                layoutParams.format = 1;
                layoutParams.flags = 1336;
                layoutParams.windowAnimations = 2131034149;
                this.bUm = this.obj.getClass().getDeclaredMethod("show", new Class[0]);
                this.bUn = this.obj.getClass().getDeclaredMethod("hide", new Class[0]);
            } catch (NoSuchFieldException e) {
                e.printStackTrace();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private void show() {
        try {
            this.bUm.invoke(this.obj, new Object[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void aaB() {
        try {
            this.bUn.invoke(this.obj, new Object[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void aaC() {
        show();
    }

    public void aaD() {
        aaB();
    }
}
