.class public Ldef/bag;
.super Ljava/lang/Object;
.source "ConvertUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aP(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 23
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    invoke-static {p0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p0

    sget-object v0, Ldef/-$$Lambda$bag$bYjHkZmxPQ3mWo189u33Aim5Zy0;->INSTANCE:Ldef/-$$Lambda$bag$bYjHkZmxPQ3mWo189u33Aim5Zy0;

    .line 27
    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p0

    sget-object v0, Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;->INSTANCE:Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;

    .line 28
    invoke-virtual {p0, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p0

    .line 29
    invoke-virtual {p0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic f(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Lcom/android/launcher3/e;
    .locals 0

    .line 28
    check-cast p0, Lcom/android/launcher3/e;

    return-object p0
.end method

.method private static synthetic g(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Z
    .locals 0

    .line 27
    instance-of p0, p0, Lcom/android/launcher3/e;

    return p0
.end method

.method public static synthetic lambda$2XaLkJZ8f62W9VHjx_0FTdSymSU(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Lcom/android/launcher3/e;
    .locals 0

    invoke-static {p0}, Ldef/bag;->f(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Lcom/android/launcher3/e;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$bYjHkZmxPQ3mWo189u33Aim5Zy0(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Z
    .locals 0

    invoke-static {p0}, Ldef/bag;->g(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Z

    move-result p0

    return p0
.end method
