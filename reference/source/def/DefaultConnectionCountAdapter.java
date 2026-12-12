/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anu
 * 原始类名 : DefaultConnectionCountAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.FileDownloadHelper;

/* compiled from: DefaultConnectionCountAdapter.java */
/* loaded from: classes3.dex */
public class DefaultConnectionCountAdapter implements FileDownloadHelper.a {
    private static final long bwU = 1048576;
    private static final long bwV = 5242880;
    private static final long bwW = 52428800;
    private static final long bwX = 104857600;

    @Override // def.apb.a
    public int a(int i, String str, String str2, long j) {
        if (j < 1048576) {
            return 1;
        }
        if (j < bwV) {
            return 2;
        }
        if (j < bwW) {
            return 3;
        }
        return j < bwX ? 4 : 5;
    }
}
