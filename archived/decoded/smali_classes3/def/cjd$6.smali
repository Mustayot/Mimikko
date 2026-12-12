.class Ldef/cjd$6;
.super Ljava/lang/Object;
.source "RxDao.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cjd;->aW(Ljava/lang/Iterable;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Iterable<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dEe:Ljava/lang/Iterable;

.field final synthetic eem:Ldef/cjd;


# direct methods
.method constructor <init>(Ldef/cjd;Ljava/lang/Iterable;)V
    .locals 0

    .line 262
    iput-object p1, p0, Ldef/cjd$6;->eem:Ldef/cjd;

    iput-object p2, p0, Ldef/cjd$6;->dEe:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aJq()Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 265
    iget-object v0, p0, Ldef/cjd$6;->eem:Ldef/cjd;

    invoke-static {v0}, Ldef/cjd;->a(Ldef/cjd;)Ldef/chq;

    move-result-object v0

    iget-object v1, p0, Ldef/cjd$6;->dEe:Ljava/lang/Iterable;

    invoke-virtual {v0, v1}, Ldef/chq;->aR(Ljava/lang/Iterable;)V

    .line 266
    iget-object v0, p0, Ldef/cjd$6;->dEe:Ljava/lang/Iterable;

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 262
    invoke-virtual {p0}, Ldef/cjd$6;->aJq()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
