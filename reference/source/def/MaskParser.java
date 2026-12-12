/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cr
 * 原始类名 : MaskParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.JsonReader;
import android.util.Log;
import com.airbnb.lottie.model.content.Mask;
import java.io.IOException;

/* compiled from: MaskParser.java */
/* loaded from: classes3.dex */
class MaskParser {
    private cr() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:49:0x0085, code lost:
    
        if (r0.equals(com.umeng.commonsdk.proguard.g.al) != false) goto L43;
     */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00ab A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00b4 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00b8 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x008c A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static Mask r(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        char c;
        jsonReader.beginObject();
        Mask.MaskMode maskMode = null;
        bp bpVar = null;
        bl blVar = null;
        while (jsonReader.hasNext()) {
            String nextName = jsonReader.nextName();
            int hashCode = nextName.hashCode();
            char c2 = 0;
            if (hashCode == 111) {
                if (nextName.equals("o")) {
                    c = 2;
                }
                c = 65535;
            } else if (hashCode != 3588) {
                if (hashCode == 3357091 && nextName.equals("mode")) {
                    c = 0;
                }
                c = 65535;
            } else {
                if (nextName.equals("pt")) {
                    c = 1;
                }
                c = 65535;
            }
            switch (c) {
                case 0:
                    String nextString = jsonReader.nextString();
                    int hashCode2 = nextString.hashCode();
                    if (hashCode2 == 97) {
                        break;
                    } else if (hashCode2 != 105) {
                        if (hashCode2 == 115 && nextString.equals(com.umeng.commonsdk.proguard.g.ap)) {
                            c2 = 1;
                            switch (c2) {
                                case 0:
                                    maskMode = Mask.MaskMode.MaskModeAdd;
                                    break;
                                case 1:
                                    maskMode = Mask.MaskMode.MaskModeSubtract;
                                    break;
                                case 2:
                                    fVar.o("Animation contains intersect masks. They are not supported but will be treated like add masks.");
                                    maskMode = Mask.MaskMode.MaskModeIntersect;
                                    break;
                                default:
                                    Log.w(com.airbnb.lottie.e.TAG, "Unknown mask mode " + nextName + ". Defaulting to Add.");
                                    maskMode = Mask.MaskMode.MaskModeAdd;
                                    break;
                            }
                        }
                        c2 = 65535;
                        switch (c2) {
                        }
                    } else {
                        if (nextString.equals(com.umeng.commonsdk.proguard.g.aq)) {
                            c2 = 2;
                            switch (c2) {
                            }
                        }
                        c2 = 65535;
                        switch (c2) {
                        }
                    }
                    break;
                case 1:
                    bpVar = ca.j(jsonReader, fVar);
                    break;
                case 2:
                    blVar = ca.g(jsonReader, fVar);
                    break;
                default:
                    jsonReader.skipValue();
                    break;
            }
        }
        jsonReader.endObject();
        return new Mask(maskMode, bpVar, blVar);
    }
}
