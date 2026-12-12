.class final Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;
.super Ljava/lang/Object;
.source "FlowableHide.java"

# interfaces
.implements Ldef/ckh;
.implements Lio/reactivex/FlowableSubscriber;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/reactivex/internal/operators/flowable/FlowableHide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HideSubscriber"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/ckh;",
        "Lio/reactivex/FlowableSubscriber<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final actual:Ldef/ckg;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ckg<",
            "-TT;>;"
        }
    .end annotation
.end field

.field s:Ldef/ckh;


# direct methods
.method constructor <init>(Ldef/ckg;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ckg<",
            "-TT;>;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->actual:Ldef/ckg;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 55
    iget-object v0, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->s:Ldef/ckh;

    invoke-interface {v0}, Ldef/ckh;->cancel()V

    return-void
.end method

.method public onComplete()V
    .locals 1

    .line 78
    iget-object v0, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->actual:Ldef/ckg;

    invoke-interface {v0}, Ldef/ckg;->onComplete()V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->actual:Ldef/ckg;

    invoke-interface {v0, p1}, Ldef/ckg;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onNext(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->actual:Ldef/ckg;

    invoke-interface {v0, p1}, Ldef/ckg;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onSubscribe(Ldef/ckh;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->s:Ldef/ckh;

    invoke-static {v0, p1}, Lio/reactivex/internal/subscriptions/SubscriptionHelper;->validate(Ldef/ckh;Ldef/ckh;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    iput-object p1, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->s:Ldef/ckh;

    .line 62
    iget-object p1, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->actual:Ldef/ckg;

    invoke-interface {p1, p0}, Ldef/ckg;->onSubscribe(Ldef/ckh;)V

    :cond_0
    return-void
.end method

.method public request(J)V
    .locals 1

    .line 50
    iget-object v0, p0, Lio/reactivex/internal/operators/flowable/FlowableHide$HideSubscriber;->s:Ldef/ckh;

    invoke-interface {v0, p1, p2}, Ldef/ckh;->request(J)V

    return-void
.end method
