.class Lokhttp3/z$1;
.super Lokhttp3/internal/Internal;
.source "OkHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/z;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 130
    invoke-direct {p0}, Lokhttp3/internal/Internal;-><init>()V

    return-void
.end method


# virtual methods
.method public addLenient(Lokhttp3/u$a;Ljava/lang/String;)V
    .locals 0

    .line 132
    invoke-virtual {p1, p2}, Lokhttp3/u$a;->oh(Ljava/lang/String;)Lokhttp3/u$a;

    return-void
.end method

.method public addLenient(Lokhttp3/u$a;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 136
    invoke-virtual {p1, p2, p3}, Lokhttp3/u$a;->aG(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/u$a;

    return-void
.end method

.method public apply(Lokhttp3/l;Ljavax/net/ssl/SSLSocket;Z)V
    .locals 0

    .line 176
    invoke-virtual {p1, p2, p3}, Lokhttp3/l;->a(Ljavax/net/ssl/SSLSocket;Z)V

    return-void
.end method

.method public code(Lokhttp3/ad$a;)I
    .locals 0

    .line 171
    iget p1, p1, Lokhttp3/ad$a;->code:I

    return p1
.end method

.method public connectionBecameIdle(Lokhttp3/k;Lokhttp3/internal/connection/RealConnection;)Z
    .locals 0

    .line 145
    invoke-virtual {p1, p2}, Lokhttp3/k;->b(Lokhttp3/internal/connection/RealConnection;)Z

    move-result p1

    return p1
.end method

.method public deduplicate(Lokhttp3/k;Lokhttp3/a;Lokhttp3/internal/connection/StreamAllocation;)Ljava/net/Socket;
    .locals 0

    .line 159
    invoke-virtual {p1, p2, p3}, Lokhttp3/k;->a(Lokhttp3/a;Lokhttp3/internal/connection/StreamAllocation;)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method public equalsNonHost(Lokhttp3/a;Lokhttp3/a;)Z
    .locals 0

    .line 154
    invoke-virtual {p1, p2}, Lokhttp3/a;->a(Lokhttp3/a;)Z

    move-result p1

    return p1
.end method

.method public get(Lokhttp3/k;Lokhttp3/a;Lokhttp3/internal/connection/StreamAllocation;Lokhttp3/af;)Lokhttp3/internal/connection/RealConnection;
    .locals 0

    .line 150
    invoke-virtual {p1, p2, p3, p4}, Lokhttp3/k;->a(Lokhttp3/a;Lokhttp3/internal/connection/StreamAllocation;Lokhttp3/af;)Lokhttp3/internal/connection/RealConnection;

    move-result-object p1

    return-object p1
.end method

.method public isInvalidHttpUrlHost(Ljava/lang/IllegalArgumentException;)Z
    .locals 1

    .line 180
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid URL host"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public newWebSocketCall(Lokhttp3/z;Lokhttp3/ab;)Lokhttp3/e;
    .locals 1

    const/4 v0, 0x1

    .line 188
    invoke-static {p1, p2, v0}, Lokhttp3/aa;->a(Lokhttp3/z;Lokhttp3/ab;Z)Lokhttp3/aa;

    move-result-object p1

    return-object p1
.end method

.method public put(Lokhttp3/k;Lokhttp3/internal/connection/RealConnection;)V
    .locals 0

    .line 163
    invoke-virtual {p1, p2}, Lokhttp3/k;->a(Lokhttp3/internal/connection/RealConnection;)V

    return-void
.end method

.method public routeDatabase(Lokhttp3/k;)Lokhttp3/internal/connection/RouteDatabase;
    .locals 0

    .line 167
    iget-object p1, p1, Lokhttp3/k;->routeDatabase:Lokhttp3/internal/connection/RouteDatabase;

    return-object p1
.end method

.method public setCache(Lokhttp3/z$a;Lokhttp3/internal/cache/InternalCache;)V
    .locals 0

    .line 140
    invoke-virtual {p1, p2}, Lokhttp3/z$a;->a(Lokhttp3/internal/cache/InternalCache;)V

    return-void
.end method

.method public streamAllocation(Lokhttp3/e;)Lokhttp3/internal/connection/StreamAllocation;
    .locals 0

    .line 184
    check-cast p1, Lokhttp3/aa;

    invoke-virtual {p1}, Lokhttp3/aa;->streamAllocation()Lokhttp3/internal/connection/StreamAllocation;

    move-result-object p1

    return-object p1
.end method
