/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xh
 * 原始类名 : GetRequest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: GetRequest.java */
/* loaded from: classes.dex */
class GetRequest {
    private static final Pattern aPT = Pattern.compile("[R,r]ange:[ ]?bytes=(\\d*)-");
    private static final Pattern aPU = Pattern.compile("GET /(.*) HTTP");
    public final String aPV;
    public final long aPW;
    public final boolean aPX;

    public xh(String str) {
        xp.checkNotNull(str);
        long bJ = bJ(str);
        this.aPW = Math.max(0L, bJ);
        this.aPX = bJ >= 0;
        this.aPV = bK(str);
    }

    public static xh o(InputStream inputStream) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
        StringBuilder sb = new StringBuilder();
        while (true) {
            String readLine = bufferedReader.readLine();
            if (!TextUtils.isEmpty(readLine)) {
                sb.append(readLine);
                sb.append('\n');
            } else {
                return new GetRequest(sb.toString());
            }
        }
    }

    private long bJ(String str) {
        Matcher matcher = aPT.matcher(str);
        if (matcher.find()) {
            return Long.parseLong(matcher.group(1));
        }
        return -1L;
    }

    private String bK(String str) {
        Matcher matcher = aPU.matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        throw new IllegalArgumentException("Invalid request `" + str + "`: url not found!");
    }

    public String toString() {
        return "GetRequest{rangeOffset=" + this.aPW + ", partial=" + this.aPX + ", uri='" + this.aPV + "'}";
    }
}
