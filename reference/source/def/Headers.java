/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nx
 * 原始类名 : Headers
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.LazyHeaders;
import java.util.Collections;
import java.util.Map;

/* compiled from: Headers.java */
/* loaded from: classes.dex */
public interface Headers {

    @Deprecated
    public static final nx aDC = new Headers() { // from class: def.nx.1
        @Override // def.nx
        public Map<String, String> getHeaders() {
            return Collections.emptyMap();
        }
    };
    public static final nx aDD = new LazyHeaders.a().yV();

    Map<String, String> getHeaders();
}
