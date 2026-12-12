.class public final Ldef/ccz;
.super Ljava/lang/Object;
.source "Streams.kt"


# annotations
.annotation build Ldef/bwz;
    name = "StreamsKt"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000.\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000\u001a\u0012\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u0007\u001a\u0012\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0001*\u00020\u0005H\u0007\u001a\u0012\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0001*\u00020\u0007H\u0007\u001a\u001e\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00080\u0001\"\u0004\u0008\u0000\u0010\u0008*\u0008\u0012\u0004\u0012\u0002H\u00080\tH\u0007\u001a\u001e\u0010\n\u001a\u0008\u0012\u0004\u0012\u0002H\u00080\t\"\u0004\u0008\u0000\u0010\u0008*\u0008\u0012\u0004\u0012\u0002H\u00080\u0001H\u0007\u001a\u0012\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u000c*\u00020\u0003H\u0007\u001a\u0012\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u000c*\u00020\u0005H\u0007\u001a\u0012\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000c*\u00020\u0007H\u0007\u001a\u001e\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u0002H\u00080\u000c\"\u0004\u0008\u0000\u0010\u0008*\u0008\u0012\u0004\u0012\u0002H\u00080\tH\u0007\u00a8\u0006\r"
    }
    aMD = {
        "asSequence",
        "Lkotlin/sequences/Sequence;",
        "",
        "Ljava/util/stream/DoubleStream;",
        "",
        "Ljava/util/stream/IntStream;",
        "",
        "Ljava/util/stream/LongStream;",
        "T",
        "Ljava/util/stream/Stream;",
        "asStream",
        "toList",
        "",
        "kotlin-stdlib-jdk8"
    }
    aMF = "kotlin.streams"
    k = 0x2
.end annotation


# direct methods
.method public static final W(Ldef/ccq;)Ljava/util/stream/Stream;
    .locals 2
    .param p0    # Ldef/ccq;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ccq<",
            "+TT;>;)",
            "Ljava/util/stream/Stream<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    new-instance v0, Ldef/ccz$e;

    invoke-direct {v0, p0}, Ldef/ccz$e;-><init>(Ldef/ccq;)V

    check-cast v0, Ljava/util/function/Supplier;

    const/16 p0, 0x10

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/function/Supplier;IZ)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, "StreamSupport.stream({ S\u2026literator.ORDERED, false)"

    invoke-static {p0, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final a(Ljava/util/stream/DoubleStream;)Ldef/ccq;
    .locals 1
    .param p0    # Ljava/util/stream/DoubleStream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/DoubleStream;",
            ")",
            "Ldef/ccq<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    new-instance v0, Ldef/ccz$d;

    invoke-direct {v0, p0}, Ldef/ccz$d;-><init>(Ljava/util/stream/DoubleStream;)V

    check-cast v0, Ldef/ccq;

    return-object v0
.end method

.method public static final a(Ljava/util/stream/IntStream;)Ldef/ccq;
    .locals 1
    .param p0    # Ljava/util/stream/IntStream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/IntStream;",
            ")",
            "Ldef/ccq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    new-instance v0, Ldef/ccz$b;

    invoke-direct {v0, p0}, Ldef/ccz$b;-><init>(Ljava/util/stream/IntStream;)V

    check-cast v0, Ldef/ccq;

    return-object v0
.end method

.method public static final a(Ljava/util/stream/LongStream;)Ldef/ccq;
    .locals 1
    .param p0    # Ljava/util/stream/LongStream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/LongStream;",
            ")",
            "Ldef/ccq<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v0, Ldef/ccz$c;

    invoke-direct {v0, p0}, Ldef/ccz$c;-><init>(Ljava/util/stream/LongStream;)V

    check-cast v0, Ldef/ccq;

    return-object v0
.end method

.method public static final a(Ljava/util/stream/Stream;)Ldef/ccq;
    .locals 1
    .param p0    # Ljava/util/stream/Stream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Stream<",
            "TT;>;)",
            "Ldef/ccq<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance v0, Ldef/ccz$a;

    invoke-direct {v0, p0}, Ldef/ccz$a;-><init>(Ljava/util/stream/Stream;)V

    check-cast v0, Ldef/ccq;

    return-object v0
.end method

.method public static final b(Ljava/util/stream/DoubleStream;)Ljava/util/List;
    .locals 1
    .param p0    # Ljava/util/stream/DoubleStream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/DoubleStream;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    invoke-interface {p0}, Ljava/util/stream/DoubleStream;->toArray()[D

    move-result-object p0

    const-string v0, "toArray()"

    invoke-static {p0, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lkotlin/collections/l;->x([D)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Ljava/util/stream/IntStream;)Ljava/util/List;
    .locals 1
    .param p0    # Ljava/util/stream/IntStream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/IntStream;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    const-string v0, "toArray()"

    invoke-static {p0, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lkotlin/collections/l;->O([I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Ljava/util/stream/LongStream;)Ljava/util/List;
    .locals 1
    .param p0    # Ljava/util/stream/LongStream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/LongStream;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-interface {p0}, Ljava/util/stream/LongStream;->toArray()[J

    move-result-object p0

    const-string v0, "toArray()"

    invoke-static {p0, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lkotlin/collections/l;->C([J)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Ljava/util/stream/Stream;)Ljava/util/List;
    .locals 1
    .param p0    # Ljava/util/stream/Stream;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Stream<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "collect(Collectors.toList<T>())"

    invoke-static {p0, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/util/List;

    return-object p0
.end method
