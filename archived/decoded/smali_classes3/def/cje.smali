.class public Ldef/cje;
.super Ldef/cjc;
.source "RxQuery.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cjc;"
    }
.end annotation

.annotation build Ldef/cia;
.end annotation


# instance fields
.field private final eeq:Ldef/ciy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ciy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ciy<",
            "TT;>;)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ldef/cjc;-><init>()V

    .line 41
    iput-object p1, p0, Ldef/cje;->eeq:Ldef/ciy;

    return-void
.end method

.method public constructor <init>(Ldef/ciy;Lrx/Scheduler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ciy<",
            "TT;>;",
            "Lrx/Scheduler;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p2}, Ldef/cjc;-><init>(Lrx/Scheduler;)V

    .line 46
    iput-object p1, p0, Ldef/cje;->eeq:Ldef/ciy;

    return-void
.end method

.method static synthetic a(Ldef/cje;)Ldef/ciy;
    .locals 0

    .line 37
    iget-object p0, p0, Ldef/cje;->eeq:Ldef/ciy;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic aZm()Lrx/Scheduler;
    .locals 1
    .annotation build Ldef/cia;
    .end annotation

    .line 35
    invoke-super {p0}, Ldef/cjc;->aZm()Lrx/Scheduler;

    move-result-object v0

    return-object v0
.end method

.method public aZs()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 54
    new-instance v0, Ldef/cje$1;

    invoke-direct {v0, p0}, Ldef/cje$1;-><init>(Ldef/cje;)V

    invoke-virtual {p0, v0}, Ldef/cje;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method

.method public aZt()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 67
    new-instance v0, Ldef/cje$2;

    invoke-direct {v0, p0}, Ldef/cje$2;-><init>(Ldef/cje;)V

    invoke-virtual {p0, v0}, Ldef/cje;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method

.method public aZu()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 83
    new-instance v0, Ldef/cje$3;

    invoke-direct {v0, p0}, Ldef/cje$3;-><init>(Ldef/cje;)V

    invoke-static {v0}, Lrx/Observable;->create(Lrx/Observable$OnSubscribe;)Lrx/Observable;

    move-result-object v0

    .line 107
    invoke-virtual {p0, v0}, Ldef/cje;->a(Lrx/Observable;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method
