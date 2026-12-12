/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blj
 * 原始类名 : FeedbackDetailWrapModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.app.NotificationCompat;
import java.util.List;

/* compiled from: FeedbackDetailWrapModel.java */
/* loaded from: classes3.dex */
public class FeedbackDetailWrapModel {

    @zt("content")
    public String content;

    @zt("createTime")
    public long createTime;

    @zt("attachment")
    public List<String> dnB;

    @zt("issueIid")
    public int dnE;

    @zt("phoneNumber")
    public String dnM;

    @zt("qqNumber")
    public String dnN;

    @zt("issueLabels")
    public List<String> dnO;

    @zt(NotificationCompat.CATEGORY_EMAIL)
    public String email;

    @zt("issueState")
    public String state;

    @zt("issueTitle")
    public String title;

    @zt("updateTime")
    public long updateTime;

    @zt("userId")
    public String userId;
}
