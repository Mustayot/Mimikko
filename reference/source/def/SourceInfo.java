/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xv
 * 原始类名 : SourceInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: SourceInfo.java */
/* loaded from: classes.dex */
public class SourceInfo {
    public final long aQP;
    public final String aQQ;
    public final String url;

    public xv(String str, long j, String str2) {
        this.url = str;
        this.aQP = j;
        this.aQQ = str2;
    }

    public String toString() {
        return "SourceInfo{url='" + this.url + "', length=" + this.aQP + ", mime='" + this.aQQ + "'}";
    }
}
