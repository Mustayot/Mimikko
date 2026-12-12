.class public final Ldef/cbs$a;
.super Ljava/lang/Object;
.source "Ranges.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cbs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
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
    k = 0x3
.end annotation


# direct methods
.method public static a(Ldef/cbs;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>(",
            "Ldef/cbs<",
            "TT;>;)Z"
        }
    .end annotation

    .line 15
    invoke-interface {p0}, Ldef/cbs;->aPw()Ljava/lang/Comparable;

    move-result-object v0

    invoke-interface {p0}, Ldef/cbs;->aPy()Ljava/lang/Comparable;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Ldef/cbs;->i(Ljava/lang/Comparable;Ljava/lang/Comparable;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static a(Ldef/cbs;Ljava/lang/Comparable;)Z
    .locals 1
    .param p1    # Ljava/lang/Comparable;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>(",
            "Ldef/cbs<",
            "TT;>;TT;)Z"
        }
    .end annotation

    const-string v0, "value"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-interface {p0}, Ldef/cbs;->aPw()Ljava/lang/Comparable;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ldef/cbs;->i(Ljava/lang/Comparable;Ljava/lang/Comparable;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ldef/cbs;->aPy()Ljava/lang/Comparable;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ldef/cbs;->i(Ljava/lang/Comparable;Ljava/lang/Comparable;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
