/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blh
 * 原始类名 : FeedbackCommentModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: FeedbackCommentModel.java */
/* loaded from: classes3.dex */
public class FeedbackCommentModel implements com.mimikko.user.function.feedback.detail.a {

    @zt("body")
    public String content;

    @zt("createTime")
    public long createTime;

    @zt("isUser")
    public boolean dnA;

    @zt("attachment")
    public List<String> dnB;
    public CharSequence dnC;
    public String dnD;

    @zt("id")
    public int id;

    @zt("updateTime")
    public long updateTime;
    public String userName;
}
