/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blv
 * 原始类名 : OAuthUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.user.enums.AuthType;
import com.umeng.socialize.bean.SHARE_MEDIA;

/* compiled from: OAuthUtils.java */
/* loaded from: classes3.dex */
public class OAuthUtils {
    public static AuthType e(SHARE_MEDIA share_media) {
        switch (share_media) {
            case QQ:
                return AuthType.QQ;
            case WEIXIN:
                return AuthType.WEIXIN;
            default:
                return null;
        }
    }

    public static SHARE_MEDIA a(AuthType authType) {
        switch (authType) {
            case QQ:
                return SHARE_MEDIA.QQ;
            case WEIXIN:
                return SHARE_MEDIA.WEIXIN;
            default:
                return null;
        }
    }
}
