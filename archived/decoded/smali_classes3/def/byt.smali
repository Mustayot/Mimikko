.class public final Ldef/byt;
.super Ljava/lang/Object;
.source "ArrayIterators.kt"


# annotations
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
        "\u0000F\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0019\n\u0002\u0018\u0002\n\u0002\u0010\u0013\n\u0002\u0018\u0002\n\u0002\u0010\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0015\n\u0002\u0018\u0002\n\u0002\u0010\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0017\n\u0000\u001a\u000e\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u000e\u0010\u0000\u001a\u00020\u00042\u0006\u0010\u0002\u001a\u00020\u0005\u001a\u000e\u0010\u0000\u001a\u00020\u00062\u0006\u0010\u0002\u001a\u00020\u0007\u001a\u000e\u0010\u0000\u001a\u00020\u00082\u0006\u0010\u0002\u001a\u00020\t\u001a\u000e\u0010\u0000\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u000b\u001a\u000e\u0010\u0000\u001a\u00020\u000c2\u0006\u0010\u0002\u001a\u00020\r\u001a\u000e\u0010\u0000\u001a\u00020\u000e2\u0006\u0010\u0002\u001a\u00020\u000f\u001a\u000e\u0010\u0000\u001a\u00020\u00102\u0006\u0010\u0002\u001a\u00020\u0011\u00a8\u0006\u0012"
    }
    aMD = {
        "iterator",
        "Lkotlin/collections/BooleanIterator;",
        "array",
        "",
        "Lkotlin/collections/ByteIterator;",
        "",
        "Lkotlin/collections/CharIterator;",
        "",
        "Lkotlin/collections/DoubleIterator;",
        "",
        "Lkotlin/collections/FloatIterator;",
        "",
        "Lkotlin/collections/IntIterator;",
        "",
        "Lkotlin/collections/LongIterator;",
        "",
        "Lkotlin/collections/ShortIterator;",
        "",
        "kotlin-runtime"
    }
    k = 0x2
.end annotation


# direct methods
.method public static final L([Z)Lkotlin/collections/q;
    .locals 1
    .param p0    # [Z
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    new-instance v0, Ldef/byl;

    invoke-direct {v0, p0}, Ldef/byl;-><init>([Z)V

    check-cast v0, Lkotlin/collections/q;

    return-object v0
.end method

.method public static final S([C)Lkotlin/collections/s;
    .locals 1
    .param p0    # [C
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    new-instance v0, Ldef/byn;

    invoke-direct {v0, p0}, Ldef/byn;-><init>([C)V

    check-cast v0, Lkotlin/collections/s;

    return-object v0
.end method

.method public static final W([S)Lkotlin/collections/be;
    .locals 1
    .param p0    # [S
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    new-instance v0, Ldef/byv;

    invoke-direct {v0, p0}, Ldef/byv;-><init>([S)V

    check-cast v0, Lkotlin/collections/be;

    return-object v0
.end method

.method public static final X([D)Lkotlin/collections/aa;
    .locals 1
    .param p0    # [D
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    new-instance v0, Ldef/byo;

    invoke-direct {v0, p0}, Ldef/byo;-><init>([D)V

    check-cast v0, Lkotlin/collections/aa;

    return-object v0
.end method

.method public static final ab([J)Lkotlin/collections/am;
    .locals 1
    .param p0    # [J
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    new-instance v0, Ldef/byu;

    invoke-direct {v0, p0}, Ldef/byu;-><init>([J)V

    check-cast v0, Lkotlin/collections/am;

    return-object v0
.end method

.method public static final ae([F)Lkotlin/collections/af;
    .locals 1
    .param p0    # [F
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    new-instance v0, Ldef/byp;

    invoke-direct {v0, p0}, Ldef/byp;-><init>([F)V

    check-cast v0, Lkotlin/collections/af;

    return-object v0
.end method

.method public static final ao([I)Lkotlin/collections/al;
    .locals 1
    .param p0    # [I
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    new-instance v0, Ldef/byq;

    invoke-direct {v0, p0}, Ldef/byq;-><init>([I)V

    check-cast v0, Lkotlin/collections/al;

    return-object v0
.end method

.method public static final be([B)Lkotlin/collections/r;
    .locals 1
    .param p0    # [B
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    new-instance v0, Ldef/bym;

    invoke-direct {v0, p0}, Ldef/bym;-><init>([B)V

    check-cast v0, Lkotlin/collections/r;

    return-object v0
.end method
