/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cx
 * 原始类名 : RectangleShapeParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.util.JsonReader;
import java.io.IOException;

/* compiled from: RectangleShapeParser.java */
/* loaded from: classes3.dex */
class RectangleShapeParser {
    private cx() {
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    static com.airbnb.lottie.model.content.f u(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        String str = null;
        bu<PointF, PointF> buVar = null;
        bn bnVar = null;
        bj bjVar = null;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            char c = 65535;
            int hashCode = nextName.hashCode();
            if (hashCode != 112) {
                if (hashCode != 3519) {
                    switch (hashCode) {
                        case 114:
                            if (nextName.equals("r")) {
                                c = 3;
                                break;
                            }
                            break;
                        case 115:
                            if (nextName.equals(com.umeng.commonsdk.proguard.g.ap)) {
                                c = 2;
                                break;
                            }
                            break;
                    }
                } else if (nextName.equals("nm")) {
                    c = 0;
                }
            } else if (nextName.equals(com.umeng.commonsdk.proguard.g.ao)) {
                c = 1;
            }
            switch (c) {
                case 0:
                    str = jsonReader.nextString();
                    break;
                case 1:
                    buVar = bx.b(jsonReader, fVar);
                    break;
                case 2:
                    bnVar = ca.h(jsonReader, fVar);
                    break;
                case 3:
                    bjVar = ca.f(jsonReader, fVar);
                    break;
                default:
                    jsonReader.skipValue();
                    break;
            }
        }
        return new com.airbnb.lottie.model.content.f(str, buVar, bnVar, bjVar);
    }
}
