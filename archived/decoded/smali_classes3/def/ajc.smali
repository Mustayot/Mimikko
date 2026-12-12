.class final Ldef/ajc;
.super Ldef/ahj;
.source "AdapterDataChangeObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ajc$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/widget/Adapter;",
        ">",
        "Ldef/ahj<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final bpC:Landroid/widget/Adapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/widget/Adapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/ajc;->bpC:Landroid/widget/Adapter;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 11
    invoke-virtual {p0}, Ldef/ajc;->OY()Landroid/widget/Adapter;

    move-result-object v0

    return-object v0
.end method

.method protected OY()Landroid/widget/Adapter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Ldef/ajc;->bpC:Landroid/widget/Adapter;

    return-object v0
.end method

.method protected a(Lio/reactivex/Observer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observer<",
            "-TT;>;)V"
        }
    .end annotation

    .line 19
    invoke-static {p1}, Lcom/jakewharton/rxbinding2/internal/c;->b(Lio/reactivex/Observer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    new-instance v0, Ldef/ajc$a;

    iget-object v1, p0, Ldef/ajc;->bpC:Landroid/widget/Adapter;

    invoke-direct {v0, v1, p1}, Ldef/ajc$a;-><init>(Landroid/widget/Adapter;Lio/reactivex/Observer;)V

    .line 23
    iget-object v1, p0, Ldef/ajc;->bpC:Landroid/widget/Adapter;

    invoke-static {v0}, Ldef/ajc$a;->a(Ldef/ajc$a;)Landroid/database/DataSetObserver;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/widget/Adapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 24
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
