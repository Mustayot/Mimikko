package okhttp3;

import com.tencent.sonic.sdk.SonicSession;
import java.net.Proxy;
import java.net.ProxySelector;
import java.util.List;
import javax.annotation.Nullable;
import javax.net.SocketFactory;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLSocketFactory;
import okhttp3.internal.Util;
import okhttp3.v;

/* compiled from: Address.java */
/* loaded from: classes.dex */
public final class a {

    @Nullable
    final Proxy bxb;
    final List<l> connectionSpecs;
    final q dSP;
    final SocketFactory dSQ;
    final b dSR;

    @Nullable
    final SSLSocketFactory dSS;

    @Nullable
    final g dST;

    @Nullable
    final HostnameVerifier hostnameVerifier;
    final List<Protocol> protocols;
    final ProxySelector proxySelector;
    final v url;

    public a(String str, int i, q qVar, SocketFactory socketFactory, @Nullable SSLSocketFactory sSLSocketFactory, @Nullable HostnameVerifier hostnameVerifier, @Nullable g gVar, b bVar, @Nullable Proxy proxy, List<Protocol> list, List<l> list2, ProxySelector proxySelector) {
        this.url = new v.a().os(sSLSocketFactory != null ? com.alipay.sdk.cons.b.a : SonicSession.OFFLINE_MODE_HTTP).ox(str).sm(i).aTb();
        if (qVar == null) {
            throw new NullPointerException("dns == null");
        }
        this.dSP = qVar;
        if (socketFactory == null) {
            throw new NullPointerException("socketFactory == null");
        }
        this.dSQ = socketFactory;
        if (bVar == null) {
            throw new NullPointerException("proxyAuthenticator == null");
        }
        this.dSR = bVar;
        if (list == null) {
            throw new NullPointerException("protocols == null");
        }
        this.protocols = Util.immutableList(list);
        if (list2 == null) {
            throw new NullPointerException("connectionSpecs == null");
        }
        this.connectionSpecs = Util.immutableList(list2);
        if (proxySelector == null) {
            throw new NullPointerException("proxySelector == null");
        }
        this.proxySelector = proxySelector;
        this.bxb = proxy;
        this.dSS = sSLSocketFactory;
        this.hostnameVerifier = hostnameVerifier;
        this.dST = gVar;
    }

    public v aRf() {
        return this.url;
    }

    public q aRg() {
        return this.dSP;
    }

    public SocketFactory aRh() {
        return this.dSQ;
    }

    public b aRi() {
        return this.dSR;
    }

    public List<Protocol> aRj() {
        return this.protocols;
    }

    public List<l> aRk() {
        return this.connectionSpecs;
    }

    public ProxySelector aRl() {
        return this.proxySelector;
    }

    @Nullable
    public Proxy aRm() {
        return this.bxb;
    }

    @Nullable
    public SSLSocketFactory aRn() {
        return this.dSS;
    }

    @Nullable
    public HostnameVerifier aRo() {
        return this.hostnameVerifier;
    }

    @Nullable
    public g aRp() {
        return this.dST;
    }

    public boolean equals(@Nullable Object obj) {
        if (obj instanceof a) {
            a aVar = (a) obj;
            if (this.url.equals(aVar.url) && a(aVar)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((((((((((((((((((527 + this.url.hashCode()) * 31) + this.dSP.hashCode()) * 31) + this.dSR.hashCode()) * 31) + this.protocols.hashCode()) * 31) + this.connectionSpecs.hashCode()) * 31) + this.proxySelector.hashCode()) * 31) + (this.bxb != null ? this.bxb.hashCode() : 0)) * 31) + (this.dSS != null ? this.dSS.hashCode() : 0)) * 31) + (this.hostnameVerifier != null ? this.hostnameVerifier.hashCode() : 0)) * 31) + (this.dST != null ? this.dST.hashCode() : 0);
    }

    boolean a(a aVar) {
        return this.dSP.equals(aVar.dSP) && this.dSR.equals(aVar.dSR) && this.protocols.equals(aVar.protocols) && this.connectionSpecs.equals(aVar.connectionSpecs) && this.proxySelector.equals(aVar.proxySelector) && Util.equal(this.bxb, aVar.bxb) && Util.equal(this.dSS, aVar.dSS) && Util.equal(this.hostnameVerifier, aVar.hostnameVerifier) && Util.equal(this.dST, aVar.dST) && aRf().aSL() == aVar.aRf().aSL();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("Address{");
        sb.append(this.url.aSK());
        sb.append(":");
        sb.append(this.url.aSL());
        if (this.bxb != null) {
            sb.append(", proxy=");
            sb.append(this.bxb);
        } else {
            sb.append(", proxySelector=");
            sb.append(this.proxySelector);
        }
        sb.append(com.alipay.sdk.util.i.d);
        return sb.toString();
    }
}
