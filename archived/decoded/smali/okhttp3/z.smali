.class public Lokhttp3/z;
.super Ljava/lang/Object;
.source "OkHttpClient.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Lokhttp3/ag$a;
.implements Lokhttp3/e$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lokhttp3/z$a;
    }
.end annotation


# static fields
.field static final dXH:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/Protocol;",
            ">;"
        }
    .end annotation
.end field

.field static final dXI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/l;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final bxb:Ljava/net/Proxy;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final connectTimeout:I

.field final connectionPool:Lokhttp3/k;

.field final connectionSpecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/l;",
            ">;"
        }
    .end annotation
.end field

.field final cookieJar:Lokhttp3/n;

.field final dSP:Lokhttp3/q;

.field final dSQ:Ljavax/net/SocketFactory;

.field final dSR:Lokhttp3/b;

.field final dSS:Ljavax/net/ssl/SSLSocketFactory;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dST:Lokhttp3/g;

.field final dSY:Lokhttp3/internal/cache/InternalCache;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dTN:Lokhttp3/internal/tls/CertificateChainCleaner;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dXJ:Lokhttp3/p;

.field final dXK:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/w;",
            ">;"
        }
    .end annotation
.end field

.field final dXL:Lokhttp3/r$a;

.field final dXM:Lokhttp3/c;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dXN:Lokhttp3/b;

.field final dXO:Z

.field final dXP:Z

.field final dXQ:Z

.field final dXR:I

.field final hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field final interceptors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/w;",
            ">;"
        }
    .end annotation
.end field

.field final protocols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/Protocol;",
            ">;"
        }
    .end annotation
.end field

.field final proxySelector:Ljava/net/ProxySelector;

.field final readTimeout:I

.field final writeTimeout:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    .line 123
    new-array v1, v0, [Lokhttp3/Protocol;

    sget-object v2, Lokhttp3/Protocol;->HTTP_2:Lokhttp3/Protocol;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lokhttp3/internal/Util;->immutableList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lokhttp3/z;->dXH:Ljava/util/List;

    .line 126
    new-array v0, v0, [Lokhttp3/l;

    sget-object v1, Lokhttp3/l;->dWo:Lokhttp3/l;

    aput-object v1, v0, v3

    sget-object v1, Lokhttp3/l;->dWq:Lokhttp3/l;

    aput-object v1, v0, v4

    invoke-static {v0}, Lokhttp3/internal/Util;->immutableList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lokhttp3/z;->dXI:Ljava/util/List;

    .line 130
    new-instance v0, Lokhttp3/z$1;

    invoke-direct {v0}, Lokhttp3/z$1;-><init>()V

    sput-object v0, Lokhttp3/internal/Internal;->instance:Lokhttp3/internal/Internal;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 222
    new-instance v0, Lokhttp3/z$a;

    invoke-direct {v0}, Lokhttp3/z$a;-><init>()V

    invoke-direct {p0, v0}, Lokhttp3/z;-><init>(Lokhttp3/z$a;)V

    return-void
.end method

.method constructor <init>(Lokhttp3/z$a;)V
    .locals 4

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iget-object v0, p1, Lokhttp3/z$a;->dXJ:Lokhttp3/p;

    iput-object v0, p0, Lokhttp3/z;->dXJ:Lokhttp3/p;

    .line 227
    iget-object v0, p1, Lokhttp3/z$a;->bxb:Ljava/net/Proxy;

    iput-object v0, p0, Lokhttp3/z;->bxb:Ljava/net/Proxy;

    .line 228
    iget-object v0, p1, Lokhttp3/z$a;->protocols:Ljava/util/List;

    iput-object v0, p0, Lokhttp3/z;->protocols:Ljava/util/List;

    .line 229
    iget-object v0, p1, Lokhttp3/z$a;->connectionSpecs:Ljava/util/List;

    iput-object v0, p0, Lokhttp3/z;->connectionSpecs:Ljava/util/List;

    .line 230
    iget-object v0, p1, Lokhttp3/z$a;->interceptors:Ljava/util/List;

    invoke-static {v0}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z;->interceptors:Ljava/util/List;

    .line 231
    iget-object v0, p1, Lokhttp3/z$a;->dXK:Ljava/util/List;

    invoke-static {v0}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z;->dXK:Ljava/util/List;

    .line 232
    iget-object v0, p1, Lokhttp3/z$a;->dXL:Lokhttp3/r$a;

    iput-object v0, p0, Lokhttp3/z;->dXL:Lokhttp3/r$a;

    .line 233
    iget-object v0, p1, Lokhttp3/z$a;->proxySelector:Ljava/net/ProxySelector;

    iput-object v0, p0, Lokhttp3/z;->proxySelector:Ljava/net/ProxySelector;

    .line 234
    iget-object v0, p1, Lokhttp3/z$a;->cookieJar:Lokhttp3/n;

    iput-object v0, p0, Lokhttp3/z;->cookieJar:Lokhttp3/n;

    .line 235
    iget-object v0, p1, Lokhttp3/z$a;->dXM:Lokhttp3/c;

    iput-object v0, p0, Lokhttp3/z;->dXM:Lokhttp3/c;

    .line 236
    iget-object v0, p1, Lokhttp3/z$a;->dSY:Lokhttp3/internal/cache/InternalCache;

    iput-object v0, p0, Lokhttp3/z;->dSY:Lokhttp3/internal/cache/InternalCache;

    .line 237
    iget-object v0, p1, Lokhttp3/z$a;->dSQ:Ljavax/net/SocketFactory;

    iput-object v0, p0, Lokhttp3/z;->dSQ:Ljavax/net/SocketFactory;

    .line 240
    iget-object v0, p0, Lokhttp3/z;->connectionSpecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lokhttp3/l;

    if-nez v2, :cond_1

    .line 241
    invoke-virtual {v3}, Lokhttp3/l;->aRU()Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    .line 244
    :cond_2
    iget-object v0, p1, Lokhttp3/z$a;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v0, :cond_4

    if-nez v2, :cond_3

    goto :goto_1

    .line 248
    :cond_3
    invoke-static {}, Lokhttp3/internal/Util;->platformTrustManager()Ljavax/net/ssl/X509TrustManager;

    move-result-object v0

    .line 249
    invoke-static {v0}, Lokhttp3/z;->a(Ljavax/net/ssl/X509TrustManager;)Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    iput-object v1, p0, Lokhttp3/z;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    .line 250
    invoke-static {v0}, Lokhttp3/internal/tls/CertificateChainCleaner;->get(Ljavax/net/ssl/X509TrustManager;)Lokhttp3/internal/tls/CertificateChainCleaner;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    goto :goto_2

    .line 245
    :cond_4
    :goto_1
    iget-object v0, p1, Lokhttp3/z$a;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    iput-object v0, p0, Lokhttp3/z;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    .line 246
    iget-object v0, p1, Lokhttp3/z$a;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    iput-object v0, p0, Lokhttp3/z;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    .line 253
    :goto_2
    iget-object v0, p0, Lokhttp3/z;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v0, :cond_5

    .line 254
    invoke-static {}, Lokhttp3/internal/platform/Platform;->get()Lokhttp3/internal/platform/Platform;

    move-result-object v0

    iget-object v1, p0, Lokhttp3/z;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {v0, v1}, Lokhttp3/internal/platform/Platform;->configureSslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 257
    :cond_5
    iget-object v0, p1, Lokhttp3/z$a;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    iput-object v0, p0, Lokhttp3/z;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    .line 258
    iget-object v0, p1, Lokhttp3/z$a;->dST:Lokhttp3/g;

    iget-object v1, p0, Lokhttp3/z;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    invoke-virtual {v0, v1}, Lokhttp3/g;->a(Lokhttp3/internal/tls/CertificateChainCleaner;)Lokhttp3/g;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z;->dST:Lokhttp3/g;

    .line 260
    iget-object v0, p1, Lokhttp3/z$a;->dSR:Lokhttp3/b;

    iput-object v0, p0, Lokhttp3/z;->dSR:Lokhttp3/b;

    .line 261
    iget-object v0, p1, Lokhttp3/z$a;->dXN:Lokhttp3/b;

    iput-object v0, p0, Lokhttp3/z;->dXN:Lokhttp3/b;

    .line 262
    iget-object v0, p1, Lokhttp3/z$a;->connectionPool:Lokhttp3/k;

    iput-object v0, p0, Lokhttp3/z;->connectionPool:Lokhttp3/k;

    .line 263
    iget-object v0, p1, Lokhttp3/z$a;->dSP:Lokhttp3/q;

    iput-object v0, p0, Lokhttp3/z;->dSP:Lokhttp3/q;

    .line 264
    iget-boolean v0, p1, Lokhttp3/z$a;->dXO:Z

    iput-boolean v0, p0, Lokhttp3/z;->dXO:Z

    .line 265
    iget-boolean v0, p1, Lokhttp3/z$a;->dXP:Z

    iput-boolean v0, p0, Lokhttp3/z;->dXP:Z

    .line 266
    iget-boolean v0, p1, Lokhttp3/z$a;->dXQ:Z

    iput-boolean v0, p0, Lokhttp3/z;->dXQ:Z

    .line 267
    iget v0, p1, Lokhttp3/z$a;->connectTimeout:I

    iput v0, p0, Lokhttp3/z;->connectTimeout:I

    .line 268
    iget v0, p1, Lokhttp3/z$a;->readTimeout:I

    iput v0, p0, Lokhttp3/z;->readTimeout:I

    .line 269
    iget v0, p1, Lokhttp3/z$a;->writeTimeout:I

    iput v0, p0, Lokhttp3/z;->writeTimeout:I

    .line 270
    iget p1, p1, Lokhttp3/z$a;->dXR:I

    iput p1, p0, Lokhttp3/z;->dXR:I

    .line 272
    iget-object p1, p0, Lokhttp3/z;->interceptors:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 275
    iget-object p1, p0, Lokhttp3/z;->dXK:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return-void

    .line 276
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Null network interceptor: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/z;->dXK:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 273
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Null interceptor: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/z;->interceptors:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static a(Ljavax/net/ssl/X509TrustManager;)Ljavax/net/ssl/SSLSocketFactory;
    .locals 3

    .line 282
    :try_start_0
    invoke-static {}, Lokhttp3/internal/platform/Platform;->get()Lokhttp3/internal/platform/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/internal/platform/Platform;->getSSLContext()Ljavax/net/ssl/SSLContext;

    move-result-object v0

    const/4 v1, 0x1

    .line 283
    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1, p0}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 284
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "No System TLS"

    .line 286
    invoke-static {v0, p0}, Lokhttp3/internal/Util;->assertionError(Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/AssertionError;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public a(Lokhttp3/ab;Lokhttp3/ah;)Lokhttp3/ag;
    .locals 7

    .line 419
    new-instance v6, Lokhttp3/internal/ws/RealWebSocket;

    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    iget v0, p0, Lokhttp3/z;->dXR:I

    int-to-long v4, v0

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lokhttp3/internal/ws/RealWebSocket;-><init>(Lokhttp3/ab;Lokhttp3/ah;Ljava/util/Random;J)V

    .line 420
    invoke-virtual {v6, p0}, Lokhttp3/internal/ws/RealWebSocket;->connect(Lokhttp3/z;)V

    return-object v6
.end method

.method public a(Lokhttp3/ab;)Lokhttp3/e;
    .locals 1

    const/4 v0, 0x0

    .line 412
    invoke-static {p0, p1, v0}, Lokhttp3/aa;->a(Lokhttp3/z;Lokhttp3/ab;Z)Lokhttp3/aa;

    move-result-object p1

    return-object p1
.end method

.method public aRg()Lokhttp3/q;
    .locals 1

    .line 331
    iget-object v0, p0, Lokhttp3/z;->dSP:Lokhttp3/q;

    return-object v0
.end method

.method public aRh()Ljavax/net/SocketFactory;
    .locals 1

    .line 335
    iget-object v0, p0, Lokhttp3/z;->dSQ:Ljavax/net/SocketFactory;

    return-object v0
.end method

.method public aRi()Lokhttp3/b;
    .locals 1

    .line 355
    iget-object v0, p0, Lokhttp3/z;->dSR:Lokhttp3/b;

    return-object v0
.end method

.method public aRj()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lokhttp3/Protocol;",
            ">;"
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lokhttp3/z;->protocols:Ljava/util/List;

    return-object v0
.end method

.method public aRk()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lokhttp3/l;",
            ">;"
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lokhttp3/z;->connectionSpecs:Ljava/util/List;

    return-object v0
.end method

.method public aRl()Ljava/net/ProxySelector;
    .locals 1

    .line 315
    iget-object v0, p0, Lokhttp3/z;->proxySelector:Ljava/net/ProxySelector;

    return-object v0
.end method

.method public aRm()Ljava/net/Proxy;
    .locals 1

    .line 311
    iget-object v0, p0, Lokhttp3/z;->bxb:Ljava/net/Proxy;

    return-object v0
.end method

.method public aRn()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    .line 339
    iget-object v0, p0, Lokhttp3/z;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public aRo()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .line 343
    iget-object v0, p0, Lokhttp3/z;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method

.method public aRp()Lokhttp3/g;
    .locals 1

    .line 347
    iget-object v0, p0, Lokhttp3/z;->dST:Lokhttp3/g;

    return-object v0
.end method

.method public aTj()I
    .locals 1

    .line 307
    iget v0, p0, Lokhttp3/z;->dXR:I

    return v0
.end method

.method public aTk()Lokhttp3/n;
    .locals 1

    .line 319
    iget-object v0, p0, Lokhttp3/z;->cookieJar:Lokhttp3/n;

    return-object v0
.end method

.method public aTl()Lokhttp3/c;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 323
    iget-object v0, p0, Lokhttp3/z;->dXM:Lokhttp3/c;

    return-object v0
.end method

.method aTm()Lokhttp3/internal/cache/InternalCache;
    .locals 1

    .line 327
    iget-object v0, p0, Lokhttp3/z;->dXM:Lokhttp3/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lokhttp3/z;->dXM:Lokhttp3/c;

    iget-object v0, v0, Lokhttp3/c;->dSY:Lokhttp3/internal/cache/InternalCache;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lokhttp3/z;->dSY:Lokhttp3/internal/cache/InternalCache;

    :goto_0
    return-object v0
.end method

.method public aTn()Lokhttp3/b;
    .locals 1

    .line 351
    iget-object v0, p0, Lokhttp3/z;->dXN:Lokhttp3/b;

    return-object v0
.end method

.method public aTo()Lokhttp3/k;
    .locals 1

    .line 359
    iget-object v0, p0, Lokhttp3/z;->connectionPool:Lokhttp3/k;

    return-object v0
.end method

.method public aTp()Z
    .locals 1

    .line 363
    iget-boolean v0, p0, Lokhttp3/z;->dXO:Z

    return v0
.end method

.method public aTq()Z
    .locals 1

    .line 367
    iget-boolean v0, p0, Lokhttp3/z;->dXP:Z

    return v0
.end method

.method public aTr()Z
    .locals 1

    .line 371
    iget-boolean v0, p0, Lokhttp3/z;->dXQ:Z

    return v0
.end method

.method public aTs()Lokhttp3/p;
    .locals 1

    .line 375
    iget-object v0, p0, Lokhttp3/z;->dXJ:Lokhttp3/p;

    return-object v0
.end method

.method public aTt()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lokhttp3/w;",
            ">;"
        }
    .end annotation

    .line 392
    iget-object v0, p0, Lokhttp3/z;->interceptors:Ljava/util/List;

    return-object v0
.end method

.method public aTu()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lokhttp3/w;",
            ">;"
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lokhttp3/z;->dXK:Ljava/util/List;

    return-object v0
.end method

.method public aTv()Lokhttp3/r$a;
    .locals 1

    .line 405
    iget-object v0, p0, Lokhttp3/z;->dXL:Lokhttp3/r$a;

    return-object v0
.end method

.method public aTw()Lokhttp3/z$a;
    .locals 1

    .line 425
    new-instance v0, Lokhttp3/z$a;

    invoke-direct {v0, p0}, Lokhttp3/z$a;-><init>(Lokhttp3/z;)V

    return-object v0
.end method

.method public connectTimeoutMillis()I
    .locals 1

    .line 292
    iget v0, p0, Lokhttp3/z;->connectTimeout:I

    return v0
.end method

.method public readTimeoutMillis()I
    .locals 1

    .line 297
    iget v0, p0, Lokhttp3/z;->readTimeout:I

    return v0
.end method

.method public writeTimeoutMillis()I
    .locals 1

    .line 302
    iget v0, p0, Lokhttp3/z;->writeTimeout:I

    return v0
.end method
