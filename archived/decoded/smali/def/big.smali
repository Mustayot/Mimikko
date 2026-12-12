.class public Ldef/big;
.super Ljava/lang/Object;
.source "BasePresenter.java"

# interfaces
.implements Ldef/bih;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V::",
        "Ldef/bij;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/bih<",
        "TV;>;"
    }
.end annotation


# instance fields
.field protected cWJ:Ldef/bij;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field protected cWK:Lio/reactivex/disposables/CompositeDisposable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Ldef/big;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method public constructor <init>(Ldef/bij;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Ldef/big;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 22
    iput-object p1, p0, Ldef/big;->cWJ:Ldef/bij;

    return-void
.end method


# virtual methods
.method public a(Ldef/bij;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Ldef/big;->cWJ:Ldef/bij;

    return-void
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 10
    check-cast p1, Ldef/bij;

    invoke-virtual {p0, p1}, Ldef/big;->a(Ldef/bij;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 34
    iget-object v0, p0, Ldef/big;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
