.class Ldef/cje$1;
.super Ljava/lang/Object;
.source "RxQuery.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cje;->aZs()Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic eer:Ldef/cje;


# direct methods
.method constructor <init>(Ldef/cje;)V
    .locals 0

    .line 54
    iput-object p1, p0, Ldef/cje$1;->eer:Ldef/cje;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Ldef/cje$1;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Ldef/cje$1;->eer:Ldef/cje;

    invoke-static {v0}, Ldef/cje;->a(Ldef/cje;)Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYU()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
