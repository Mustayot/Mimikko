.class public final Lkotlin/m;
.super Ljava/lang/Object;
.source "Lazy.kt"


# annotations
.annotation build Ldef/bwz;
    name = "LazyKt"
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
        "\u0000&\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\"\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0004H\u0007\u001a,\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0004H\u0007\u001a*\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u0006\u0010\u0007\u001a\u00020\u00082\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0004H\u0007\u001a\u001f\u0010\t\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u0006\u0010\n\u001a\u0002H\u0002\u00a2\u0006\u0002\u0010\u000b\u001a4\u0010\u000c\u001a\u0002H\u0002\"\u0004\u0008\u0000\u0010\u0002*\u0008\u0012\u0004\u0012\u0002H\u00020\u00012\u0008\u0010\r\u001a\u0004\u0018\u00010\u00062\n\u0010\u000e\u001a\u0006\u0012\u0002\u0008\u00030\u000fH\u0087\n\u00a2\u0006\u0002\u0010\u0010\u00a8\u0006\u0011"
    }
    aMD = {
        "lazy",
        "Lkotlin/Lazy;",
        "T",
        "initializer",
        "Lkotlin/Function0;",
        "lock",
        "",
        "mode",
        "Lkotlin/LazyThreadSafetyMode;",
        "lazyOf",
        "value",
        "(Ljava/lang/Object;)Lkotlin/Lazy;",
        "getValue",
        "thisRef",
        "property",
        "Lkotlin/reflect/KProperty;",
        "(Lkotlin/Lazy;Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method private static final a(Lkotlin/l;Ljava/lang/Object;Lkotlin/reflect/k;)Ljava/lang/Object;
    .locals 0
    .param p0    # Lkotlin/l;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lkotlin/l<",
            "+TT;>;",
            "Ljava/lang/Object;",
            "Lkotlin/reflect/k<",
            "*>;)TT;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    const-string p1, "$receiver"

    invoke-static {p0, p1}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-interface {p0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Ldef/bxo;)Lkotlin/l;
    .locals 3
    .param p0    # Ldef/bxo;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bxo<",
            "+TT;>;)",
            "Lkotlin/l<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "initializer"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    new-instance v0, Lkotlin/aj;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2, v1}, Lkotlin/aj;-><init>(Ldef/bxo;Ljava/lang/Object;ILdef/bzf;)V

    check-cast v0, Lkotlin/l;

    return-object v0
.end method

.method public static final a(Ljava/lang/Object;Ldef/bxo;)Lkotlin/l;
    .locals 1
    .param p0    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p1    # Ldef/bxo;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ldef/bxo<",
            "+TT;>;)",
            "Lkotlin/l<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "initializer"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    new-instance v0, Lkotlin/aj;

    invoke-direct {v0, p1, p0}, Lkotlin/aj;-><init>(Ldef/bxo;Ljava/lang/Object;)V

    check-cast v0, Lkotlin/l;

    return-object v0
.end method

.method public static final a(Lkotlin/LazyThreadSafetyMode;Ldef/bxo;)Lkotlin/l;
    .locals 2
    .param p0    # Lkotlin/LazyThreadSafetyMode;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p1    # Ldef/bxo;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lkotlin/LazyThreadSafetyMode;",
            "Ldef/bxo<",
            "+TT;>;)",
            "Lkotlin/l<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initializer"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    sget-object v0, Lkotlin/n;->dBf:[I

    invoke-virtual {p0}, Lkotlin/LazyThreadSafetyMode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    .line 57
    new-instance p0, Lkotlin/t;

    invoke-direct {p0}, Lkotlin/t;-><init>()V

    throw p0

    :pswitch_0
    new-instance p0, Lkotlin/ar;

    invoke-direct {p0, p1}, Lkotlin/ar;-><init>(Ldef/bxo;)V

    check-cast p0, Lkotlin/l;

    goto :goto_0

    .line 56
    :pswitch_1
    new-instance p0, Lkotlin/ac;

    invoke-direct {p0, p1}, Lkotlin/ac;-><init>(Ldef/bxo;)V

    check-cast p0, Lkotlin/l;

    goto :goto_0

    .line 55
    :pswitch_2
    new-instance p0, Lkotlin/aj;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0, v1}, Lkotlin/aj;-><init>(Ldef/bxo;Ljava/lang/Object;ILdef/bzf;)V

    check-cast p0, Lkotlin/l;

    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final cP(Ljava/lang/Object;)Lkotlin/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Lkotlin/l<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 28
    new-instance v0, Lkotlin/h;

    invoke-direct {v0, p0}, Lkotlin/h;-><init>(Ljava/lang/Object;)V

    check-cast v0, Lkotlin/l;

    return-object v0
.end method
