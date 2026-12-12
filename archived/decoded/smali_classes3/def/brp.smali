.class public final Ldef/brp;
.super Ljava/lang/Object;
.source "RxSupport.java"


# static fields
.field private static final dHv:Ldef/brs;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Ldef/brs;

    invoke-direct {v0}, Ldef/brs;-><init>()V

    sput-object v0, Ldef/brp;->dHv:Ldef/brs;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Ldef/brn;)Lrx/Observable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/brn<",
            "TT;>;)",
            "Lrx/Observable<",
            "Ldef/brn<",
            "TT;>;>;"
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Ldef/brn;->aIz()Lio/requery/query/element/k;

    move-result-object v0

    .line 48
    sget-object v1, Ldef/brp;->dHv:Ldef/brs;

    invoke-virtual {p0, v1}, Ldef/brn;->a(Ldef/btu;)V

    .line 49
    sget-object v1, Ldef/brp;->dHv:Ldef/brs;

    invoke-virtual {v1}, Ldef/brs;->aJw()Lrx/subjects/Subject;

    move-result-object v1

    new-instance v2, Ldef/brp$2;

    invoke-direct {v2, v0}, Ldef/brp$2;-><init>(Lio/requery/query/element/k;)V

    .line 50
    invoke-virtual {v1, v2}, Lrx/subjects/Subject;->filter(Lrx/functions/Func1;)Lrx/Observable;

    move-result-object v0

    new-instance v1, Ldef/brp$1;

    invoke-direct {v1, p0}, Ldef/brp$1;-><init>(Ldef/brn;)V

    .line 56
    invoke-virtual {v0, v1}, Lrx/Observable;->map(Lrx/functions/Func1;)Lrx/Observable;

    move-result-object v0

    .line 61
    invoke-virtual {v0, p0}, Lrx/Observable;->startWith(Ljava/lang/Object;)Lrx/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lio/requery/a;)Ldef/brq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/a<",
            "TS;>;)",
            "Ldef/brq<",
            "TS;>;"
        }
    .end annotation

    .line 42
    new-instance v0, Ldef/brr;

    invoke-direct {v0, p0}, Ldef/brr;-><init>(Lio/requery/a;)V

    return-object v0
.end method
