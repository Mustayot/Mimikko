/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ct
 * 原始类名 : PathKeyframeParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ct.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;

/* compiled from: PathKeyframeParser.java */
/* loaded from: classes3.dex */
class PathKeyframeParser {
    private ct() {
    }

    static am s(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new PathKeyframe(fVar, cn.a(jsonReader, fVar, dn.eb(), cu.kV, jsonReader.peek() == JsonToken.BEGIN_OBJECT));
    }
}
