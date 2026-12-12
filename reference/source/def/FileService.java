/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mc
 * 原始类名 : FileService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;

/* compiled from: FileService.java */
/* loaded from: classes.dex */
class FileService {
    mc() {
    }

    public boolean exists(File file) {
        return file.exists();
    }

    public long j(File file) {
        return file.length();
    }

    public File aT(String str) {
        return new File(str);
    }
}
