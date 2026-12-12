.class final Ldef/brs;
.super Ljava/lang/Object;
.source "TypeChangeListener.java"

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
.field private final dHy:Lrx/subjects/SerializedSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrx/subjects/SerializedSubject<",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;>;"
        }
    .end annotation
.end field

.field private final dHz:Lrx/subjects/SerializedSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrx/subjects/SerializedSubject<",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lrx/subjects/SerializedSubject;

    invoke-static {}, Lrx/subjects/PublishSubject;->create()Lrx/subjects/PublishSubject;

    move-result-object v1

    invoke-direct {v0, v1}, Lrx/subjects/SerializedSubject;-><init>(Lrx/subjects/Subject;)V

    iput-object v0, p0, Ldef/brs;->dHy:Lrx/subjects/SerializedSubject;

    .line 42
    new-instance v0, Lrx/subjects/SerializedSubject;

    invoke-static {}, Lrx/subjects/PublishSubject;->create()Lrx/subjects/PublishSubject;

    move-result-object v1

    invoke-direct {v0, v1}, Lrx/subjects/SerializedSubject;-><init>(Lrx/subjects/Subject;)V

    iput-object v0, p0, Ldef/brs;->dHz:Lrx/subjects/SerializedSubject;

    return-void
.end method

.method static synthetic a(Ldef/brs;)Lrx/subjects/SerializedSubject;
    .locals 0

    .line 35
    iget-object p0, p0, Ldef/brs;->dHy:Lrx/subjects/SerializedSubject;

    return-object p0
.end method

.method static synthetic b(Ldef/brs;)Lrx/subjects/SerializedSubject;
    .locals 0

    .line 35
    iget-object p0, p0, Ldef/brs;->dHz:Lrx/subjects/SerializedSubject;

    return-object p0
.end method


# virtual methods
.method public aJo()Lio/requery/an;
    .locals 1

    .line 47
    new-instance v0, Ldef/brs$1;

    invoke-direct {v0, p0}, Ldef/brs$1;-><init>(Ldef/brs;)V

    return-object v0
.end method

.method aJw()Lrx/subjects/Subject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/subjects/Subject<",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;>;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Ldef/brs;->dHy:Lrx/subjects/SerializedSubject;

    return-object v0
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 35
    invoke-virtual {p0}, Ldef/brs;->aJo()Lio/requery/an;

    move-result-object v0

    return-object v0
.end method
