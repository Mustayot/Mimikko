.class public final Lkotlin/k;
.super Ljava/lang/Object;
.source "Lateinit.kt"


# annotations
.annotation build Ldef/bwz;
    name = "LateinitKt"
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\"#\u0010\u0000\u001a\u00020\u0001*\u0006\u0012\u0002\u0008\u00030\u00028\u00c6\u0002X\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0003\u0010\u0004\u001a\u0004\u0008\u0000\u0010\u0005\u00a8\u0006\u0006"
    }
    aMD = {
        "isInitialized",
        "",
        "Lkotlin/reflect/KProperty0;",
        "isInitialized$annotations",
        "(Lkotlin/reflect/KProperty0;)V",
        "(Lkotlin/reflect/KProperty0;)Z",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method public static synthetic a(Lkotlin/reflect/l;)V
    .locals 0
    .annotation build Lkotlin/ad;
        aMJ = "1.2"
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    return-void
.end method

.method private static final b(Lkotlin/reflect/l;)Z
    .locals 1
    .param p0    # Lkotlin/reflect/l;
        .annotation build Ldef/cka;
        .end annotation

        .annotation build Lkotlin/internal/a;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/reflect/l<",
            "*>;)Z"
        }
    .end annotation

    .line 18
    new-instance p0, Lkotlin/u;

    const-string v0, "Implementation is intrinsic"

    invoke-direct {p0, v0}, Lkotlin/u;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Throwable;

    throw p0
.end method
