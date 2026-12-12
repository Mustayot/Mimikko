package skin.support.constraint;

import android.content.Context;
import def.clo;
import def.cls;

/* compiled from: SkinConstraintManager.java */
/* loaded from: classes2.dex */
public class c {
    private static volatile c egD;

    public static c hT(Context context) {
        if (egD == null) {
            synchronized (c.class) {
                if (egD == null) {
                    egD = new c(context);
                }
            }
        }
        return egD;
    }

    public static c bbr() {
        return egD;
    }

    private c(Context context) {
        clo.hN(context).a(new cls());
    }
}
