/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ato
 * 原始类名 : ARouterAction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ato.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.support.annotation.NonNull;

/* compiled from: ARouterAction.java */
/* loaded from: classes3.dex */
public class ARouterAction implements IAction {
    @Override // def.atq
    public void b(Application application) {
        ga.b(application);
    }

    @Override // def.atq
    public void fi() {
        ga.fi();
    }

    @Override // def.atq
    public void fg() {
        ga.fg();
    }

    @Override // def.atq
    public void e(@NonNull att attVar) {
        fb R;
        Context context = attVar.mContext;
        fi a = attVar.bKr != null ? a(attVar.bKr) : null;
        if (attVar.mUri != null) {
            R = ga.ff().d(attVar.mUri);
        } else {
            R = ga.ff().R(attVar.mPath);
        }
        R.m(attVar.mTag).c(attVar.mBundle).z(attVar.mFlags).a(attVar.bKs).e(attVar.mEnterAnim, attVar.bKt);
        if (context instanceof Activity) {
            R.a((Activity) context, attVar.mRequestCode, a);
        } else {
            R.a(context, a);
        }
    }

    @Override // def.atq
    public void inject(@NonNull Object obj) {
        ga.ff().inject(obj);
    }

    private fi a(final ats atsVar) {
        return new NavigationCallback() { // from class: def.ato.1
            @Override // def.fi
            public void c(fb fbVar) {
                atsVar.a(ato.this.g(fbVar));
            }

            @Override // def.fi
            public void d(fb fbVar) {
                atsVar.b(ato.this.g(fbVar));
            }

            @Override // def.fi
            public void e(fb fbVar) {
                atsVar.c(ato.this.g(fbVar));
            }

            @Override // def.fi
            public void f(fb fbVar) {
                atsVar.d(ato.this.g(fbVar));
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public att g(@NonNull fb fbVar) {
        att attVar = new PostIntent(fbVar.getPath());
        attVar.mBundle = fbVar.getExtras();
        attVar.mFlags = fbVar.getFlags();
        return attVar;
    }
}
