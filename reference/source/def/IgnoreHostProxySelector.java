/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xm
 * 原始类名 : IgnoreHostProxySelector
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.SocketAddress;
import java.net.URI;
import java.util.Arrays;
import java.util.List;

/* compiled from: IgnoreHostProxySelector.java */
/* loaded from: classes.dex */
class IgnoreHostProxySelector extends ProxySelector {
    private static final List<Proxy> aQu = Arrays.asList(Proxy.NO_PROXY);
    private final ProxySelector aQv;
    private final String aQw;
    private final int aQx;

    xm(ProxySelector proxySelector, String str, int i) {
        this.aQv = (ProxySelector) xp.checkNotNull(proxySelector);
        this.aQw = (String) xp.checkNotNull(str);
        this.aQx = i;
    }

    static void l(String str, int i) {
        ProxySelector.setDefault(new IgnoreHostProxySelector(ProxySelector.getDefault(), str, i));
    }

    @Override // java.net.ProxySelector
    public List<Proxy> select(URI uri) {
        return this.aQw.equals(uri.getHost()) && this.aQx == uri.getPort() ? aQu : this.aQv.select(uri);
    }

    @Override // java.net.ProxySelector
    public void connectFailed(URI uri, SocketAddress socketAddress, IOException iOException) {
        this.aQv.connectFailed(uri, socketAddress, iOException);
    }
}
