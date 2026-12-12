.class final Ldef/brf;
.super Ljava/lang/Object;
.source "TransactionListenerSupplier.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "Lio/requery/an;",
        ">;"
    }
.end annotation


# instance fields
.field private final dHm:Lio/reactivex/subjects/Subject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/subjects/Subject<",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;>;"
        }
    .end annotation
.end field

.field private final dHn:Lio/reactivex/subjects/Subject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/subjects/Subject<",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-static {}, Lio/reactivex/subjects/PublishSubject;->create()Lio/reactivex/subjects/PublishSubject;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/subjects/PublishSubject;->toSerialized()Lio/reactivex/subjects/Subject;

    move-result-object v0

    iput-object v0, p0, Ldef/brf;->dHm:Lio/reactivex/subjects/Subject;

    .line 41
    invoke-static {}, Lio/reactivex/subjects/PublishSubject;->create()Lio/reactivex/subjects/PublishSubject;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/subjects/PublishSubject;->toSerialized()Lio/reactivex/subjects/Subject;

    move-result-object v0

    iput-object v0, p0, Ldef/brf;->dHn:Lio/reactivex/subjects/Subject;

    return-void
.end method

.method static synthetic a(Ldef/brf;)Lio/reactivex/subjects/Subject;
    .locals 0

    .line 34
    iget-object p0, p0, Ldef/brf;->dHm:Lio/reactivex/subjects/Subject;

    return-object p0
.end method

.method static synthetic b(Ldef/brf;)Lio/reactivex/subjects/Subject;
    .locals 0

    .line 34
    iget-object p0, p0, Ldef/brf;->dHn:Lio/reactivex/subjects/Subject;

    return-object p0
.end method


# virtual methods
.method public aJo()Lio/requery/an;
    .locals 1

    .line 46
    new-instance v0, Ldef/brf$1;

    invoke-direct {v0, p0}, Ldef/brf$1;-><init>(Ldef/brf;)V

    return-object v0
.end method

.method aJp()Lio/reactivex/subjects/Subject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/subjects/Subject<",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;>;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Ldef/brf;->dHm:Lio/reactivex/subjects/Subject;

    return-object v0
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 34
    invoke-virtual {p0}, Ldef/brf;->aJo()Lio/requery/an;

    move-result-object v0

    return-object v0
.end method
