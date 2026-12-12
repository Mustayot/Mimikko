.class public Ldef/cko;
.super Ljava/lang/Object;
.source "MarkerFactory.java"


# static fields
.field static efm:Ldef/ckj;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 71
    :try_start_0
    invoke-static {}, Ldef/cko;->bay()Ldef/ckj;

    move-result-object v0

    sput-object v0, Ldef/cko;->efm:Ldef/ckj;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "Unexpected failure while binding MarkerFactory"

    .line 76
    invoke-static {v1, v0}, Ldef/clb;->l(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 73
    :catch_1
    new-instance v0, Ldef/ckr;

    invoke-direct {v0}, Ldef/ckr;-><init>()V

    sput-object v0, Ldef/cko;->efm:Ldef/ckj;

    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bay()Ldef/ckj;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoClassDefFoundError;
        }
    .end annotation

    .line 61
    :try_start_0
    invoke-static {}, Ldef/clg;->baX()Ldef/clg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clg;->baY()Ldef/ckj;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 64
    :catch_0
    sget-object v0, Ldef/clg;->egd:Ldef/clg;

    invoke-virtual {v0}, Ldef/clg;->baY()Ldef/ckj;

    move-result-object v0

    return-object v0
.end method

.method public static baz()Ldef/ckj;
    .locals 1

    .line 112
    sget-object v0, Ldef/cko;->efm:Ldef/ckj;

    return-object v0
.end method

.method public static pH(Ljava/lang/String;)Ldef/ckn;
    .locals 1

    .line 89
    sget-object v0, Ldef/cko;->efm:Ldef/ckj;

    invoke-interface {v0, p0}, Ldef/ckj;->pH(Ljava/lang/String;)Ldef/ckn;

    move-result-object p0

    return-object p0
.end method

.method public static pK(Ljava/lang/String;)Ldef/ckn;
    .locals 1

    .line 100
    sget-object v0, Ldef/cko;->efm:Ldef/ckj;

    invoke-interface {v0, p0}, Ldef/ckj;->pK(Ljava/lang/String;)Ldef/ckn;

    move-result-object p0

    return-object p0
.end method
