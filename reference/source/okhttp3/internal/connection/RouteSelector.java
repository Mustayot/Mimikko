package okhttp3.internal.connection;

import java.io.IOException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.SocketAddress;
import java.net.SocketException;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.NoSuchElementException;
import okhttp3.a;
import okhttp3.af;
import okhttp3.e;
import okhttp3.internal.Util;
import okhttp3.r;
import okhttp3.v;

/* loaded from: classes2.dex */
public final class RouteSelector {
    private final a address;
    private final e call;
    private final r eventListener;
    private int nextProxyIndex;
    private final RouteDatabase routeDatabase;
    private List<Proxy> proxies = Collections.emptyList();
    private List<InetSocketAddress> inetSocketAddresses = Collections.emptyList();
    private final List<af> postponedRoutes = new ArrayList();

    public RouteSelector(a aVar, RouteDatabase routeDatabase, e eVar, r rVar) {
        this.address = aVar;
        this.routeDatabase = routeDatabase;
        this.call = eVar;
        this.eventListener = rVar;
        resetNextProxy(aVar.aRf(), aVar.aRm());
    }

    public boolean hasNext() {
        return hasNextProxy() || !this.postponedRoutes.isEmpty();
    }

    public Selection next() throws IOException {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        ArrayList arrayList = new ArrayList();
        while (hasNextProxy()) {
            Proxy nextProxy = nextProxy();
            int size = this.inetSocketAddresses.size();
            for (int i = 0; i < size; i++) {
                af afVar = new af(this.address, nextProxy, this.inetSocketAddresses.get(i));
                if (this.routeDatabase.shouldPostpone(afVar)) {
                    this.postponedRoutes.add(afVar);
                } else {
                    arrayList.add(afVar);
                }
            }
            if (!arrayList.isEmpty()) {
                break;
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.addAll(this.postponedRoutes);
            this.postponedRoutes.clear();
        }
        return new Selection(arrayList);
    }

    public void connectFailed(af afVar, IOException iOException) {
        if (afVar.aRm().type() != Proxy.Type.DIRECT && this.address.aRl() != null) {
            this.address.aRl().connectFailed(this.address.aRf().aSF(), afVar.aRm().address(), iOException);
        }
        this.routeDatabase.failed(afVar);
    }

    private void resetNextProxy(v vVar, Proxy proxy) {
        List<Proxy> immutableList;
        if (proxy != null) {
            this.proxies = Collections.singletonList(proxy);
        } else {
            List<Proxy> select = this.address.aRl().select(vVar.aSF());
            if (select != null && !select.isEmpty()) {
                immutableList = Util.immutableList(select);
            } else {
                immutableList = Util.immutableList(Proxy.NO_PROXY);
            }
            this.proxies = immutableList;
        }
        this.nextProxyIndex = 0;
    }

    private boolean hasNextProxy() {
        return this.nextProxyIndex < this.proxies.size();
    }

    private Proxy nextProxy() throws IOException {
        if (!hasNextProxy()) {
            throw new SocketException("No route to " + this.address.aRf().aSK() + "; exhausted proxy configurations: " + this.proxies);
        }
        List<Proxy> list = this.proxies;
        int i = this.nextProxyIndex;
        this.nextProxyIndex = i + 1;
        Proxy proxy = list.get(i);
        resetNextInetSocketAddress(proxy);
        return proxy;
    }

    private void resetNextInetSocketAddress(Proxy proxy) throws IOException {
        String aSK;
        int aSL;
        this.inetSocketAddresses = new ArrayList();
        if (proxy.type() == Proxy.Type.DIRECT || proxy.type() == Proxy.Type.SOCKS) {
            aSK = this.address.aRf().aSK();
            aSL = this.address.aRf().aSL();
        } else {
            SocketAddress address = proxy.address();
            if (!(address instanceof InetSocketAddress)) {
                throw new IllegalArgumentException("Proxy.address() is not an InetSocketAddress: " + address.getClass());
            }
            InetSocketAddress inetSocketAddress = (InetSocketAddress) address;
            aSK = getHostString(inetSocketAddress);
            aSL = inetSocketAddress.getPort();
        }
        if (aSL < 1 || aSL > 65535) {
            throw new SocketException("No route to " + aSK + ":" + aSL + "; port is out of range");
        }
        if (proxy.type() == Proxy.Type.SOCKS) {
            this.inetSocketAddresses.add(InetSocketAddress.createUnresolved(aSK, aSL));
            return;
        }
        this.eventListener.a(this.call, aSK);
        List<InetAddress> oe = this.address.aRg().oe(aSK);
        if (oe.isEmpty()) {
            throw new UnknownHostException(this.address.aRg() + " returned no addresses for " + aSK);
        }
        this.eventListener.a(this.call, aSK, oe);
        int size = oe.size();
        for (int i = 0; i < size; i++) {
            this.inetSocketAddresses.add(new InetSocketAddress(oe.get(i), aSL));
        }
    }

    static String getHostString(InetSocketAddress inetSocketAddress) {
        InetAddress address = inetSocketAddress.getAddress();
        if (address == null) {
            return inetSocketAddress.getHostName();
        }
        return address.getHostAddress();
    }

    public static final class Selection {
        private int nextRouteIndex = 0;
        private final List<af> routes;

        Selection(List<af> list) {
            this.routes = list;
        }

        public boolean hasNext() {
            return this.nextRouteIndex < this.routes.size();
        }

        public af next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            List<af> list = this.routes;
            int i = this.nextRouteIndex;
            this.nextRouteIndex = i + 1;
            return list.get(i);
        }

        public List<af> getAll() {
            return new ArrayList(this.routes);
        }
    }
}
