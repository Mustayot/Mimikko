.class Lkotlin/ag;
.super Lkotlin/af;
.source "Synchronized.kt"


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
        "\u0000\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a*\u0010\u0000\u001a\u0002H\u0001\"\u0004\u0008\u0000\u0010\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u0002H\u00010\u0005H\u0087\u0008\u00a2\u0006\u0002\u0010\u0006\u00a8\u0006\u0007"
    }
    aMD = {
        "synchronized",
        "R",
        "lock",
        "",
        "block",
        "Lkotlin/Function0;",
        "(Ljava/lang/Object;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
        "kotlin-stdlib"
    }
    aME = "kotlin/StandardKt"
    aMG = 0x1
    k = 0x5
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lkotlin/af;-><init>()V

    return-void
.end method

.method private static final d(Ljava/lang/Object;Ldef/bxo;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ldef/bxo<",
            "+TR;>;)TR;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 14
    monitor-enter p0

    const/4 v0, 0x1

    .line 16
    :try_start_0
    invoke-interface {p1}, Ldef/bxo;->invoke()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Ldef/bzp;->rC(I)V

    .line 20
    monitor-exit p0

    invoke-static {v0}, Ldef/bzp;->rD(I)V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-static {v0}, Ldef/bzp;->rC(I)V

    monitor-exit p0

    invoke-static {v0}, Ldef/bzp;->rD(I)V

    throw p1
.end method
