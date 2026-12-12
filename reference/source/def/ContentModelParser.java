/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cd
 * 原始类名 : ContentModelParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.util.JsonReader;
import android.util.Log;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import java.io.IOException;

/* compiled from: ContentModelParser.java */
/* loaded from: classes3.dex */
class ContentModelParser {
    private cd() {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x00b1, code lost:
    
        if (r2.equals("gs") != false) goto L67;
     */
    /* JADX WARN: Removed duplicated region for block: B:12:0x003c A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0041 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:84:0x0038 A[SYNTHETIC] */
    @Nullable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static com.airbnb.lottie.model.content.b m(JsonReader jsonReader, com.airbnb.lottie.f fVar) throws IOException {
        com.airbnb.lottie.model.content.b bVar;
        String str;
        char c;
        jsonReader.beginObject();
        char c2 = 2;
        int i = 2;
        while (true) {
            bVar = null;
            if (jsonReader.hasNext()) {
                String nextName = jsonReader.nextName();
                int hashCode = nextName.hashCode();
                if (hashCode != 100) {
                    if (hashCode == 3717 && nextName.equals(com.alipay.sdk.sys.a.g)) {
                        c = 0;
                        switch (c) {
                            case 0:
                                str = jsonReader.nextString();
                                break;
                            case 1:
                                i = jsonReader.nextInt();
                                break;
                            default:
                                jsonReader.skipValue();
                                break;
                        }
                    }
                    c = 65535;
                    switch (c) {
                    }
                } else {
                    if (nextName.equals(com.umeng.commonsdk.proguard.g.am)) {
                        c = 1;
                        switch (c) {
                        }
                    }
                    c = 65535;
                    switch (c) {
                    }
                }
            } else {
                str = null;
            }
        }
        if (str == null) {
            return null;
        }
        switch (str.hashCode()) {
            case 3239:
                if (str.equals("el")) {
                    c2 = 7;
                    break;
                }
                c2 = 65535;
                break;
            case 3270:
                if (str.equals("fl")) {
                    c2 = 3;
                    break;
                }
                c2 = 65535;
                break;
            case 3295:
                if (str.equals("gf")) {
                    c2 = 4;
                    break;
                }
                c2 = 65535;
                break;
            case 3307:
                if (str.equals("gr")) {
                    c2 = 0;
                    break;
                }
                c2 = 65535;
                break;
            case 3308:
                break;
            case 3488:
                if (str.equals("mm")) {
                    c2 = 11;
                    break;
                }
                c2 = 65535;
                break;
            case 3633:
                if (str.equals("rc")) {
                    c2 = '\b';
                    break;
                }
                c2 = 65535;
                break;
            case 3646:
                if (str.equals("rp")) {
                    c2 = '\f';
                    break;
                }
                c2 = 65535;
                break;
            case 3669:
                if (str.equals("sh")) {
                    c2 = 6;
                    break;
                }
                c2 = 65535;
                break;
            case 3679:
                if (str.equals("sr")) {
                    c2 = '\n';
                    break;
                }
                c2 = 65535;
                break;
            case 3681:
                if (str.equals(SocializeProtocolConstants.PROTOCOL_KEY_ST)) {
                    c2 = 1;
                    break;
                }
                c2 = 65535;
                break;
            case 3705:
                if (str.equals("tm")) {
                    c2 = '\t';
                    break;
                }
                c2 = 65535;
                break;
            case 3710:
                if (str.equals("tr")) {
                    c2 = 5;
                    break;
                }
                c2 = 65535;
                break;
            default:
                c2 = 65535;
                break;
        }
        switch (c2) {
            case 0:
                bVar = dc.x(jsonReader, fVar);
                break;
            case 1:
                bVar = de.z(jsonReader, fVar);
                break;
            case 2:
                bVar = ck.p(jsonReader, fVar);
                break;
            case 3:
                bVar = db.w(jsonReader, fVar);
                break;
            case 4:
                bVar = cj.o(jsonReader, fVar);
                break;
            case 5:
                bVar = bz.e(jsonReader, fVar);
                break;
            case 6:
                bVar = dd.y(jsonReader, fVar);
                break;
            case 7:
                bVar = cb.b(jsonReader, fVar, i);
                break;
            case '\b':
                bVar = cx.u(jsonReader, fVar);
                break;
            case '\t':
                bVar = df.A(jsonReader, fVar);
                break;
            case '\n':
                bVar = cw.t(jsonReader, fVar);
                break;
            case 11:
                bVar = cs.f(jsonReader);
                fVar.o("Animation contains merge paths. Merge paths are only supported on KitKat+ and must be manually enabled by calling enableMergePathsForKitKatAndAbove().");
                break;
            case '\f':
                bVar = cy.v(jsonReader, fVar);
                break;
            default:
                Log.w(com.airbnb.lottie.e.TAG, "Unknown shape type " + str);
                break;
        }
        while (jsonReader.hasNext()) {
            jsonReader.skipValue();
        }
        jsonReader.endObject();
        return bVar;
    }
}
