/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bz
 * 原始类名 : AnimatableTransformParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.util.JsonReader;
import android.util.JsonToken;
import android.util.Log;
import java.io.IOException;

/* compiled from: AnimatableTransformParser.java */
/* loaded from: classes3.dex */
public class AnimatableTransformParser {
    private bz() {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static bt e(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        char c;
        boolean z = jsonReader.peek() == JsonToken.BEGIN_OBJECT;
        if (z) {
            jsonReader.beginObject();
        }
        bm bmVar = null;
        bo boVar = null;
        bl blVar = null;
        bu<PointF, PointF> buVar = null;
        bj bjVar = null;
        bj bjVar2 = null;
        bj bjVar3 = null;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            switch (nextName.hashCode()) {
                case 97:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.al)) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case 111:
                    if (nextName.equals("o")) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                case 112:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.ao)) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case 114:
                    if (nextName.equals("r")) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 115:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.ap)) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case 3242:
                    if (nextName.equals("eo")) {
                        c = 7;
                        break;
                    }
                    c = 65535;
                    break;
                case 3656:
                    if (nextName.equals("rz")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case 3676:
                    if (nextName.equals("so")) {
                        c = 6;
                        break;
                    }
                    c = 65535;
                    break;
                default:
                    c = 65535;
                    break;
            }
            switch (c) {
                case 0:
                    jsonReader.beginObject();
                    while (jsonReader.hasNext()) {
                        if (jsonReader.nextName().equals("k")) {
                            bmVar = bx.a(jsonReader, fVar);
                        } else {
                            jsonReader.skipValue();
                        }
                    }
                    jsonReader.endObject();
                    continue;
                case 1:
                    buVar = bx.b(jsonReader, fVar);
                    continue;
                case 2:
                    boVar = ca.i(jsonReader, fVar);
                    continue;
                case 3:
                    fVar.o("Lottie doesn't support 3D layers.");
                    break;
                case 4:
                    break;
                case 5:
                    blVar = ca.g(jsonReader, fVar);
                    continue;
                case 6:
                    bjVar2 = ca.a(jsonReader, fVar, false);
                    continue;
                case 7:
                    bjVar3 = ca.a(jsonReader, fVar, false);
                    continue;
                default:
                    jsonReader.skipValue();
                    continue;
            }
            bjVar = ca.a(jsonReader, fVar, false);
        }
        if (z) {
            jsonReader.endObject();
        }
        if (bmVar == null) {
            Log.w(com.airbnb.lottie.e.TAG, "Layer has no transform property. You may be using an unsupported layer type such as a camera.");
            bmVar = new AnimatablePathValue();
        }
        bm bmVar2 = bmVar;
        if (boVar == null) {
            boVar = new AnimatableScaleValue(new ScaleXY(1.0f, 1.0f));
        }
        bo boVar2 = boVar;
        if (blVar == null) {
            blVar = new AnimatableIntegerValue();
        }
        return new AnimatableTransform(bmVar2, buVar, boVar2, bjVar, blVar, bjVar2, bjVar3);
    }
}
