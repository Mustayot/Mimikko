/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gs
 * 原始类名 : BadgeInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import java.util.ArrayList;
import java.util.List;

/* compiled from: BadgeInfo.java */
/* loaded from: classes3.dex */
public class BadgeInfo {
    public static final int Rz = 999;
    private com.android.launcher3.util.u RA;
    private List<com.android.launcher3.notification.c> RB = new ArrayList();
    private int RC;
    private com.android.launcher3.notification.b RD;
    private Shader RE;

    public gs(com.android.launcher3.util.u uVar) {
        this.RA = uVar;
    }

    public boolean a(com.android.launcher3.notification.c cVar) {
        int indexOf = this.RB.indexOf(cVar);
        com.android.launcher3.notification.c cVar2 = indexOf == -1 ? null : this.RB.get(indexOf);
        if (cVar2 != null) {
            if (cVar2.count == cVar.count) {
                return false;
            }
            this.RC -= cVar2.count;
            this.RC += cVar.count;
            cVar2.count = cVar.count;
            return true;
        }
        boolean add = this.RB.add(cVar);
        if (add) {
            this.RC += cVar.count;
        }
        return add;
    }

    public boolean b(com.android.launcher3.notification.c cVar) {
        boolean remove = this.RB.remove(cVar);
        if (remove) {
            this.RC -= cVar.count;
        }
        return remove;
    }

    public List<com.android.launcher3.notification.c> oG() {
        return this.RB;
    }

    public int oH() {
        return Math.min(this.RC, Rz);
    }

    public void a(@Nullable com.android.launcher3.notification.b bVar) {
        this.RD = bVar;
        this.RE = null;
    }

    public boolean oI() {
        return this.RD != null;
    }

    @Nullable
    public Shader a(Context context, int i, int i2, int i3) {
        if (this.RD == null) {
            return null;
        }
        if (this.RE == null) {
            Drawable newDrawable = this.RD.g(context, i).getConstantState().newDrawable();
            int i4 = i2 - (i3 * 2);
            newDrawable.setBounds(0, 0, i4, i4);
            Bitmap createBitmap = Bitmap.createBitmap(i2, i2, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            float f = i3;
            canvas.translate(f, f);
            newDrawable.draw(canvas);
            this.RE = new BitmapShader(createBitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        }
        return this.RE;
    }

    public boolean oJ() {
        return this.RD != null && this.RD.oJ();
    }

    public boolean a(gs gsVar) {
        return this.RA.equals(gsVar.RA) && (oH() != gsVar.oH() || oI());
    }
}
