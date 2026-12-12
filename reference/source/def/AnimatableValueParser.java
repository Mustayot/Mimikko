/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ca
 * 原始类名 : AnimatableValueParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ca.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.util.JsonReader;
import java.io.IOException;
import java.util.List;

/* compiled from: AnimatableValueParser.java */
/* loaded from: classes3.dex */
public class AnimatableValueParser {
    private ca() {
    }

    public static bj f(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return a(jsonReader, fVar, true);
    }

    public static bj a(JsonReader jsonReader, com.airbnb.lottie.f fVar, boolean z) throws IOException {
        return new AnimatableFloatValue(a(jsonReader, z ? dn.eb() : 1.0f, fVar, cf.kP));
    }

    static bl g(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new AnimatableIntegerValue(a(jsonReader, fVar, cl.kR));
    }

    static bn h(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new AnimatablePointValue(a(jsonReader, dn.eb(), fVar, cv.kW));
    }

    static bo i(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new AnimatableScaleValue((List<dp<dz>>) a(jsonReader, fVar, cz.kX));
    }

    static bp j(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new AnimatableShapeValue(a(jsonReader, dn.eb(), fVar, da.kY));
    }

    static br k(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new AnimatableTextFrame(a(jsonReader, fVar, ce.kO));
    }

    static bi l(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        return new AnimatableColorValue(a(jsonReader, fVar, cc.kN));
    }

    static bk a(JsonReader jsonReader, com.airbnb.lottie.f fVar, int i) throws IOException {
        return new AnimatableGradientColorValue(a(jsonReader, fVar, new GradientColorParser(i)));
    }

    @Nullable
    private static <T> List<dp<T>> a(JsonReader jsonReader, com.airbnb.lottie.f fVar, dg<T> dgVar) throws IOException {
        return co.a(jsonReader, fVar, 1.0f, dgVar);
    }

    @Nullable
    private static <T> List<dp<T>> a(JsonReader jsonReader, float f, com.airbnb.lottie.f fVar, dg<T> dgVar) throws IOException {
        return co.a(jsonReader, fVar, f, dgVar);
    }
}
