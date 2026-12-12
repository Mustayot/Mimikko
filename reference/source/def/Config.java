/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xg
 * 原始类名 : Config
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;

/* compiled from: Config.java */
/* loaded from: classes.dex */
class Config {
    public final File aPO;
    public final xz aPP;
    public final xx aPQ;
    public final yk aPR;
    public final yh aPS;

    xg(File file, xz xzVar, xx xxVar, yk ykVar, yh yhVar) {
        this.aPO = file;
        this.aPP = xzVar;
        this.aPQ = xxVar;
        this.aPR = ykVar;
        this.aPS = yhVar;
    }

    File bI(String str) {
        return new File(this.aPO, this.aPP.bT(str));
    }
}
