/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cn
 * 原始类名 : KeyframeParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.support.annotation.Nullable;
import android.support.v4.util.SparseArrayCompat;
import android.support.v4.view.animation.PathInterpolatorCompat;
import android.util.JsonReader;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import java.io.IOException;
import java.lang.ref.WeakReference;

/* compiled from: KeyframeParser.java */
/* loaded from: classes3.dex */
class KeyframeParser {
    private static final Interpolator LINEAR_INTERPOLATOR = new LinearInterpolator();
    private static final float kT = 100.0f;
    private static SparseArrayCompat<WeakReference<Interpolator>> kU;

    cn() {
    }

    private static SparseArrayCompat<WeakReference<Interpolator>> dR() {
        if (kU == null) {
            kU = new SparseArrayCompat<>();
        }
        return kU;
    }

    @Nullable
    private static WeakReference<Interpolator> u(int i) {
        WeakReference<Interpolator> weakReference;
        synchronized (cn.class) {
            weakReference = dR().get(i);
        }
        return weakReference;
    }

    private static void a(int i, WeakReference<Interpolator> weakReference) {
        synchronized (cn.class) {
            kU.put(i, weakReference);
        }
    }

    static <T> dp<T> a(JsonReader jsonReader, com.airbnb.lottie.f fVar, float f, dg<T> dgVar, boolean z) throws IOException {
        if (z) {
            return a(fVar, jsonReader, f, dgVar);
        }
        return a(jsonReader, f, dgVar);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private static <T> dp<T> a(com.airbnb.lottie.f fVar, JsonReader jsonReader, float f, dg<T> dgVar) throws IOException {
        Interpolator interpolator;
        char c;
        jsonReader.beginObject();
        PointF pointF = null;
        PointF pointF2 = null;
        T t = null;
        T t2 = null;
        PointF pointF3 = null;
        PointF pointF4 = null;
        boolean z = false;
        float f2 = 0.0f;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            switch (nextName.hashCode()) {
                case 101:
                    if (nextName.equals(atc.a)) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case 104:
                    if (nextName.equals("h")) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                case 105:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.aq)) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 111:
                    if (nextName.equals("o")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case 115:
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.ap)) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case 116:
                    if (nextName.equals("t")) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case 3701:
                    if (nextName.equals("ti")) {
                        c = 7;
                        break;
                    }
                    c = 65535;
                    break;
                case 3707:
                    if (nextName.equals("to")) {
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
                    f2 = (float) jsonReader.nextDouble();
                    break;
                case 1:
                    t = dgVar.b(jsonReader, f);
                    break;
                case 2:
                    t2 = dgVar.b(jsonReader, f);
                    break;
                case 3:
                    pointF = cm.g(jsonReader, f);
                    break;
                case 4:
                    pointF2 = cm.g(jsonReader, f);
                    break;
                case 5:
                    z = jsonReader.nextInt() == 1;
                    break;
                case 6:
                    pointF3 = cm.g(jsonReader, f);
                    break;
                case 7:
                    pointF4 = cm.g(jsonReader, f);
                    break;
                default:
                    jsonReader.skipValue();
                    break;
            }
        }
        jsonReader.endObject();
        if (z) {
            interpolator = LINEAR_INTERPOLATOR;
            t2 = t;
        } else if (pointF != null && pointF2 != null) {
            float f3 = -f;
            pointF.x = dm.clamp(pointF.x, f3, f);
            pointF.y = dm.clamp(pointF.y, -100.0f, kT);
            pointF2.x = dm.clamp(pointF2.x, f3, f);
            pointF2.y = dm.clamp(pointF2.y, -100.0f, kT);
            int b = dn.b(pointF.x, pointF.y, pointF2.x, pointF2.y);
            WeakReference<Interpolator> u = u(b);
            Interpolator interpolator2 = u != null ? u.get() : null;
            if (u == null || interpolator2 == null) {
                interpolator2 = PathInterpolatorCompat.create(pointF.x / f, pointF.y / f, pointF2.x / f, pointF2.y / f);
                try {
                    a(b, new WeakReference(interpolator2));
                } catch (ArrayIndexOutOfBoundsException unused) {
                }
            }
            interpolator = interpolator2;
        } else {
            interpolator = LINEAR_INTERPOLATOR;
        }
        dp<T> dpVar = new Keyframe<>(fVar, t, t2, interpolator, f2, null);
        dpVar.lt = pointF3;
        dpVar.lu = pointF4;
        return dpVar;
    }

    private static <T> dp<T> a(JsonReader jsonReader, float f, dg<T> dgVar) throws IOException {
        return new Keyframe<>(dgVar.b(jsonReader, f));
    }
}
