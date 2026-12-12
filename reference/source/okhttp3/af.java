package okhttp3;

import java.net.InetSocketAddress;
import java.net.Proxy;
import javax.annotation.Nullable;

/* compiled from: Route.java */
/* loaded from: classes.dex */
public final class af {
    final a address;
    final Proxy bxb;
    final InetSocketAddress dYl;

    public af(a aVar, Proxy proxy, InetSocketAddress inetSocketAddress) {
        if (aVar == null) {
            throw new NullPointerException("address == null");
        }
        if (proxy == null) {
            throw new NullPointerException("proxy == null");
        }
        if (inetSocketAddress == null) {
            throw new NullPointerException("inetSocketAddress == null");
        }
        this.address = aVar;
        this.bxb = proxy;
        this.dYl = inetSocketAddress;
    }

    public a aTT() {
        return this.address;
    }

    public Proxy aRm() {
        return this.bxb;
    }

    public InetSocketAddress aTU() {
        return this.dYl;
    }

    public boolean aTV() {
        return this.address.dSS != null && this.bxb.type() == Proxy.Type.HTTP;
    }

    public boolean equals(@Nullable Object obj) {
        if (obj instanceof af) {
            af afVar = (af) obj;
            if (afVar.address.equals(this.address) && afVar.bxb.equals(this.bxb) && afVar.dYl.equals(this.dYl)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((((527 + this.address.hashCode()) * 31) + this.bxb.hashCode()) * 31) + this.dYl.hashCode();
    }

    public String toString() {
        return "Route{" + this.dYl + com.alipay.sdk.util.i.d;
    }
}
