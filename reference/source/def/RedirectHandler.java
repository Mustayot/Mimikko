/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anx
 * 原始类名 : RedirectHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: RedirectHandler.java */
/* loaded from: classes3.dex */
public class RedirectHandler {
    private static final int bxf = 10;
    private static final int bxg = 307;
    private static final int bxh = 308;

    private static boolean in(int i) {
        return i == 301 || i == 302 || i == 303 || i == 300 || i == 307 || i == 308;
    }

    public static anv a(Map<String, List<String>> map, anv anvVar, List<String> list) throws IOException, IllegalAccessException {
        int responseCode = anvVar.getResponseCode();
        String responseHeaderField = anvVar.getResponseHeaderField(HttpHeaders.LOCATION);
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (in(responseCode)) {
            if (responseHeaderField == null) {
                throw new IllegalAccessException(apf.h("receive %d (redirect) but the location is null with response [%s]", Integer.valueOf(responseCode), anvVar.getResponseHeaderFields()));
            }
            if (apc.bBo) {
                apc.c(anx.class, "redirect to %s with %d, %s", responseHeaderField, Integer.valueOf(responseCode), arrayList);
            }
            anvVar.TA();
            anvVar = b(map, responseHeaderField);
            arrayList.add(responseHeaderField);
            anvVar.execute();
            responseCode = anvVar.getResponseCode();
            responseHeaderField = anvVar.getResponseHeaderField(HttpHeaders.LOCATION);
            i++;
            if (i >= 10) {
                throw new IllegalAccessException(apf.h("redirect too many times! %s", arrayList));
            }
        }
        if (list != null) {
            list.addAll(arrayList);
        }
        return anvVar;
    }

    private static anv b(Map<String, List<String>> map, String str) throws IOException {
        anv dy = aof.TO().dy(str);
        for (Map.Entry<String, List<String>> entry : map.entrySet()) {
            String key = entry.getKey();
            List<String> value = entry.getValue();
            if (value != null) {
                Iterator<String> it = value.iterator();
                while (it.hasNext()) {
                    dy.addHeader(key, it.next());
                }
            }
        }
        return dy;
    }
}
