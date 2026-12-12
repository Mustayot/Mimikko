.class Ldef/brs$1;
.super Ljava/lang/Object;
.source "TypeChangeListener.java"

# interfaces
.implements Lio/requery/an;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brs;->aJo()Lio/requery/an;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dHA:Ldef/brs;


# direct methods
.method constructor <init>(Ldef/brs;)V
    .locals 0

    .line 47
    iput-object p1, p0, Ldef/brs$1;->dHA:Ldef/brs;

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

    .line 63
    iget-object v0, p0, Ldef/brs$1;->dHA:Ldef/brs;

    invoke-static {v0}, Ldef/brs;->a(Ldef/brs;)Lrx/subjects/SerializedSubject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lrx/subjects/SerializedSubject;->onNext(Ljava/lang/Object;)V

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

    .line 73
    iget-object v0, p0, Ldef/brs$1;->dHA:Ldef/brs;

    invoke-static {v0}, Ldef/brs;->b(Ldef/brs;)Lrx/subjects/SerializedSubject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lrx/subjects/SerializedSubject;->onNext(Ljava/lang/Object;)V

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
