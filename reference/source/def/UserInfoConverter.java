/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bme
 * 原始类名 : UserInfoConverter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bme.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.user.beans.UserInformation;

/* compiled from: UserInfoConverter.java */
/* loaded from: classes3.dex */
public class UserInfoConverter implements DoubleSupplier.requery.d<UserInformation, String> {
    @Override // io.requery.d
    public Class<UserInformation> getMappedType() {
        return UserInformation.class;
    }

    @Override // io.requery.d
    public Class<String> getPersistedType() {
        return String.class;
    }

    @Override // io.requery.d
    public Integer getPersistedSize() {
        return 0;
    }

    @Override // io.requery.d
    /* renamed from: h, reason: merged with bridge method [inline-methods] */
    public String convertToPersisted(UserInformation userInformation) {
        return com.mimikko.common.utils.g.W(userInformation);
    }

    @Override // io.requery.d
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public UserInformation convertToMapped(Class<? extends UserInformation> cls, String str) {
        try {
            return (UserInformation) com.mimikko.common.utils.g.e(str, cls);
        } catch (com.google.gson.u e) {
            e.printStackTrace();
            return null;
        }
    }
}
