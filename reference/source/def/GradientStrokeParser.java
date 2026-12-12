/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ck
 * 原始类名 : GradientStrokeParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ck.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.JsonReader;
import com.airbnb.lottie.model.content.GradientType;
import com.airbnb.lottie.model.content.ShapeStroke;
import java.io.IOException;
import java.util.ArrayList;

/* compiled from: GradientStrokeParser.java */
/* loaded from: classes3.dex */
class GradientStrokeParser {
    private ck() {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static com.airbnb.lottie.model.content.e p(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        char c;
        char c2;
        char c3;
        ArrayList arrayList = new ArrayList();
        String str = null;
        GradientType gradientType = null;
        bk bkVar = null;
        bl blVar = null;
        bn bnVar = null;
        bn bnVar2 = null;
        bj bjVar = null;
        ShapeStroke.LineCapType lineCapType = null;
        ShapeStroke.LineJoinType lineJoinType = null;
        float f = 0.0f;
        bj bjVar2 = null;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            switch (nextName.hashCode()) {
                case 100:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.am)) {
                        c = '\n';
                        break;
                    }
                    c = 65535;
                    break;
                case 101:
                    if (nextName.equals(atc.a)) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                case 103:
                    if (nextName.equals("g")) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case 111:
                    if (nextName.equals("o")) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case 115:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.ap)) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 116:
                    if (nextName.equals("t")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case 119:
                    if (nextName.equals("w")) {
                        c = 6;
                        break;
                    }
                    c = 65535;
                    break;
                case 3447:
                    if (nextName.equals("lc")) {
                        c = 7;
                        break;
                    }
                    c = 65535;
                    break;
                case 3454:
                    if (nextName.equals("lj")) {
                        c = '\b';
                        break;
                    }
                    c = 65535;
                    break;
                case 3487:
                    if (nextName.equals("ml")) {
                        c = '\t';
                        break;
                    }
                    c = 65535;
                    break;
                case 3519:
                    if (nextName.equals("nm")) {
                        c = 0;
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
                    str = jsonReader.nextString();
                    continue;
                case 1:
                    jsonReader.beginObject();
                    int i = -1;
                    while (jsonReader.hasNext()) {
                        String nextName2 = jsonReader.nextName();
                        int hashCode = nextName2.hashCode();
                        if (hashCode != 107) {
                            if (hashCode == 112 && nextName2.equals(com.umeng.commonsdk.proguard.g.ao)) {
                                c2 = 0;
                            }
                            c2 = 65535;
                        } else {
                            if (nextName2.equals("k")) {
                                c2 = 1;
                            }
                            c2 = 65535;
                        }
                        switch (c2) {
                            case 0:
                                i = jsonReader.nextInt();
                                break;
                            case 1:
                                bkVar = ca.a(jsonReader, fVar, i);
                                break;
                            default:
                                jsonReader.skipValue();
                                break;
                        }
                    }
                    jsonReader.endObject();
                    continue;
                case 2:
                    blVar = ca.g(jsonReader, fVar);
                    break;
                case 3:
                    gradientType = jsonReader.nextInt() == 1 ? GradientType.Linear : GradientType.Radial;
                    break;
                case 4:
                    bnVar = ca.h(jsonReader, fVar);
                    break;
                case 5:
                    bnVar2 = ca.h(jsonReader, fVar);
                    break;
                case 6:
                    bjVar = ca.f(jsonReader, fVar);
                    break;
                case 7:
                    lineCapType = ShapeStroke.LineCapType.values()[jsonReader.nextInt() - 1];
                    break;
                case '\b':
                    lineJoinType = ShapeStroke.LineJoinType.values()[jsonReader.nextInt() - 1];
                    break;
                case '\t':
                    f = (float) jsonReader.nextDouble();
                    break;
                case '\n':
                    jsonReader.beginArray();
                    while (jsonReader.hasNext()) {
                        jsonReader.beginObject();
                        String str2 = null;
                        bj bjVar3 = null;
                        while (jsonReader.hasNext()) {
                            String nextName3 = jsonReader.nextName();
                            int hashCode2 = nextName3.hashCode();
                            bj bjVar4 = bjVar2;
                            if (hashCode2 != 110) {
                                if (hashCode2 == 118 && nextName3.equals("v")) {
                                    c3 = 1;
                                }
                                c3 = 65535;
                            } else {
                                if (nextName3.equals("n")) {
                                    c3 = 0;
                                }
                                c3 = 65535;
                            }
                            switch (c3) {
                                case 0:
                                    str2 = jsonReader.nextString();
                                    break;
                                case 1:
                                    bjVar3 = ca.f(jsonReader, fVar);
                                    break;
                                default:
                                    jsonReader.skipValue();
                                    break;
                            }
                            bjVar2 = bjVar4;
                        }
                        bj bjVar5 = bjVar2;
                        jsonReader.endObject();
                        if (str2.equals("o")) {
                            bjVar2 = bjVar3;
                        } else {
                            if (str2.equals(com.umeng.commonsdk.proguard.g.am) || str2.equals("g")) {
                                arrayList.add(bjVar3);
                            }
                            bjVar2 = bjVar5;
                        }
                    }
                    bj bjVar6 = bjVar2;
                    jsonReader.endArray();
                    if (arrayList.size() == 1) {
                        arrayList.add(arrayList.get(0));
                    }
                    bjVar2 = bjVar6;
                    continue;
                default:
                    jsonReader.skipValue();
                    continue;
            }
        }
        return new com.airbnb.lottie.model.content.e(str, gradientType, bkVar, blVar, bnVar, bnVar2, bjVar, lineCapType, lineJoinType, f, arrayList, bjVar2);
    }
}
