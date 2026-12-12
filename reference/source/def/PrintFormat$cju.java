/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cju
 * 原始类名 : PrintFormat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cju.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: PrintFormat.java */
/* loaded from: classes3.dex */
class PrintFormat {

    @cjq("RegExp")
    private static final String TEXT = "[^%]|%%";

    @cjq("RegExp")
    private static final String WIDTH = "(?:\\d+)?";

    @cjq("RegExp")
    private static final String eeH = "(?:\\d+\\$)?";

    @cjq("RegExp")
    private static final String eeI = "(?:[-#+ 0,(<]*)?";

    @cjq("RegExp")
    private static final String eeJ = "(?:\\.\\d+)?";

    @cjq("RegExp")
    private static final String eeK = "(?:[tT])?(?:[a-zA-Z%])";

    @cjq("RegExp")
    static final String eeL = "(?:[^%]|%%|(?:%(?:\\d+\\$)?(?:[-#+ 0,(<]*)?(?:\\d+)?(?:\\.\\d+)?(?:[tT])?(?:[a-zA-Z%])))*";

    cju() {
    }
}
