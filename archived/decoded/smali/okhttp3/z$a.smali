.class public final Lokhttp3/z$a;
.super Ljava/lang/Object;
.source "OkHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/z;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field bxb:Ljava/net/Proxy;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field connectTimeout:I

.field connectionPool:Lokhttp3/k;

.field connectionSpecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/l;",
            ">;"
        }
    .end annotation
.end field

.field cookieJar:Lokhttp3/n;

.field dSP:Lokhttp3/q;

.field dSQ:Ljavax/net/SocketFactory;

.field dSR:Lokhttp3/b;

.field dSS:Ljavax/net/ssl/SSLSocketFactory;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field dST:Lokhttp3/g;

.field dSY:Lokhttp3/internal/cache/InternalCache;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field dTN:Lokhttp3/internal/tls/CertificateChainCleaner;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field dXJ:Lokhttp3/p;

.field final dXK:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/w;",
            ">;"
        }
    .end annotation
.end field

.field dXL:Lokhttp3/r$a;

.field dXM:Lokhttp3/c;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field dXN:Lokhttp3/b;

.field dXO:Z

.field dXP:Z

.field dXQ:Z

.field dXR:I

.field hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field final interceptors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/w;",
            ">;"
        }
    .end annotation
.end field

.field protocols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/Protocol;",
            ">;"
        }
    .end annotation
.end field

.field proxySelector:Ljava/net/ProxySelector;

.field readTimeout:I

.field writeTimeout:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 457
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 433
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lokhttp3/z$a;->interceptors:Ljava/util/List;

    .line 434
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lokhttp3/z$a;->dXK:Ljava/util/List;

    .line 458
    new-instance v0, Lokhttp3/p;

    invoke-direct {v0}, Lokhttp3/p;-><init>()V

    iput-object v0, p0, Lokhttp3/z$a;->dXJ:Lokhttp3/p;

    .line 459
    sget-object v0, Lokhttp3/z;->dXH:Ljava/util/List;

    iput-object v0, p0, Lokhttp3/z$a;->protocols:Ljava/util/List;

    .line 460
    sget-object v0, Lokhttp3/z;->dXI:Ljava/util/List;

    iput-object v0, p0, Lokhttp3/z$a;->connectionSpecs:Ljava/util/List;

    .line 461
    sget-object v0, Lokhttp3/r;->dWN:Lokhttp3/r;

    invoke-static {v0}, Lokhttp3/r;->a(Lokhttp3/r;)Lokhttp3/r$a;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z$a;->dXL:Lokhttp3/r$a;

    .line 462
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z$a;->proxySelector:Ljava/net/ProxySelector;

    .line 463
    sget-object v0, Lokhttp3/n;->dWF:Lokhttp3/n;

    iput-object v0, p0, Lokhttp3/z$a;->cookieJar:Lokhttp3/n;

    .line 464
    invoke-static {}, Ljavax/net/SocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/z$a;->dSQ:Ljavax/net/SocketFactory;

    .line 465
    sget-object v0, Lokhttp3/internal/tls/OkHostnameVerifier;->INSTANCE:Lokhttp3/internal/tls/OkHostnameVerifier;

    iput-object v0, p0, Lokhttp3/z$a;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    .line 466
    sget-object v0, Lokhttp3/g;->dTL:Lokhttp3/g;

    iput-object v0, p0, Lokhttp3/z$a;->dST:Lokhttp3/g;

    .line 467
    sget-object v0, Lokhttp3/b;->dSU:Lokhttp3/b;

    iput-object v0, p0, Lokhttp3/z$a;->dSR:Lokhttp3/b;

    .line 468
    sget-object v0, Lokhttp3/b;->dSU:Lokhttp3/b;

    iput-object v0, p0, Lokhttp3/z$a;->dXN:Lokhttp3/b;

    .line 469
    new-instance v0, Lokhttp3/k;

    invoke-direct {v0}, Lokhttp3/k;-><init>()V

    iput-object v0, p0, Lokhttp3/z$a;->connectionPool:Lokhttp3/k;

    .line 470
    sget-object v0, Lokhttp3/q;->dWM:Lokhttp3/q;

    iput-object v0, p0, Lokhttp3/z$a;->dSP:Lokhttp3/q;

    const/4 v0, 0x1

    .line 471
    iput-boolean v0, p0, Lokhttp3/z$a;->dXO:Z

    .line 472
    iput-boolean v0, p0, Lokhttp3/z$a;->dXP:Z

    .line 473
    iput-boolean v0, p0, Lokhttp3/z$a;->dXQ:Z

    const/16 v0, 0x2710

    .line 474
    iput v0, p0, Lokhttp3/z$a;->connectTimeout:I

    .line 475
    iput v0, p0, Lokhttp3/z$a;->readTimeout:I

    .line 476
    iput v0, p0, Lokhttp3/z$a;->writeTimeout:I

    const/4 v0, 0x0

    .line 477
    iput v0, p0, Lokhttp3/z$a;->dXR:I

    return-void
.end method

.method constructor <init>(Lokhttp3/z;)V
    .locals 2

    .line 480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 433
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lokhttp3/z$a;->interceptors:Ljava/util/List;

    .line 434
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lokhttp3/z$a;->dXK:Ljava/util/List;

    .line 481
    iget-object v0, p1, Lokhttp3/z;->dXJ:Lokhttp3/p;

    iput-object v0, p0, Lokhttp3/z$a;->dXJ:Lokhttp3/p;

    .line 482
    iget-object v0, p1, Lokhttp3/z;->bxb:Ljava/net/Proxy;

    iput-object v0, p0, Lokhttp3/z$a;->bxb:Ljava/net/Proxy;

    .line 483
    iget-object v0, p1, Lokhttp3/z;->protocols:Ljava/util/List;

    iput-object v0, p0, Lokhttp3/z$a;->protocols:Ljava/util/List;

    .line 484
    iget-object v0, p1, Lokhttp3/z;->connectionSpecs:Ljava/util/List;

    iput-object v0, p0, Lokhttp3/z$a;->connectionSpecs:Ljava/util/List;

    .line 485
    iget-object v0, p0, Lokhttp3/z$a;->interceptors:Ljava/util/List;

    iget-object v1, p1, Lokhttp3/z;->interceptors:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 486
    iget-object v0, p0, Lokhttp3/z$a;->dXK:Ljava/util/List;

    iget-object v1, p1, Lokhttp3/z;->dXK:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 487
    iget-object v0, p1, Lokhttp3/z;->dXL:Lokhttp3/r$a;

    iput-object v0, p0, Lokhttp3/z$a;->dXL:Lokhttp3/r$a;

    .line 488
    iget-object v0, p1, Lokhttp3/z;->proxySelector:Ljava/net/ProxySelector;

    iput-object v0, p0, Lokhttp3/z$a;->proxySelector:Ljava/net/ProxySelector;

    .line 489
    iget-object v0, p1, Lokhttp3/z;->cookieJar:Lokhttp3/n;

    iput-object v0, p0, Lokhttp3/z$a;->cookieJar:Lokhttp3/n;

    .line 490
    iget-object v0, p1, Lokhttp3/z;->dSY:Lokhttp3/internal/cache/InternalCache;

    iput-object v0, p0, Lokhttp3/z$a;->dSY:Lokhttp3/internal/cache/InternalCache;

    .line 491
    iget-object v0, p1, Lokhttp3/z;->dXM:Lokhttp3/c;

    iput-object v0, p0, Lokhttp3/z$a;->dXM:Lokhttp3/c;

    .line 492
    iget-object v0, p1, Lokhttp3/z;->dSQ:Ljavax/net/SocketFactory;

    iput-object v0, p0, Lokhttp3/z$a;->dSQ:Ljavax/net/SocketFactory;

    .line 493
    iget-object v0, p1, Lokhttp3/z;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    iput-object v0, p0, Lokhttp3/z$a;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    .line 494
    iget-object v0, p1, Lokhttp3/z;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    iput-object v0, p0, Lokhttp3/z$a;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    .line 495
    iget-object v0, p1, Lokhttp3/z;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    iput-object v0, p0, Lokhttp3/z$a;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    .line 496
    iget-object v0, p1, Lokhttp3/z;->dST:Lokhttp3/g;

    iput-object v0, p0, Lokhttp3/z$a;->dST:Lokhttp3/g;

    .line 497
    iget-object v0, p1, Lokhttp3/z;->dSR:Lokhttp3/b;

    iput-object v0, p0, Lokhttp3/z$a;->dSR:Lokhttp3/b;

    .line 498
    iget-object v0, p1, Lokhttp3/z;->dXN:Lokhttp3/b;

    iput-object v0, p0, Lokhttp3/z$a;->dXN:Lokhttp3/b;

    .line 499
    iget-object v0, p1, Lokhttp3/z;->connectionPool:Lokhttp3/k;

    iput-object v0, p0, Lokhttp3/z$a;->connectionPool:Lokhttp3/k;

    .line 500
    iget-object v0, p1, Lokhttp3/z;->dSP:Lokhttp3/q;

    iput-object v0, p0, Lokhttp3/z$a;->dSP:Lokhttp3/q;

    .line 501
    iget-boolean v0, p1, Lokhttp3/z;->dXO:Z

    iput-boolean v0, p0, Lokhttp3/z$a;->dXO:Z

    .line 502
    iget-boolean v0, p1, Lokhttp3/z;->dXP:Z

    iput-boolean v0, p0, Lokhttp3/z$a;->dXP:Z

    .line 503
    iget-boolean v0, p1, Lokhttp3/z;->dXQ:Z

    iput-boolean v0, p0, Lokhttp3/z$a;->dXQ:Z

    .line 504
    iget v0, p1, Lokhttp3/z;->connectTimeout:I

    iput v0, p0, Lokhttp3/z$a;->connectTimeout:I

    .line 505
    iget v0, p1, Lokhttp3/z;->readTimeout:I

    iput v0, p0, Lokhttp3/z$a;->readTimeout:I

    .line 506
    iget v0, p1, Lokhttp3/z;->writeTimeout:I

    iput v0, p0, Lokhttp3/z$a;->writeTimeout:I

    .line 507
    iget p1, p1, Lokhttp3/z;->dXR:I

    iput p1, p0, Lokhttp3/z$a;->dXR:I

    return-void
.end method


# virtual methods
.method public a(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;
    .locals 1

    const-string v0, "timeout"

    .line 519
    invoke-static {v0, p1, p2, p3}, Lokhttp3/internal/Util;->checkDuration(Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)I

    move-result p1

    iput p1, p0, Lokhttp3/z$a;->connectTimeout:I

    return-object p0
.end method

.method public a(Ljava/net/ProxySelector;)Lokhttp3/z$a;
    .locals 0

    .line 589
    iput-object p1, p0, Lokhttp3/z$a;->proxySelector:Ljava/net/ProxySelector;

    return-object p0
.end method

.method public a(Ljavax/net/SocketFactory;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 639
    iput-object p1, p0, Lokhttp3/z$a;->dSQ:Ljavax/net/SocketFactory;

    return-object p0

    .line 638
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "socketFactory == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 706
    iput-object p1, p0, Lokhttp3/z$a;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-object p0

    .line 705
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "hostnameVerifier == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 654
    iput-object p1, p0, Lokhttp3/z$a;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    .line 655
    invoke-static {}, Lokhttp3/internal/platform/Platform;->get()Lokhttp3/internal/platform/Platform;

    move-result-object v0

    invoke-virtual {v0, p1}, Lokhttp3/internal/platform/Platform;->buildCertificateChainCleaner(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/internal/tls/CertificateChainCleaner;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/z$a;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    return-object p0

    .line 653
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "sslSocketFactory == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/z$a;
    .locals 0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 693
    iput-object p1, p0, Lokhttp3/z$a;->dSS:Ljavax/net/ssl/SSLSocketFactory;

    .line 694
    invoke-static {p2}, Lokhttp3/internal/tls/CertificateChainCleaner;->get(Ljavax/net/ssl/X509TrustManager;)Lokhttp3/internal/tls/CertificateChainCleaner;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/z$a;->dTN:Lokhttp3/internal/tls/CertificateChainCleaner;

    return-object p0

    .line 692
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "trustManager == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 691
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "sslSocketFactory == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/b;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 729
    iput-object p1, p0, Lokhttp3/z$a;->dXN:Lokhttp3/b;

    return-object p0

    .line 728
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "authenticator == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/c;)Lokhttp3/z$a;
    .locals 0
    .param p1    # Lokhttp3/c;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 613
    iput-object p1, p0, Lokhttp3/z$a;->dXM:Lokhttp3/c;

    const/4 p1, 0x0

    .line 614
    iput-object p1, p0, Lokhttp3/z$a;->dSY:Lokhttp3/internal/cache/InternalCache;

    return-object p0
.end method

.method public a(Lokhttp3/g;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 717
    iput-object p1, p0, Lokhttp3/z$a;->dST:Lokhttp3/g;

    return-object p0

    .line 716
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "certificatePinner == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/k;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 752
    iput-object p1, p0, Lokhttp3/z$a;->connectionPool:Lokhttp3/k;

    return-object p0

    .line 751
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "connectionPool == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/n;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 601
    iput-object p1, p0, Lokhttp3/z$a;->cookieJar:Lokhttp3/n;

    return-object p0

    .line 600
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "cookieJar == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/p;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 801
    iput-object p1, p0, Lokhttp3/z$a;->dXJ:Lokhttp3/p;

    return-object p0

    .line 800
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "dispatcher == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/q;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 625
    iput-object p1, p0, Lokhttp3/z$a;->dSP:Lokhttp3/q;

    return-object p0

    .line 624
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "dns == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/r$a;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 922
    iput-object p1, p0, Lokhttp3/z$a;->dXL:Lokhttp3/r$a;

    return-object p0

    .line 920
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "eventListenerFactory == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/w;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 881
    iget-object v0, p0, Lokhttp3/z$a;->interceptors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 880
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "interceptor == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method a(Lokhttp3/internal/cache/InternalCache;)V
    .locals 0
    .param p1    # Lokhttp3/internal/cache/InternalCache;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 607
    iput-object p1, p0, Lokhttp3/z$a;->dSY:Lokhttp3/internal/cache/InternalCache;

    const/4 p1, 0x0

    .line 608
    iput-object p1, p0, Lokhttp3/z$a;->dXM:Lokhttp3/c;

    return-void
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

    .line 876
    iget-object v0, p0, Lokhttp3/z$a;->interceptors:Ljava/util/List;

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

    .line 891
    iget-object v0, p0, Lokhttp3/z$a;->dXK:Ljava/util/List;

    return-object v0
.end method

.method public aTx()Lokhttp3/z;
    .locals 1

    .line 927
    new-instance v0, Lokhttp3/z;

    invoke-direct {v0, p0}, Lokhttp3/z;-><init>(Lokhttp3/z$a;)V

    return-object v0
.end method

.method public b(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;
    .locals 1

    const-string v0, "timeout"

    .line 534
    invoke-static {v0, p1, p2, p3}, Lokhttp3/internal/Util;->checkDuration(Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)I

    move-result p1

    iput p1, p0, Lokhttp3/z$a;->readTimeout:I

    return-object p0
.end method

.method public b(Lokhttp3/b;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 741
    iput-object p1, p0, Lokhttp3/z$a;->dSR:Lokhttp3/b;

    return-object p0

    .line 740
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "proxyAuthenticator == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Lokhttp3/r;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 908
    invoke-static {p1}, Lokhttp3/r;->a(Lokhttp3/r;)Lokhttp3/r$a;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/z$a;->dXL:Lokhttp3/r$a;

    return-object p0

    .line 907
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "eventListener == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Lokhttp3/w;)Lokhttp3/z$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 896
    iget-object v0, p0, Lokhttp3/z$a;->dXK:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 895
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "interceptor == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;
    .locals 1

    const-string v0, "timeout"

    .line 548
    invoke-static {v0, p1, p2, p3}, Lokhttp3/internal/Util;->checkDuration(Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)I

    move-result p1

    iput p1, p0, Lokhttp3/z$a;->writeTimeout:I

    return-object p0
.end method

.method public c(Ljava/net/Proxy;)Lokhttp3/z$a;
    .locals 0
    .param p1    # Ljava/net/Proxy;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 576
    iput-object p1, p0, Lokhttp3/z$a;->bxb:Ljava/net/Proxy;

    return-object p0
.end method

.method public ch(Ljava/util/List;)Lokhttp3/z$a;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lokhttp3/Protocol;",
            ">;)",
            "Lokhttp3/z$a;"
        }
    .end annotation

    .line 838
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 841
    sget-object p1, Lokhttp3/Protocol;->H2_PRIOR_KNOWLEDGE:Lokhttp3/Protocol;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    .line 842
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 843
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "protocols must contain h2_prior_knowledge or http/1.1: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 846
    :cond_1
    :goto_0
    sget-object p1, Lokhttp3/Protocol;->H2_PRIOR_KNOWLEDGE:Lokhttp3/Protocol;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x1

    if-gt p1, v1, :cond_2

    goto :goto_1

    .line 847
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "protocols containing h2_prior_knowledge cannot use other protocols: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 850
    :cond_3
    :goto_1
    sget-object p1, Lokhttp3/Protocol;->HTTP_1_0:Lokhttp3/Protocol;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 853
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 858
    sget-object p1, Lokhttp3/Protocol;->SPDY_3:Lokhttp3/Protocol;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 861
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/z$a;->protocols:Ljava/util/List;

    return-object p0

    .line 854
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "protocols must not contain null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 851
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "protocols must not contain http/1.0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public ci(Ljava/util/List;)Lokhttp3/z$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lokhttp3/l;",
            ">;)",
            "Lokhttp3/z$a;"
        }
    .end annotation

    .line 866
    invoke-static {p1}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/z$a;->connectionSpecs:Ljava/util/List;

    return-object p0
.end method

.method public d(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;
    .locals 1

    const-string v0, "interval"

    .line 566
    invoke-static {v0, p1, p2, p3}, Lokhttp3/internal/Util;->checkDuration(Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)I

    move-result p1

    iput p1, p0, Lokhttp3/z$a;->dXR:I

    return-object p0
.end method

.method public gG(Z)Lokhttp3/z$a;
    .locals 0

    .line 763
    iput-boolean p1, p0, Lokhttp3/z$a;->dXO:Z

    return-object p0
.end method

.method public gH(Z)Lokhttp3/z$a;
    .locals 0

    .line 769
    iput-boolean p1, p0, Lokhttp3/z$a;->dXP:Z

    return-object p0
.end method

.method public gI(Z)Lokhttp3/z$a;
    .locals 0

    .line 792
    iput-boolean p1, p0, Lokhttp3/z$a;->dXQ:Z

    return-object p0
.end method
