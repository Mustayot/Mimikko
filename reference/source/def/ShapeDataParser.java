/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.da
 * 原始类名 : ShapeDataParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/da.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: ShapeDataParser.java */
/* loaded from: classes3.dex */
public class ShapeDataParser implements ValueParser<com.airbnb.lottie.model.content.h> {
    public static final da kY = new ShapeDataParser();

    private da() {
    }

    @Override // def.dg
    /* renamed from: m, reason: merged with bridge method [inline-methods] */
    public com.airbnb.lottie.model.content.h b(JsonReader jsonReader, float f) throws IOException {
        char c;
        if (jsonReader.peek() == JsonToken.BEGIN_ARRAY) {
            jsonReader.beginArray();
        }
        jsonReader.beginObject();
        List<PointF> list = null;
        List<PointF> list2 = null;
        List<PointF> list3 = null;
        boolean z = false;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            int hashCode = nextName.hashCode();
            if (hashCode == 99) {
                if (nextName.equals("c")) {
                    c = 0;
                }
                c = 65535;
            } else if (hashCode == 105) {
                if (nextName.equals(com.umeng.commonsdk.proguard.g.aq)) {
                    c = 2;
                }
                c = 65535;
            } else if (hashCode != 111) {
                if (hashCode == 118 && nextName.equals("v")) {
                    c = 1;
                }
                c = 65535;
            } else {
                if (nextName.equals("o")) {
                    c = 3;
                }
                c = 65535;
            }
            switch (c) {
                case 0:
                    z = jsonReader.nextBoolean();
                    break;
                case 1:
                    list = cm.f(jsonReader, f);
                    break;
                case 2:
                    list2 = cm.f(jsonReader, f);
                    break;
                case 3:
                    list3 = cm.f(jsonReader, f);
                    break;
            }
        }
        jsonReader.endObject();
        if (jsonReader.peek() == JsonToken.END_ARRAY) {
            jsonReader.endArray();
        }
        if (list == null || list2 == null || list3 == null) {
            throw new IllegalArgumentException("Shape data was missing information.");
        }
        if (list.isEmpty()) {
            return new com.airbnb.lottie.model.content.h(new PointF(), false, Collections.emptyList());
        }
        int size = list.size();
        PointF pointF = list.get(0);
        ArrayList arrayList = new ArrayList(size);
        for (int i = 1; i < size; i++) {
            PointF pointF2 = list.get(i);
            int i2 = i - 1;
            arrayList.add(new CubicCurveData(dm.a(list.get(i2), list3.get(i2)), dm.a(pointF2, list2.get(i)), pointF2));
        }
        if (z) {
            PointF pointF3 = list.get(0);
            int i3 = size - 1;
            arrayList.add(new CubicCurveData(dm.a(list.get(i3), list3.get(i3)), dm.a(pointF3, list2.get(0)), pointF3));
        }
        return new com.airbnb.lottie.model.content.h(pointF, z, arrayList);
    }
}
