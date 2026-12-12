/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmf
 * 原始类名 : UserVipInfoConverter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.user.beans.UserVipInfo;

/* compiled from: UserVipInfoConverter.java */
/* loaded from: classes3.dex */
public class UserVipInfoConverter implements DoubleSupplier.requery.d<UserVipInfo, String> {
    @Override // io.requery.d
    public Class<UserVipInfo> getMappedType() {
        return UserVipInfo.class;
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
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public String convertToPersisted(UserVipInfo userVipInfo) {
        if (userVipInfo != null) {
            return com.mimikko.common.utils.g.W(userVipInfo);
        }
        return null;
    }

    @Override // io.requery.d
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public UserVipInfo convertToMapped(Class<? extends UserVipInfo> cls, String str) {
        if (str == null) {
            return null;
        }
        try {
            return (UserVipInfo) com.mimikko.common.utils.g.e(str, cls);
        } catch (Exception unused) {
            return null;
        }
    }
}
