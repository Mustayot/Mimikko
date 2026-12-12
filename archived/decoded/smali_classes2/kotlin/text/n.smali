.class public final Lkotlin/text/n;
.super Ljava/lang/Object;
.source "Regex.kt"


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
        "\u0000>\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\r\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u001c\n\u0000\u001a-\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0014\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003*\u0008\u0012\u0004\u0012\u0002H\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0082\u0008\u001a\u001e\u0010\u0007\u001a\u0004\u0018\u00010\u0008*\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000cH\u0002\u001a\u0016\u0010\r\u001a\u0004\u0018\u00010\u0008*\u00020\t2\u0006\u0010\u000b\u001a\u00020\u000cH\u0002\u001a\u000c\u0010\u000e\u001a\u00020\u000f*\u00020\u0010H\u0002\u001a\u0014\u0010\u000e\u001a\u00020\u000f*\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0006H\u0002\u001a\u0012\u0010\u0012\u001a\u00020\u0006*\u0008\u0012\u0004\u0012\u00020\u00030\u0013H\u0002\u00a8\u0006\u0014"
    }
    aMD = {
        "fromInt",
        "",
        "T",
        "Lkotlin/text/FlagEnum;",
        "",
        "value",
        "",
        "findNext",
        "Lkotlin/text/MatchResult;",
        "Ljava/util/regex/Matcher;",
        "from",
        "input",
        "",
        "matchEntire",
        "range",
        "Lkotlin/ranges/IntRange;",
        "Ljava/util/regex/MatchResult;",
        "groupIndex",
        "toInt",
        "",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method private static final a(Ljava/util/regex/MatchResult;)Ldef/cbx;
    .locals 1
    .param p0    # Ljava/util/regex/MatchResult;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 284
    invoke-interface {p0}, Ljava/util/regex/MatchResult;->start()I

    move-result v0

    invoke-interface {p0}, Ljava/util/regex/MatchResult;->end()I

    move-result p0

    invoke-static {v0, p0}, Ldef/ccb;->cA(II)Ldef/cbx;

    move-result-object p0

    return-object p0
.end method

.method private static final a(Ljava/util/regex/MatchResult;I)Ldef/cbx;
    .locals 1
    .param p0    # Ljava/util/regex/MatchResult;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 285
    invoke-interface {p0, p1}, Ljava/util/regex/MatchResult;->start(I)I

    move-result v0

    invoke-interface {p0, p1}, Ljava/util/regex/MatchResult;->end(I)I

    move-result p0

    invoke-static {v0, p0}, Ldef/ccb;->cA(II)Ldef/cbx;

    move-result-object p0

    return-object p0
.end method

.method private static final a(Ljava/util/regex/Matcher;ILjava/lang/CharSequence;)Lkotlin/text/k;
    .locals 0
    .param p0    # Ljava/util/regex/Matcher;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 233
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->find(I)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Lkotlin/text/l;

    invoke-direct {p1, p0, p2}, Lkotlin/text/l;-><init>(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V

    move-object p0, p1

    check-cast p0, Lkotlin/text/k;

    :goto_0
    return-object p0
.end method

.method private static final a(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)Lkotlin/text/k;
    .locals 1
    .param p0    # Ljava/util/regex/Matcher;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 237
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lkotlin/text/l;

    invoke-direct {v0, p0, p1}, Lkotlin/text/l;-><init>(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V

    move-object p0, v0

    check-cast p0, Lkotlin/text/k;

    :goto_0
    return-object p0
.end method

.method private static final aK(Ljava/lang/Iterable;)I
    .locals 2
    .param p0    # Ljava/lang/Iterable;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lkotlin/text/g;",
            ">;)I"
        }
    .end annotation

    .line 288
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/text/g;

    .line 30
    invoke-interface {v1}, Lkotlin/text/g;->getValue()I

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static final synthetic aL(Ljava/lang/Iterable;)I
    .locals 0
    .param p0    # Ljava/lang/Iterable;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 1
    invoke-static {p0}, Lkotlin/text/n;->aK(Ljava/lang/Iterable;)I

    move-result p0

    return p0
.end method

.method public static final synthetic b(Ljava/util/regex/MatchResult;)Ldef/cbx;
    .locals 0
    .param p0    # Ljava/util/regex/MatchResult;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    .line 1
    invoke-static {p0}, Lkotlin/text/n;->a(Ljava/util/regex/MatchResult;)Ldef/cbx;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Ljava/util/regex/MatchResult;I)Ldef/cbx;
    .locals 0
    .param p0    # Ljava/util/regex/MatchResult;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    .line 1
    invoke-static {p0, p1}, Lkotlin/text/n;->a(Ljava/util/regex/MatchResult;I)Ldef/cbx;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Ljava/util/regex/Matcher;ILjava/lang/CharSequence;)Lkotlin/text/k;
    .locals 0
    .param p0    # Ljava/util/regex/Matcher;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/lang/CharSequence;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation

    .line 1
    invoke-static {p0, p1, p2}, Lkotlin/text/n;->a(Ljava/util/regex/Matcher;ILjava/lang/CharSequence;)Lkotlin/text/k;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)Lkotlin/text/k;
    .locals 0
    .param p0    # Ljava/util/regex/Matcher;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation

    .line 1
    invoke-static {p0, p1}, Lkotlin/text/n;->a(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)Lkotlin/text/k;

    move-result-object p0

    return-object p0
.end method

.method private static final sd(I)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;:",
            "Lkotlin/text/g;",
            ">(I)",
            "Ljava/util/Set<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "T"

    const/4 v1, 0x4

    .line 32
    invoke-static {v1, v0}, Ldef/bzs;->C(ILjava/lang/String;)V

    const-class v0, Ljava/lang/Enum;

    invoke-static {v0}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 33
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Lkotlin/text/n$b;

    invoke-direct {v2, p0}, Lkotlin/text/n$b;-><init>(I)V

    check-cast v2, Ldef/bxp;

    invoke-static {v1, v2}, Lkotlin/collections/t;->b(Ljava/lang/Iterable;Ldef/bxp;)Z

    .line 32
    check-cast v0, Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    const-string v0, "Collections.unmodifiable\u2026 == it.value }\n        })"

    invoke-static {p0, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
