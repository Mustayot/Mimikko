.class public interface abstract Lio/requery/ao;
.super Ljava/lang/Object;
.source "Transactionable.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)TR;"
        }
    .end annotation
.end method

.method public abstract a(Ljava/util/concurrent/Callable;Lio/requery/TransactionIsolation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;",
            "Lio/requery/TransactionIsolation;",
            ")TR;"
        }
    .end annotation
.end method

.method public abstract aFZ()Lio/requery/ak;
.end method
