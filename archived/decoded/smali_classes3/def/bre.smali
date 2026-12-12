.class public final Ldef/bre;
.super Ljava/lang/Object;
.source "ReactiveSupport.java"


# static fields
.field private static final dHj:Ldef/brf;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ldef/brf;

    invoke-direct {v0}, Ldef/brf;-><init>()V

    sput-object v0, Ldef/bre;->dHj:Ldef/brf;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lio/requery/a;)Ldef/bra;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/a<",
            "TS;>;)",
            "Ldef/bra<",
            "TS;>;"
        }
    .end annotation

    .line 41
    new-instance v0, Ldef/brg;

    invoke-direct {v0, p0}, Ldef/brg;-><init>(Lio/requery/a;)V

    return-object v0
.end method

.method static a(Ldef/brc;)Lio/reactivex/Observable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/brc<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "Ldef/brc<",
            "TT;>;>;"
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Ldef/brc;->aIz()Lio/requery/query/element/k;

    move-result-object v0

    .line 47
    sget-object v1, Ldef/bre;->dHj:Ldef/brf;

    invoke-virtual {p0, v1}, Ldef/brc;->a(Ldef/btu;)V

    .line 48
    sget-object v1, Ldef/bre;->dHj:Ldef/brf;

    invoke-virtual {v1}, Ldef/brf;->aJp()Lio/reactivex/subjects/Subject;

    move-result-object v1

    new-instance v2, Ldef/bre$2;

    invoke-direct {v2, v0}, Ldef/bre$2;-><init>(Lio/requery/query/element/k;)V

    .line 49
    invoke-virtual {v1, v2}, Lio/reactivex/subjects/Subject;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/bre$1;

    invoke-direct {v1, p0}, Ldef/bre$1;-><init>(Ldef/brc;)V

    .line 55
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 60
    invoke-virtual {v0, p0}, Lio/reactivex/Observable;->startWith(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method
