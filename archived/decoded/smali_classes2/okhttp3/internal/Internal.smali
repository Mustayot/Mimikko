.class public abstract Lokhttp3/internal/Internal;
.super Ljava/lang/Object;
.source "Internal.java"


# static fields
.field public static instance:Lokhttp3/internal/Internal;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initializeInstanceForTests()V
    .locals 1

    .line 42
    new-instance v0, Lokhttp3/z;

    invoke-direct {v0}, Lokhttp3/z;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract addLenient(Lokhttp3/u$a;Ljava/lang/String;)V
.end method

.method public abstract addLenient(Lokhttp3/u$a;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract apply(Lokhttp3/l;Ljavax/net/ssl/SSLSocket;Z)V
.end method

.method public abstract code(Lokhttp3/ad$a;)I
.end method

.method public abstract connectionBecameIdle(Lokhttp3/k;Lokhttp3/internal/connection/RealConnection;)Z
.end method

.method public abstract deduplicate(Lokhttp3/k;Lokhttp3/a;Lokhttp3/internal/connection/StreamAllocation;)Ljava/net/Socket;
.end method

.method public abstract equalsNonHost(Lokhttp3/a;Lokhttp3/a;)Z
.end method

.method public abstract get(Lokhttp3/k;Lokhttp3/a;Lokhttp3/internal/connection/StreamAllocation;Lokhttp3/af;)Lokhttp3/internal/connection/RealConnection;
.end method

.method public abstract isInvalidHttpUrlHost(Ljava/lang/IllegalArgumentException;)Z
.end method

.method public abstract newWebSocketCall(Lokhttp3/z;Lokhttp3/ab;)Lokhttp3/e;
.end method

.method public abstract put(Lokhttp3/k;Lokhttp3/internal/connection/RealConnection;)V
.end method

.method public abstract routeDatabase(Lokhttp3/k;)Lokhttp3/internal/connection/RouteDatabase;
.end method

.method public abstract setCache(Lokhttp3/z$a;Lokhttp3/internal/cache/InternalCache;)V
.end method

.method public abstract streamAllocation(Lokhttp3/e;)Lokhttp3/internal/connection/StreamAllocation;
.end method
