package okhttp3.internal;

import java.net.Socket;
import javax.net.ssl.SSLSocket;
import okhttp3.a;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.af;
import okhttp3.e;
import okhttp3.internal.cache.InternalCache;
import okhttp3.internal.connection.RealConnection;
import okhttp3.internal.connection.RouteDatabase;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.k;
import okhttp3.l;
import okhttp3.u;
import okhttp3.z;

/* loaded from: classes2.dex */
public abstract class Internal {
    public static Internal instance;

    public abstract void addLenient(u.a aVar, String str);

    public abstract void addLenient(u.a aVar, String str, String str2);

    public abstract void apply(l lVar, SSLSocket sSLSocket, boolean z);

    public abstract int code(ad.a aVar);

    public abstract boolean connectionBecameIdle(k kVar, RealConnection realConnection);

    public abstract Socket deduplicate(k kVar, a aVar, StreamAllocation streamAllocation);

    public abstract boolean equalsNonHost(a aVar, a aVar2);

    public abstract RealConnection get(k kVar, a aVar, StreamAllocation streamAllocation, af afVar);

    public abstract boolean isInvalidHttpUrlHost(IllegalArgumentException illegalArgumentException);

    public abstract e newWebSocketCall(z zVar, ab abVar);

    public abstract void put(k kVar, RealConnection realConnection);

    public abstract RouteDatabase routeDatabase(k kVar);

    public abstract void setCache(z.a aVar, InternalCache internalCache);

    public abstract StreamAllocation streamAllocation(e eVar);

    public static void initializeInstanceForTests() {
        new z();
    }
}
