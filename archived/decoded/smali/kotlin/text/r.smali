.class Lkotlin/text/r;
.super Lkotlin/text/q;
.source "RegexExtensions.kt"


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
        "\u0000\u001c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0087\u0008\u001a\r\u0010\u0000\u001a\u00020\u0001*\u00020\u0003H\u0087\u0008\u001a\u001b\u0010\u0000\u001a\u00020\u0001*\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0087\u0008\u001a\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0006H\u0087\u0008\u00a8\u0006\u0008"
    }
    aMD = {
        "toRegex",
        "Lkotlin/text/Regex;",
        "Ljava/util/regex/Pattern;",
        "",
        "options",
        "",
        "Lkotlin/text/RegexOption;",
        "option",
        "kotlin-stdlib"
    }
    aME = "kotlin/text/StringsKt"
    aMG = 0x1
    k = 0x5
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lkotlin/text/q;-><init>()V

    return-void
.end method

.method private static final a(Ljava/lang/String;Lkotlin/text/RegexOption;)Lkotlin/text/m;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 16
    new-instance v0, Lkotlin/text/m;

    invoke-direct {v0, p0, p1}, Lkotlin/text/m;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    return-object v0
.end method

.method private static final a(Ljava/util/regex/Pattern;)Lkotlin/text/m;
    .locals 1
    .param p0    # Ljava/util/regex/Pattern;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 31
    new-instance v0, Lkotlin/text/m;

    invoke-direct {v0, p0}, Lkotlin/text/m;-><init>(Ljava/util/regex/Pattern;)V

    return-object v0
.end method

.method private static final b(Ljava/lang/String;Ljava/util/Set;)Lkotlin/text/m;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lkotlin/text/RegexOption;",
            ">;)",
            "Lkotlin/text/m;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 22
    new-instance v0, Lkotlin/text/m;

    invoke-direct {v0, p0, p1}, Lkotlin/text/m;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    return-object v0
.end method

.method private static final nu(Ljava/lang/String;)Lkotlin/text/m;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 10
    new-instance v0, Lkotlin/text/m;

    invoke-direct {v0, p0}, Lkotlin/text/m;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
