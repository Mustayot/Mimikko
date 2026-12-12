.class public interface abstract Lio/reactivex/FlowableSubscriber;
.super Ljava/lang/Object;
.source "FlowableSubscriber.java"

# interfaces
.implements Ldef/ckg;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/ckg<",
        "TT;>;"
    }
.end annotation

.annotation build Lio/reactivex/annotations/Beta;
.end annotation


# virtual methods
.method public abstract onSubscribe(Ldef/ckh;)V
    .param p1    # Ldef/ckh;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param
.end method
