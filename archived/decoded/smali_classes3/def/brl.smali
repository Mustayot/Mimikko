.class Ldef/brl;
.super Ljava/lang/Object;
.source "OnSubscribeFromQuery.java"

# interfaces
.implements Lrx/Observable$OnSubscribe;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/brl$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lrx/Observable$OnSubscribe<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final dDf:Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/aj<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/query/aj;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TT;>;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Ldef/brl;->dDf:Lio/requery/query/aj;

    return-void
.end method

.method static synthetic a(Ldef/brl;)Lio/requery/query/aj;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/brl;->dDf:Lio/requery/query/aj;

    return-object p0
.end method


# virtual methods
.method public a(Lrx/Subscriber;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrx/Subscriber<",
            "-TT;>;)V"
        }
    .end annotation

    .line 49
    new-instance v0, Ldef/brl$a;

    invoke-direct {v0, p0, p1}, Ldef/brl$a;-><init>(Ldef/brl;Lrx/Subscriber;)V

    invoke-virtual {p1, v0}, Lrx/Subscriber;->setProducer(Lrx/Producer;)V

    return-void
.end method

.method public synthetic cD(Ljava/lang/Object;)V
    .locals 0

    .line 39
    check-cast p1, Lrx/Subscriber;

    invoke-virtual {p0, p1}, Ldef/brl;->a(Lrx/Subscriber;)V

    return-void
.end method
