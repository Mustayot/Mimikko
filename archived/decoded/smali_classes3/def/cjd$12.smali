.class Ldef/cjd$12;
.super Ljava/lang/Object;
.source "RxDao.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cjd;->et(Ljava/lang/Object;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic dEf:Ljava/lang/Object;

.field final synthetic eem:Ldef/cjd;


# direct methods
.method constructor <init>(Ldef/cjd;Ljava/lang/Object;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/cjd$12;->eem:Ldef/cjd;

    iput-object p2, p0, Ldef/cjd$12;->dEf:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Ldef/cjd$12;->eem:Ldef/cjd;

    invoke-static {v0}, Ldef/cjd;->a(Ldef/cjd;)Ldef/chq;

    move-result-object v0

    iget-object v1, p0, Ldef/cjd$12;->dEf:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
