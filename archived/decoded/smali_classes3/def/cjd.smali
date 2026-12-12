.class public Ldef/cjd;
.super Ldef/cjc;
.source "RxDao.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cjc;"
    }
.end annotation

.annotation build Ldef/cia;
.end annotation


# instance fields
.field private final ecv:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chq<",
            "TT;TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/chq;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT;TK;>;)V"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, v0}, Ldef/cjd;-><init>(Ldef/chq;Lrx/Scheduler;)V

    return-void
.end method

.method public constructor <init>(Ldef/chq;Lrx/Scheduler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT;TK;>;",
            "Lrx/Scheduler;",
            ")V"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 61
    invoke-direct {p0, p2}, Ldef/cjc;-><init>(Lrx/Scheduler;)V

    .line 62
    iput-object p1, p0, Ldef/cjd;->ecv:Ldef/chq;

    return-void
.end method

.method static synthetic a(Ldef/cjd;)Ldef/chq;
    .locals 0

    .line 43
    iget-object p0, p0, Ldef/cjd;->ecv:Ldef/chq;

    return-object p0
.end method


# virtual methods
.method public aT(Ljava/lang/Iterable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Lrx/Observable<",
            "Ljava/lang/Iterable<",
            "TT;>;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 127
    new-instance v0, Ldef/cjd$19;

    invoke-direct {v0, p0, p1}, Ldef/cjd$19;-><init>(Ldef/cjd;Ljava/lang/Iterable;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public aU(Ljava/lang/Iterable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Lrx/Observable<",
            "Ljava/lang/Iterable<",
            "TT;>;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 172
    new-instance v0, Ldef/cjd$22;

    invoke-direct {v0, p0, p1}, Ldef/cjd$22;-><init>(Ldef/cjd;Ljava/lang/Iterable;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public aV(Ljava/lang/Iterable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Lrx/Observable<",
            "Ljava/lang/Iterable<",
            "TT;>;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 217
    new-instance v0, Ldef/cjd$3;

    invoke-direct {v0, p0, p1}, Ldef/cjd$3;-><init>(Ldef/cjd;Ljava/lang/Iterable;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public aW(Ljava/lang/Iterable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Lrx/Observable<",
            "Ljava/lang/Iterable<",
            "TT;>;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 262
    new-instance v0, Ldef/cjd$6;

    invoke-direct {v0, p0, p1}, Ldef/cjd$6;-><init>(Ldef/cjd;Ljava/lang/Iterable;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public aX(Ljava/lang/Iterable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 334
    new-instance v0, Ldef/cjd$11;

    invoke-direct {v0, p0, p1}, Ldef/cjd$11;-><init>(Ldef/cjd;Ljava/lang/Iterable;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public aXH()Ldef/chq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/chq<",
            "TT;TK;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 403
    iget-object v0, p0, Ldef/cjd;->ecv:Ldef/chq;

    return-object v0
.end method

.method public aY(Ljava/lang/Iterable;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TK;>;)",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 362
    new-instance v0, Ldef/cjd$14;

    invoke-direct {v0, p0, p1}, Ldef/cjd$14;-><init>(Ldef/cjd;Ljava/lang/Iterable;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic aZm()Lrx/Scheduler;
    .locals 1
    .annotation build Ldef/cia;
    .end annotation

    .line 42
    invoke-super {p0}, Ldef/cjc;->aZm()Lrx/Scheduler;

    move-result-object v0

    return-object v0
.end method

.method public aZn()Lrx/Observable;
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

    .line 70
    new-instance v0, Ldef/cjd$1;

    invoke-direct {v0, p0}, Ldef/cjd$1;-><init>(Ldef/cjd;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method

.method public aZo()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 320
    new-instance v0, Ldef/cjd$10;

    invoke-direct {v0, p0}, Ldef/cjd$10;-><init>(Ldef/cjd;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method

.method public aZp()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 390
    new-instance v0, Ldef/cjd$16;

    invoke-direct {v0, p0}, Ldef/cjd$16;-><init>(Ldef/cjd;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method

.method public varargs at([Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)",
            "Lrx/Observable<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 142
    new-instance v0, Ldef/cjd$20;

    invoke-direct {v0, p0, p1}, Ldef/cjd$20;-><init>(Ldef/cjd;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public varargs au([Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)",
            "Lrx/Observable<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 187
    new-instance v0, Ldef/cjd$23;

    invoke-direct {v0, p0, p1}, Ldef/cjd$23;-><init>(Ldef/cjd;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public varargs av([Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)",
            "Lrx/Observable<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 232
    new-instance v0, Ldef/cjd$4;

    invoke-direct {v0, p0, p1}, Ldef/cjd$4;-><init>(Ldef/cjd;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public varargs aw([Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)",
            "Lrx/Observable<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 277
    new-instance v0, Ldef/cjd$7;

    invoke-direct {v0, p0, p1}, Ldef/cjd$7;-><init>(Ldef/cjd;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public varargs ax([Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 348
    new-instance v0, Ldef/cjd$13;

    invoke-direct {v0, p0, p1}, Ldef/cjd$13;-><init>(Ldef/cjd;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public varargs ay([Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TK;)",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 376
    new-instance v0, Ldef/cjd$15;

    invoke-direct {v0, p0, p1}, Ldef/cjd$15;-><init>(Ldef/cjd;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public eA(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 306
    new-instance v0, Ldef/cjd$9;

    invoke-direct {v0, p0, p1}, Ldef/cjd$9;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public et(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 83
    new-instance v0, Ldef/cjd$12;

    invoke-direct {v0, p0, p1}, Ldef/cjd$12;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public eu(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 97
    new-instance v0, Ldef/cjd$17;

    invoke-direct {v0, p0, p1}, Ldef/cjd$17;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public ev(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 112
    new-instance v0, Ldef/cjd$18;

    invoke-direct {v0, p0, p1}, Ldef/cjd$18;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public ew(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 157
    new-instance v0, Ldef/cjd$21;

    invoke-direct {v0, p0, p1}, Ldef/cjd$21;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public ex(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 202
    new-instance v0, Ldef/cjd$2;

    invoke-direct {v0, p0, p1}, Ldef/cjd$2;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public ey(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lrx/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 247
    new-instance v0, Ldef/cjd$5;

    invoke-direct {v0, p0, p1}, Ldef/cjd$5;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method

.method public ez(Ljava/lang/Object;)Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lrx/Observable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 292
    new-instance v0, Ldef/cjd$8;

    invoke-direct {v0, p0, p1}, Ldef/cjd$8;-><init>(Ldef/cjd;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ldef/cjd;->e(Ljava/util/concurrent/Callable;)Lrx/Observable;

    move-result-object p1

    return-object p1
.end method
