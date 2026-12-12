.class Ldef/cje$2;
.super Ljava/lang/Object;
.source "RxQuery.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cje;->aZt()Lrx/Observable;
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
.field final synthetic eer:Ldef/cje;


# direct methods
.method constructor <init>(Ldef/cje;)V
    .locals 0

    .line 67
    iput-object p1, p0, Ldef/cje$2;->eer:Ldef/cje;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 1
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

    .line 70
    iget-object v0, p0, Ldef/cje$2;->eer:Ldef/cje;

    invoke-static {v0}, Ldef/cje;->a(Ldef/cje;)Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYU()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
