/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bll
 * 原始类名 : RollRewardModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bll.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: RollRewardModel.java */
/* loaded from: classes3.dex */
public class RollRewardModel {

    @zt(aub.bOS)
    public String cover;

    @zt("description")
    public String description;

    @zt("id")
    public String id;

    @zt("message")
    public String message;

    @zt("success")
    public boolean success;

    public String toString() {
        return "RollRewardModel{id='" + this.id + "', success=" + this.success + ", cover='" + this.cover + "', description='" + this.description + "', message='" + this.message + "'}";
    }
}
