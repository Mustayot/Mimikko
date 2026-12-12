/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cw
 * 原始类名 : PolystarShapeParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.util.JsonReader;
import com.airbnb.lottie.model.content.PolystarShape;
import java.io.IOException;

/* compiled from: PolystarShapeParser.java */
/* loaded from: classes3.dex */
class PolystarShapeParser {
    private cw() {
    }

    static PolystarShape t(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        String str = null;
        PolystarShape.Type type = null;
        bj bjVar = null;
        bu<PointF, PointF> buVar = null;
        bj bjVar2 = null;
        bj bjVar3 = null;
        bj bjVar4 = null;
        bj bjVar5 = null;
        bj bjVar6 = null;
        while (jsonReader.hasNext()) {
            switch (jsonReader.nextName()) {
                case "nm":
                    str = jsonReader.nextString();
                    break;
                case "sy":
                    type = PolystarShape.Type.forValue(jsonReader.nextInt());
                    break;
                case "pt":
                    bjVar = ca.a(jsonReader, fVar, false);
                    break;
                case "p":
                    buVar = bx.b(jsonReader, fVar);
                    break;
                case "r":
                    bjVar2 = ca.a(jsonReader, fVar, false);
                    break;
                case "or":
                    bjVar4 = ca.f(jsonReader, fVar);
                    break;
                case "os":
                    bjVar6 = ca.a(jsonReader, fVar, false);
                    break;
                case "ir":
                    bjVar3 = ca.f(jsonReader, fVar);
                    break;
                case "is":
                    bjVar5 = ca.a(jsonReader, fVar, false);
                    break;
                default:
                    jsonReader.skipValue();
                    break;
            }
        }
        return new PolystarShape(str, type, bjVar, buVar, bjVar2, bjVar3, bjVar4, bjVar5, bjVar6);
    }
}
