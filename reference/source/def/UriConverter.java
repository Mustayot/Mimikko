/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.box
 * 原始类名 : UriConverter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/box.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.net.Uri;

/* compiled from: UriConverter.java */
/* loaded from: classes3.dex */
public class UriConverter implements DoubleSupplier.requery.d<Uri, String> {
    @Override // io.requery.d
    public Integer getPersistedSize() {
        return null;
    }

    @Override // io.requery.d
    public Class<Uri> getMappedType() {
        return Uri.class;
    }

    @Override // io.requery.d
    public Class<String> getPersistedType() {
        return String.class;
    }

    @Override // io.requery.d
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public String convertToPersisted(Uri uri) {
        if (uri == null) {
            return null;
        }
        return uri.toString();
    }

    @Override // io.requery.d
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public Uri convertToMapped(Class<? extends Uri> cls, String str) {
        if (str == null) {
            return null;
        }
        return Uri.parse(str);
    }
}
