/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfq
 * 原始类名 : Analytics
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: Analytics.java */
/* loaded from: classes3.dex */
public class Analytics implements IAnalytics {
    public static final int cRK = 1;
    public static final int cRL = 2;
    public static final int cRM = 4;
    private static final bfq cRN = new Analytics();
    private boolean bRp = true;
    private bfs cRO;
    private String cRP;

    public static bfq atz() {
        return cRN;
    }

    public void a(bfs bfsVar) {
        this.cRO = bfsVar;
    }

    public boolean isDebug() {
        return this.bRp;
    }

    public void setDebug(boolean z) {
        this.bRp = z;
    }

    public String atA() {
        return this.cRP;
    }

    public void hY(String str) {
        this.cRP = str;
    }

    @Override // def.bfs
    public String getChannel(@NonNull Context context) {
        if (this.cRO != null) {
            return this.cRO.getChannel(context);
        }
        return null;
    }

    @Override // def.bfs
    public void onResume(@NonNull Context context) {
        if (this.cRO == null || isDebug()) {
            return;
        }
        this.cRO.onResume(context);
    }

    @Override // def.bfs
    public void onPause(@NonNull Context context) {
        if (this.cRO == null || isDebug()) {
            return;
        }
        this.cRO.onPause(context);
    }

    @Override // def.bfs
    public void jL(int i) {
        if (this.cRO != null) {
            this.cRO.jL(i);
        }
    }

    @Override // def.bfs
    public void a(@Nullable bft bftVar) {
        if (this.cRO != null) {
            this.cRO.a(bftVar);
        }
    }

    @Override // def.bfs
    public void a(@NonNull bfr bfrVar) {
        if (this.cRO != null) {
            this.cRO.a(bfrVar);
        }
    }

    @Override // def.bfs
    public void b(@NonNull bfr bfrVar) {
        if (this.cRO != null) {
            this.cRO.b(bfrVar);
        }
    }
}
