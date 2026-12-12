/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cu
 * 原始类名 : PathParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.util.JsonReader;
import java.io.IOException;

/* compiled from: PathParser.java */
/* loaded from: classes3.dex */
public class PathParser implements ValueParser<PointF> {
    public static final cu kV = new PathParser();

    private cu() {
    }

    @Override // def.dg
    /* renamed from: k, reason: merged with bridge method [inline-methods] */
    public PointF b(JsonReader jsonReader, float f) throws IOException {
        return cm.g(jsonReader, f);
    }
}
