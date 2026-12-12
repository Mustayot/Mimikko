.class Ldef/cjf$1;
.super Ljava/lang/Object;
.source "RxTransaction.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cjf;->M(Ljava/lang/Runnable;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic ees:Ljava/lang/Runnable;

.field final synthetic eet:Ldef/cjf;


# direct methods
.method constructor <init>(Ldef/cjf;Ljava/lang/Runnable;)V
    .locals 0

    .line 48
    iput-object p1, p0, Ldef/cjf$1;->eet:Ldef/cjf;

    iput-object p2, p0, Ldef/cjf$1;->ees:Ljava/lang/Runnable;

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

    .line 48
    invoke-virtual {p0}, Ldef/cjf$1;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Ldef/cjf$1;->eet:Ldef/cjf;

    invoke-static {v0}, Ldef/cjf;->a(Ldef/cjf;)Ldef/chs;

    move-result-object v0

    iget-object v1, p0, Ldef/cjf$1;->ees:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldef/chs;->K(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    return-object v0
.end method
