/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bli
 * 原始类名 : FeedbackDetailModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bli.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FeedbackDetailModel.java */
/* loaded from: classes3.dex */
public class FeedbackDetailModel implements com.mimikko.user.function.feedback.detail.a {
    public String content;
    public int dnE;
    public int dnF;
    public String dnG;
    public String dnH;
    public String dnI;
    public String dnJ;
    public CharSequence dnK;
    public String dnL;
    public int id;
    public String title;

    public String toString() {
        return "FeedbackDetailModel{id=" + this.id + ", issueId=" + this.dnE + ", feedbackId=" + this.dnF + ", title='" + this.title + "', content='" + this.content + "', contacts='" + this.dnG + "', feedbackType='" + this.dnH + "', phoneType='" + this.dnI + "', feedbackModule='" + this.dnJ + "', attachment=" + ((Object) this.dnK) + ", dataTime='" + this.dnL + "'}";
    }
}
