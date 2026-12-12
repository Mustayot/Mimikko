.class public Ldef/cjf;
.super Ldef/cjc;
.source "RxTransaction.java"


# annotations
.annotation build Ldef/cia;
.end annotation


# instance fields
.field private final ecW:Ldef/chs;


# direct methods
.method public constructor <init>(Ldef/chs;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ldef/cjc;-><init>()V

    .line 35
    iput-object p1, p0, Ldef/cjf;->ecW:Ldef/chs;

    return-void
.end method

.method public constructor <init>(Ldef/chs;Lrx/Scheduler;)V
    .locals 0

    .line 39
    invoke-direct {p0, p2}, Ldef/cjc;-><init>(Lrx/Scheduler;)V

    .line 40
    iput-object p1, p0, Ldef/cjf;->ecW:Ldef/chs;

    return-void
.end method

.method static synthetic a(Ldef/cjf;)Ldef/chs;
    .locals 0

    .line 31
    iget-object p0, p0, Ldef/cjf;->ecW:Ldef/chs;

    return-object p0
.end method


# virtual methods
.method public M(Ljava/lang/Runnable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 48
    new-instance v0, Ldef/cjf$1;

    invoke-direct {v0, p0, p1}, Ldef/cjf$1;-><init>(Ldef/cjf;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Ldef/cjf;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic aZm()Lrx/Scheduler;
    .locals 1
    .annotation build Ldef/cia;
    .end annotation

    .line 30
    invoke-super {p0}, Ldef/cjc;->aZm()Lrx/Scheduler;

    move-result-object v0

    return-object v0
.end method

.method public aZv()Ldef/chs;
    .locals 1
    .annotation build Ldef/cia;
    .end annotation

    .line 75
    iget-object v0, p0, Ldef/cjf;->ecW:Ldef/chs;

    return-object v0
.end method

.method public f(Ljava/util/concurrent/Callable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 62
    new-instance v0, Ldef/cjf$2;

    invoke-direct {v0, p0, p1}, Ldef/cjf$2;-><init>(Ldef/cjf;Ljava/util/concurrent/Callable;)V

    invoke-virtual {p0, v0}, Ldef/cjf;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method
