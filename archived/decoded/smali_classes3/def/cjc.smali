.class Ldef/cjc;
.super Ljava/lang/Object;
.source "RxBase.java"


# annotations
.annotation build Ldef/cib;
.end annotation


# instance fields
.field protected final eel:Lrx/Scheduler;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Ldef/cjc;->eel:Lrx/Scheduler;

    return-void
.end method

.method constructor <init>(Lrx/Scheduler;)V
    .locals 0
    .annotation build Ldef/cia;
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Ldef/cjc;->eel:Lrx/Scheduler;

    return-void
.end method


# virtual methods
.method protected a(Lrx/Observable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Lrx/Observable<",
            "TR;>;)",
            "Lrx/Observable<",
            "TR;>;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Ldef/cjc;->eel:Lrx/Scheduler;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Ldef/cjc;->eel:Lrx/Scheduler;

    invoke-virtual {p1, v0}, Lrx/Observable;->subscribeOn(Lrx/Scheduler;)Lrx/Observable;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p1
.end method

.method public aZm()Lrx/Scheduler;
    .locals 1
    .annotation build Ldef/cia;
    .end annotation

    .line 56
    iget-object v0, p0, Ldef/cjc;->eel:Lrx/Scheduler;

    return-object v0
.end method

.method protected e(Ljava/util/concurrent/Callable;)Lrx/Observable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TR;>;)",
            "Lrx/Observable<",
            "TR;>;"
        }
    .end annotation

    .line 60
    invoke-static {p1}, Ldef/cjg;->g(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/cjc;->a(Lrx/Observable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method
