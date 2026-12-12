/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aot
 * 原始类名 : BaseNotificationItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aot.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.NotificationManager;

/* compiled from: BaseNotificationItem.java */
/* loaded from: classes3.dex */
public abstract class BaseNotificationItem {
    private int bAw;
    private NotificationManager bAy;
    private String desc;
    private int id;
    private String title;
    private int total;
    private int status = 0;
    private int bAx = 0;

    public abstract void b(boolean z, int i, boolean z2);

    public aot(int i, String str, String str2) {
        this.id = i;
        this.title = str;
        this.desc = str2;
    }

    public void show(boolean z) {
        b(UU(), getStatus(), z);
    }

    public void update(int i, int i2) {
        this.bAw = i;
        this.total = i2;
        show(true);
    }

    public void iJ(int i) {
        this.status = i;
    }

    public void cancel() {
        UR().cancel(this.id);
    }

    protected NotificationManager UR() {
        if (this.bAy == null) {
            this.bAy = (NotificationManager) apb.getAppContext().getSystemService("notification");
        }
        return this.bAy;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public int US() {
        return this.bAw;
    }

    public void iK(int i) {
        this.bAw = i;
    }

    public int getTotal() {
        return this.total;
    }

    public void setTotal(int i) {
        this.total = i;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String getDesc() {
        return this.desc;
    }

    public void setDesc(String str) {
        this.desc = str;
    }

    public int getStatus() {
        this.bAx = this.status;
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public int UT() {
        return this.bAx;
    }

    public boolean UU() {
        return this.bAx != this.status;
    }
}
