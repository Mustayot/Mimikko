/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asq
 * 原始类名 : AMapCoreException
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: AMapCoreException.java */
/* loaded from: classes3.dex */
public final class AMapCoreException extends Exception {
    private String a;
    private int b;

    public asq(String str) {
        super(str);
        int i;
        this.a = "未知的错误";
        this.b = -1;
        this.a = str;
        if ("IO 操作异常 - IOException".equals(str)) {
            i = 21;
        } else if ("socket 连接异常 - SocketException".equals(str)) {
            i = 22;
        } else if ("socket 连接超时 - SocketTimeoutException".equals(str)) {
            i = 23;
        } else if ("无效的参数 - IllegalArgumentException".equals(str)) {
            i = 24;
        } else if ("空指针异常 - NullPointException".equals(str)) {
            i = 25;
        } else if ("url异常 - MalformedURLException".equals(str)) {
            i = 26;
        } else if ("未知主机 - UnKnowHostException".equals(str)) {
            i = 27;
        } else if ("服务器连接失败 - UnknownServiceException".equals(str)) {
            i = 28;
        } else if ("协议解析错误 - ProtocolException".equals(str)) {
            i = 29;
        } else if ("http连接失败 - ConnectionException".equals(str)) {
            i = 30;
        } else if ("未知的错误".equals(str)) {
            i = 31;
        } else if ("key鉴权失败".equals(str)) {
            i = 32;
        } else if ("requeust is null".equals(str)) {
            i = 1;
        } else if ("request url is empty".equals(str)) {
            i = 2;
        } else if ("response is null".equals(str)) {
            i = 3;
        } else if ("thread pool has exception".equals(str)) {
            i = 4;
        } else if ("sdk name is invalid".equals(str)) {
            i = 5;
        } else if ("sdk info is null".equals(str)) {
            i = 6;
        } else if ("sdk packages is null".equals(str)) {
            i = 7;
        } else if ("线程池为空".equals(str)) {
            i = 8;
        } else {
            if (!"获取对象错误".equals(str)) {
                this.b = -1;
                return;
            }
            i = 101;
        }
        this.b = i;
    }

    public final String a() {
        return this.a;
    }

    public final int b() {
        return this.b;
    }
}
