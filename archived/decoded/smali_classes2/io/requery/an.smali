.class public interface abstract Lio/requery/an;
.super Ljava/lang/Object;
.source "TransactionListener.java"


# virtual methods
.method public abstract afterBegin(Lio/requery/TransactionIsolation;)V
.end method

.method public abstract afterCommit(Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation
.end method

.method public abstract afterRollback(Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation
.end method

.method public abstract beforeBegin(Lio/requery/TransactionIsolation;)V
.end method

.method public abstract beforeCommit(Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation
.end method

.method public abstract beforeRollback(Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation
.end method
