.class Ldef/brf$1;
.super Ljava/lang/Object;
.source "TransactionListenerSupplier.java"

# interfaces
.implements Lio/requery/an;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brf;->aJo()Lio/requery/an;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dHo:Ldef/brf;


# direct methods
.method constructor <init>(Ldef/brf;)V
    .locals 0

    .line 46
    iput-object p1, p0, Ldef/brf$1;->dHo:Ldef/brf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterBegin(Lio/requery/TransactionIsolation;)V
    .locals 0

    return-void
.end method

.method public afterCommit(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Ldef/brf$1;->dHo:Ldef/brf;

    invoke-static {v0}, Ldef/brf;->a(Ldef/brf;)Lio/reactivex/subjects/Subject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/reactivex/subjects/Subject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public afterRollback(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Ldef/brf$1;->dHo:Ldef/brf;

    invoke-static {v0}, Ldef/brf;->b(Ldef/brf;)Lio/reactivex/subjects/Subject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/reactivex/subjects/Subject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public beforeBegin(Lio/requery/TransactionIsolation;)V
    .locals 0

    return-void
.end method

.method public beforeCommit(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    return-void
.end method

.method public beforeRollback(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    return-void
.end method
