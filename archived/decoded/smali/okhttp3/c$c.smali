.class final Lokhttp3/c$c;
.super Ljava/lang/Object;
.source "Cache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "c"
.end annotation


# static fields
.field private static final dTs:Ljava/lang/String;

.field private static final dTt:Ljava/lang/String;


# instance fields
.field private final code:I

.field private final dTu:Lokhttp3/u;

.field private final dTv:Ljava/lang/String;

.field private final dTw:Lokhttp3/u;

.field private final handshake:Lokhttp3/t;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final message:Ljava/lang/String;

.field private final protocol:Lokhttp3/Protocol;

.field private final receivedResponseMillis:J

.field private final sentRequestMillis:J

.field private final url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lokhttp3/internal/platform/Platform;->get()Lokhttp3/internal/platform/Platform;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/internal/platform/Platform;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-Sent-Millis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lokhttp3/c$c;->dTs:Ljava/lang/String;

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lokhttp3/internal/platform/Platform;->get()Lokhttp3/internal/platform/Platform;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/internal/platform/Platform;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-Received-Millis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lokhttp3/c$c;->dTt:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ldef/ceb;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 540
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 542
    :try_start_0
    invoke-static {p1}, Ldef/cds;->e(Ldef/ceb;)Ldef/cdh;

    move-result-object v0

    .line 543
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lokhttp3/c$c;->url:Ljava/lang/String;

    .line 544
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lokhttp3/c$c;->dTv:Ljava/lang/String;

    .line 545
    new-instance v1, Lokhttp3/u$a;

    invoke-direct {v1}, Lokhttp3/u$a;-><init>()V

    .line 546
    invoke-static {v0}, Lokhttp3/c;->a(Ldef/cdh;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    .line 548
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lokhttp3/u$a;->oh(Ljava/lang/String;)Lokhttp3/u$a;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 550
    :cond_0
    invoke-virtual {v1}, Lokhttp3/u$a;->aSD()Lokhttp3/u;

    move-result-object v1

    iput-object v1, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    .line 552
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lokhttp3/internal/http/StatusLine;->parse(Ljava/lang/String;)Lokhttp3/internal/http/StatusLine;

    move-result-object v1

    .line 553
    iget-object v2, v1, Lokhttp3/internal/http/StatusLine;->protocol:Lokhttp3/Protocol;

    iput-object v2, p0, Lokhttp3/c$c;->protocol:Lokhttp3/Protocol;

    .line 554
    iget v2, v1, Lokhttp3/internal/http/StatusLine;->code:I

    iput v2, p0, Lokhttp3/c$c;->code:I

    .line 555
    iget-object v1, v1, Lokhttp3/internal/http/StatusLine;->message:Ljava/lang/String;

    iput-object v1, p0, Lokhttp3/c$c;->message:Ljava/lang/String;

    .line 556
    new-instance v1, Lokhttp3/u$a;

    invoke-direct {v1}, Lokhttp3/u$a;-><init>()V

    .line 557
    invoke-static {v0}, Lokhttp3/c;->a(Ldef/cdh;)I

    move-result v2

    :goto_1
    if-ge v3, v2, :cond_1

    .line 559
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lokhttp3/u$a;->oh(Ljava/lang/String;)Lokhttp3/u$a;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 561
    :cond_1
    sget-object v2, Lokhttp3/c$c;->dTs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lokhttp3/u$a;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 562
    sget-object v3, Lokhttp3/c$c;->dTt:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lokhttp3/u$a;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 563
    sget-object v4, Lokhttp3/c$c;->dTs:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lokhttp3/u$a;->oj(Ljava/lang/String;)Lokhttp3/u$a;

    .line 564
    sget-object v4, Lokhttp3/c$c;->dTt:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lokhttp3/u$a;->oj(Ljava/lang/String;)Lokhttp3/u$a;

    const-wide/16 v4, 0x0

    if-eqz v2, :cond_2

    .line 566
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_2

    :cond_2
    move-wide v6, v4

    .line 567
    :goto_2
    iput-wide v6, p0, Lokhttp3/c$c;->sentRequestMillis:J

    if-eqz v3, :cond_3

    .line 569
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 570
    :cond_3
    iput-wide v4, p0, Lokhttp3/c$c;->receivedResponseMillis:J

    .line 571
    invoke-virtual {v1}, Lokhttp3/u$a;->aSD()Lokhttp3/u;

    move-result-object v1

    iput-object v1, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    .line 573
    invoke-direct {p0}, Lokhttp3/c$c;->aRv()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 574
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v1

    .line 575
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_5

    .line 578
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v1

    .line 579
    invoke-static {v1}, Lokhttp3/i;->nW(Ljava/lang/String;)Lokhttp3/i;

    move-result-object v1

    .line 580
    invoke-direct {p0, v0}, Lokhttp3/c$c;->b(Ldef/cdh;)Ljava/util/List;

    move-result-object v2

    .line 581
    invoke-direct {p0, v0}, Lokhttp3/c$c;->b(Ldef/cdh;)Ljava/util/List;

    move-result-object v3

    .line 582
    invoke-interface {v0}, Ldef/cdh;->aUa()Z

    move-result v4

    if-nez v4, :cond_4

    .line 583
    invoke-interface {v0}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/TlsVersion;->forJavaName(Ljava/lang/String;)Lokhttp3/TlsVersion;

    move-result-object v0

    goto :goto_3

    .line 584
    :cond_4
    sget-object v0, Lokhttp3/TlsVersion;->SSL_3_0:Lokhttp3/TlsVersion;

    .line 585
    :goto_3
    invoke-static {v0, v1, v2, v3}, Lokhttp3/t;->a(Lokhttp3/TlsVersion;Lokhttp3/i;Ljava/util/List;Ljava/util/List;)Lokhttp3/t;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    goto :goto_4

    .line 576
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expected \"\" but was \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    const/4 v0, 0x0

    .line 587
    iput-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 590
    :goto_4
    invoke-interface {p1}, Ldef/ceb;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Ldef/ceb;->close()V

    throw v0
.end method

.method constructor <init>(Lokhttp3/ad;)V
    .locals 2

    .line 594
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 595
    invoke-virtual {p1}, Lokhttp3/ad;->request()Lokhttp3/ab;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ab;->aRf()Lokhttp3/v;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/v;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->url:Ljava/lang/String;

    .line 596
    invoke-static {p1}, Lokhttp3/internal/http/HttpHeaders;->varyHeaders(Lokhttp3/ad;)Lokhttp3/u;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    .line 597
    invoke-virtual {p1}, Lokhttp3/ad;->request()Lokhttp3/ab;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ab;->method()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->dTv:Ljava/lang/String;

    .line 598
    invoke-virtual {p1}, Lokhttp3/ad;->protocol()Lokhttp3/Protocol;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->protocol:Lokhttp3/Protocol;

    .line 599
    invoke-virtual {p1}, Lokhttp3/ad;->code()I

    move-result v0

    iput v0, p0, Lokhttp3/c$c;->code:I

    .line 600
    invoke-virtual {p1}, Lokhttp3/ad;->message()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->message:Ljava/lang/String;

    .line 601
    invoke-virtual {p1}, Lokhttp3/ad;->headers()Lokhttp3/u;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    .line 602
    invoke-virtual {p1}, Lokhttp3/ad;->handshake()Lokhttp3/t;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    .line 603
    invoke-virtual {p1}, Lokhttp3/ad;->aTQ()J

    move-result-wide v0

    iput-wide v0, p0, Lokhttp3/c$c;->sentRequestMillis:J

    .line 604
    invoke-virtual {p1}, Lokhttp3/ad;->aTR()J

    move-result-wide v0

    iput-wide v0, p0, Lokhttp3/c$c;->receivedResponseMillis:J

    return-void
.end method

.method private a(Ldef/cdg;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cdg;",
            "Ljava/util/List<",
            "Ljava/security/cert/Certificate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 679
    :try_start_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-interface {p1, v0, v1}, Ldef/cdg;->dO(J)Ldef/cdg;

    move-result-object v0

    const/16 v1, 0xa

    .line 680
    invoke-interface {v0, v1}, Ldef/cdg;->sC(I)Ldef/cdg;

    const/4 v0, 0x0

    .line 681
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    if-ge v0, v2, :cond_0

    .line 682
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/security/cert/Certificate;

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v3

    .line 683
    invoke-static {v3}, Ldef/cdi;->of([B)Ldef/cdi;

    move-result-object v3

    invoke-virtual {v3}, Ldef/cdi;->base64()Ljava/lang/String;

    move-result-object v3

    .line 684
    invoke-interface {p1, v3}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v3

    .line 685
    invoke-interface {v3, v1}, Ldef/cdg;->sC(I)Ldef/cdg;
    :try_end_0
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 688
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/security/cert/CertificateEncodingException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private aRv()Z
    .locals 2

    .line 654
    iget-object v0, p0, Lokhttp3/c$c;->url:Ljava/lang/String;

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private b(Ldef/cdh;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cdh;",
            ")",
            "Ljava/util/List<",
            "Ljava/security/cert/Certificate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 658
    invoke-static {p1}, Lokhttp3/c;->a(Ldef/cdh;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 659
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    :try_start_0
    const-string v1, "X.509"

    .line 662
    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v1

    .line 663
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 665
    invoke-interface {p1}, Ldef/cdh;->aUk()Ljava/lang/String;

    move-result-object v4

    .line 666
    new-instance v5, Ldef/cdf;

    invoke-direct {v5}, Ldef/cdf;-><init>()V

    .line 667
    invoke-static {v4}, Ldef/cdi;->decodeBase64(Ljava/lang/String;)Ldef/cdi;

    move-result-object v4

    invoke-virtual {v5, v4}, Ldef/cdf;->a(Ldef/cdi;)Ldef/cdf;

    .line 668
    invoke-virtual {v5}, Ldef/cdf;->aUb()Ljava/io/InputStream;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v2

    :catch_0
    move-exception p1

    .line 672
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/security/cert/CertificateException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a(Lokhttp3/internal/cache/DiskLruCache$Snapshot;)Lokhttp3/ad;
    .locals 5

    .line 699
    iget-object v0, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    const-string v1, "Content-Type"

    invoke-virtual {v0, v1}, Lokhttp3/u;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 700
    iget-object v1, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    const-string v2, "Content-Length"

    invoke-virtual {v1, v2}, Lokhttp3/u;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 701
    new-instance v2, Lokhttp3/ab$a;

    invoke-direct {v2}, Lokhttp3/ab$a;-><init>()V

    iget-object v3, p0, Lokhttp3/c$c;->url:Ljava/lang/String;

    .line 702
    invoke-virtual {v2, v3}, Lokhttp3/ab$a;->oQ(Ljava/lang/String;)Lokhttp3/ab$a;

    move-result-object v2

    iget-object v3, p0, Lokhttp3/c$c;->dTv:Ljava/lang/String;

    const/4 v4, 0x0

    .line 703
    invoke-virtual {v2, v3, v4}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object v2

    iget-object v3, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    .line 704
    invoke-virtual {v2, v3}, Lokhttp3/ab$a;->c(Lokhttp3/u;)Lokhttp3/ab$a;

    move-result-object v2

    .line 705
    invoke-virtual {v2}, Lokhttp3/ab$a;->build()Lokhttp3/ab;

    move-result-object v2

    .line 706
    new-instance v3, Lokhttp3/ad$a;

    invoke-direct {v3}, Lokhttp3/ad$a;-><init>()V

    .line 707
    invoke-virtual {v3, v2}, Lokhttp3/ad$a;->b(Lokhttp3/ab;)Lokhttp3/ad$a;

    move-result-object v2

    iget-object v3, p0, Lokhttp3/c$c;->protocol:Lokhttp3/Protocol;

    .line 708
    invoke-virtual {v2, v3}, Lokhttp3/ad$a;->a(Lokhttp3/Protocol;)Lokhttp3/ad$a;

    move-result-object v2

    iget v3, p0, Lokhttp3/c$c;->code:I

    .line 709
    invoke-virtual {v2, v3}, Lokhttp3/ad$a;->sp(I)Lokhttp3/ad$a;

    move-result-object v2

    iget-object v3, p0, Lokhttp3/c$c;->message:Ljava/lang/String;

    .line 710
    invoke-virtual {v2, v3}, Lokhttp3/ad$a;->oS(Ljava/lang/String;)Lokhttp3/ad$a;

    move-result-object v2

    iget-object v3, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    .line 711
    invoke-virtual {v2, v3}, Lokhttp3/ad$a;->d(Lokhttp3/u;)Lokhttp3/ad$a;

    move-result-object v2

    new-instance v3, Lokhttp3/c$b;

    invoke-direct {v3, p1, v0, v1}, Lokhttp3/c$b;-><init>(Lokhttp3/internal/cache/DiskLruCache$Snapshot;Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    invoke-virtual {v2, v3}, Lokhttp3/ad$a;->a(Lokhttp3/ae;)Lokhttp3/ad$a;

    move-result-object p1

    iget-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    .line 713
    invoke-virtual {p1, v0}, Lokhttp3/ad$a;->a(Lokhttp3/t;)Lokhttp3/ad$a;

    move-result-object p1

    iget-wide v0, p0, Lokhttp3/c$c;->sentRequestMillis:J

    .line 714
    invoke-virtual {p1, v0, v1}, Lokhttp3/ad$a;->dy(J)Lokhttp3/ad$a;

    move-result-object p1

    iget-wide v0, p0, Lokhttp3/c$c;->receivedResponseMillis:J

    .line 715
    invoke-virtual {p1, v0, v1}, Lokhttp3/ad$a;->dz(J)Lokhttp3/ad$a;

    move-result-object p1

    .line 716
    invoke-virtual {p1}, Lokhttp3/ad$a;->aTS()Lokhttp3/ad;

    move-result-object p1

    return-object p1
.end method

.method public a(Lokhttp3/ab;Lokhttp3/ad;)Z
    .locals 2

    .line 693
    iget-object v0, p0, Lokhttp3/c$c;->url:Ljava/lang/String;

    invoke-virtual {p1}, Lokhttp3/ab;->aRf()Lokhttp3/v;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/v;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lokhttp3/c$c;->dTv:Ljava/lang/String;

    .line 694
    invoke-virtual {p1}, Lokhttp3/ab;->method()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    .line 695
    invoke-static {p2, v0, p1}, Lokhttp3/internal/http/HttpHeaders;->varyMatches(Lokhttp3/ad;Lokhttp3/u;Lokhttp3/ab;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public b(Lokhttp3/internal/cache/DiskLruCache$Editor;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 608
    invoke-virtual {p1, v0}, Lokhttp3/internal/cache/DiskLruCache$Editor;->newSink(I)Ldef/cea;

    move-result-object p1

    invoke-static {p1}, Ldef/cds;->f(Ldef/cea;)Ldef/cdg;

    move-result-object p1

    .line 610
    iget-object v1, p0, Lokhttp3/c$c;->url:Ljava/lang/String;

    invoke-interface {p1, v1}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v1

    const/16 v2, 0xa

    .line 611
    invoke-interface {v1, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 612
    iget-object v1, p0, Lokhttp3/c$c;->dTv:Ljava/lang/String;

    invoke-interface {p1, v1}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v1

    .line 613
    invoke-interface {v1, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 614
    iget-object v1, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    invoke-virtual {v1}, Lokhttp3/u;->size()I

    move-result v1

    int-to-long v3, v1

    invoke-interface {p1, v3, v4}, Ldef/cdg;->dO(J)Ldef/cdg;

    move-result-object v1

    .line 615
    invoke-interface {v1, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 616
    iget-object v1, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    invoke-virtual {v1}, Lokhttp3/u;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 617
    iget-object v4, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    invoke-virtual {v4, v3}, Lokhttp3/u;->sh(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v4

    const-string v5, ": "

    .line 618
    invoke-interface {v4, v5}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v4

    iget-object v5, p0, Lokhttp3/c$c;->dTu:Lokhttp3/u;

    .line 619
    invoke-virtual {v5, v3}, Lokhttp3/u;->sj(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v4

    .line 620
    invoke-interface {v4, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 623
    :cond_0
    new-instance v1, Lokhttp3/internal/http/StatusLine;

    iget-object v3, p0, Lokhttp3/c$c;->protocol:Lokhttp3/Protocol;

    iget v4, p0, Lokhttp3/c$c;->code:I

    iget-object v5, p0, Lokhttp3/c$c;->message:Ljava/lang/String;

    invoke-direct {v1, v3, v4, v5}, Lokhttp3/internal/http/StatusLine;-><init>(Lokhttp3/Protocol;ILjava/lang/String;)V

    invoke-virtual {v1}, Lokhttp3/internal/http/StatusLine;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v1

    .line 624
    invoke-interface {v1, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 625
    iget-object v1, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    invoke-virtual {v1}, Lokhttp3/u;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    int-to-long v3, v1

    invoke-interface {p1, v3, v4}, Ldef/cdg;->dO(J)Ldef/cdg;

    move-result-object v1

    .line 626
    invoke-interface {v1, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 627
    iget-object v1, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    invoke-virtual {v1}, Lokhttp3/u;->size()I

    move-result v1

    :goto_1
    if-ge v0, v1, :cond_1

    .line 628
    iget-object v3, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    invoke-virtual {v3, v0}, Lokhttp3/u;->sh(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v3

    const-string v4, ": "

    .line 629
    invoke-interface {v3, v4}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v3

    iget-object v4, p0, Lokhttp3/c$c;->dTw:Lokhttp3/u;

    .line 630
    invoke-virtual {v4, v0}, Lokhttp3/u;->sj(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v3

    .line 631
    invoke-interface {v3, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 633
    :cond_1
    sget-object v0, Lokhttp3/c$c;->dTs:Ljava/lang/String;

    invoke-interface {p1, v0}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v0

    const-string v1, ": "

    .line 634
    invoke-interface {v0, v1}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v0

    iget-wide v3, p0, Lokhttp3/c$c;->sentRequestMillis:J

    .line 635
    invoke-interface {v0, v3, v4}, Ldef/cdg;->dO(J)Ldef/cdg;

    move-result-object v0

    .line 636
    invoke-interface {v0, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 637
    sget-object v0, Lokhttp3/c$c;->dTt:Ljava/lang/String;

    invoke-interface {p1, v0}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v0

    const-string v1, ": "

    .line 638
    invoke-interface {v0, v1}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v0

    iget-wide v3, p0, Lokhttp3/c$c;->receivedResponseMillis:J

    .line 639
    invoke-interface {v0, v3, v4}, Ldef/cdg;->dO(J)Ldef/cdg;

    move-result-object v0

    .line 640
    invoke-interface {v0, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 642
    invoke-direct {p0}, Lokhttp3/c$c;->aRv()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 643
    invoke-interface {p1, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 644
    iget-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    invoke-virtual {v0}, Lokhttp3/t;->aSu()Lokhttp3/i;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/i;->javaName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v0

    .line 645
    invoke-interface {v0, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 646
    iget-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    invoke-virtual {v0}, Lokhttp3/t;->aSv()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lokhttp3/c$c;->a(Ldef/cdg;Ljava/util/List;)V

    .line 647
    iget-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    invoke-virtual {v0}, Lokhttp3/t;->aSx()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lokhttp3/c$c;->a(Ldef/cdg;Ljava/util/List;)V

    .line 648
    iget-object v0, p0, Lokhttp3/c$c;->handshake:Lokhttp3/t;

    invoke-virtual {v0}, Lokhttp3/t;->aSt()Lokhttp3/TlsVersion;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/TlsVersion;->javaName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/cdg;->oW(Ljava/lang/String;)Ldef/cdg;

    move-result-object v0

    invoke-interface {v0, v2}, Ldef/cdg;->sC(I)Ldef/cdg;

    .line 650
    :cond_2
    invoke-interface {p1}, Ldef/cdg;->close()V

    return-void
.end method
