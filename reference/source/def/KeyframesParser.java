/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.co
 * 原始类名 : KeyframesParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/co.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/* compiled from: KeyframesParser.java */
/* loaded from: classes3.dex */
class KeyframesParser {
    private co() {
    }

    static <T> List<dp<T>> a(JsonReader jsonReader, com.airbnb.lottie.f fVar, float f, dg<T> dgVar) throws IOException {
        ArrayList arrayList = new ArrayList();
        if (jsonReader.peek() == JsonToken.STRING) {
            fVar.o("Lottie doesn't support expressions.");
            return arrayList;
        }
        jsonReader.beginObject();
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            char c = 65535;
            if (nextName.hashCode() == 107 && nextName.equals("k")) {
                c = 0;
            }
            if (c == 0) {
                if (jsonReader.peek() == JsonToken.BEGIN_ARRAY) {
                    jsonReader.beginArray();
                    if (jsonReader.peek() == JsonToken.NUMBER) {
                        arrayList.add(cn.a(jsonReader, fVar, f, dgVar, false));
                    } else {
                        while (jsonReader.hasNext()) {
                            arrayList.add(cn.a(jsonReader, fVar, f, dgVar, true));
                        }
                    }
                    jsonReader.endArray();
                } else {
                    arrayList.add(cn.a(jsonReader, fVar, f, dgVar, false));
                }
            } else {
                jsonReader.skipValue();
            }
        }
        jsonReader.endObject();
        f(arrayList);
        return arrayList;
    }

    public static void f(List<? extends Keyframe<?>> list) {
        int i;
        int size = list.size();
        int i2 = 0;
        while (true) {
            i = size - 1;
            if (i2 >= i) {
                break;
            }
            dp<?> dpVar = list.get(i2);
            i2++;
            dpVar.lq = Float.valueOf(list.get(i2).eO);
        }
        dp<?> dpVar2 = list.get(i);
        if (dpVar2.ln == 0) {
            list.remove(dpVar2);
        }
    }
}
