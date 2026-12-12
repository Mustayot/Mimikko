.class Ldef/cjd$20;
.super Ljava/lang/Object;
.source "RxDao.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cjd;->at([Ljava/lang/Object;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "[",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic eem:Ldef/cjd;

.field final synthetic een:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldef/cjd;[Ljava/lang/Object;)V
    .locals 0

    .line 142
    iput-object p1, p0, Ldef/cjd$20;->eem:Ldef/cjd;

    iput-object p2, p0, Ldef/cjd$20;->een:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aZq()[Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Ldef/cjd$20;->eem:Ldef/cjd;

    invoke-static {v0}, Ldef/cjd;->a(Ldef/cjd;)Ldef/chq;

    move-result-object v0

    iget-object v1, p0, Ldef/cjd$20;->een:[Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ldef/chq;->ak([Ljava/lang/Object;)V

    .line 146
    iget-object v0, p0, Ldef/cjd$20;->een:[Ljava/lang/Object;

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    invoke-virtual {p0}, Ldef/cjd$20;->aZq()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
