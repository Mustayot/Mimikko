/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.by
 * 原始类名 : AnimatableTextPropertiesParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/by.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.JsonReader;
import java.io.IOException;

/* compiled from: AnimatableTextPropertiesParser.java */
/* loaded from: classes3.dex */
public class AnimatableTextPropertiesParser {
    private by() {
    }

    public static bs c(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        jsonReader.beginObject();
        bs bsVar = null;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            char c = 65535;
            if (nextName.hashCode() == 97 && nextName.equals(com.umeng.commonsdk.proguard.g.al)) {
                c = 0;
            }
            if (c == 0) {
                bsVar = d(jsonReader, fVar);
            } else {
                jsonReader.skipValue();
            }
        }
        jsonReader.endObject();
        return bsVar == null ? new AnimatableTextProperties(null, null, null, null) : bsVar;
    }

    private static bs d(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        jsonReader.beginObject();
        bi biVar = null;
        bi biVar2 = null;
        bj bjVar = null;
        bj bjVar2 = null;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            char c = 65535;
            int hashCode = nextName.hashCode();
            if (hashCode != 116) {
                if (hashCode != 3261) {
                    if (hashCode != 3664) {
                        if (hashCode == 3684 && nextName.equals("sw")) {
                            c = 2;
                        }
                    } else if (nextName.equals("sc")) {
                        c = 1;
                    }
                } else if (nextName.equals("fc")) {
                    c = 0;
                }
            } else if (nextName.equals("t")) {
                c = 3;
            }
            switch (c) {
                case 0:
                    biVar = ca.l(jsonReader, fVar);
                    break;
                case 1:
                    biVar2 = ca.l(jsonReader, fVar);
                    break;
                case 2:
                    bjVar = ca.f(jsonReader, fVar);
                    break;
                case 3:
                    bjVar2 = ca.f(jsonReader, fVar);
                    break;
                default:
                    jsonReader.skipValue();
                    break;
            }
        }
        jsonReader.endObject();
        return new AnimatableTextProperties(biVar, biVar2, bjVar, bjVar2);
    }
}
