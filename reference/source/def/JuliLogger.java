/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aha
 * 原始类名 : JuliLogger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aha.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.logging.Level;
import java.util.logging.Logger;

/* compiled from: JuliLogger.java */
/* loaded from: classes3.dex */
public class JuliLogger extends Logger {
    Logger logger;

    public aha(String str) {
        this.logger = Logger.getLogger(str);
    }

    @Override // def.ahc
    public void logDebug(String str) {
        this.logger.log(Level.FINE, str);
    }

    @Override // def.ahc
    public void logWarn(String str) {
        this.logger.log(Level.WARNING, str);
    }

    @Override // def.ahc
    public void logError(String str) {
        this.logger.log(Level.SEVERE, str);
    }
}
