.class final Ldef/akz;
.super Ldef/ahj;
.source "SearchViewQueryTextChangeEventsObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/akz$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ahj<",
        "Ldef/alb;",
        ">;"
    }
.end annotation


# instance fields
.field private final bpP:Landroid/widget/SearchView;


# direct methods
.method constructor <init>(Landroid/widget/SearchView;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 16
    iput-object p1, p0, Ldef/akz;->bpP:Landroid/widget/SearchView;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 11
    invoke-virtual {p0}, Ldef/akz;->Pw()Ldef/alb;

    move-result-object v0

    return-object v0
.end method

.method protected Pw()Ldef/alb;
    .locals 3

    .line 29
    iget-object v0, p0, Ldef/akz;->bpP:Landroid/widget/SearchView;

    iget-object v1, p0, Ldef/akz;->bpP:Landroid/widget/SearchView;

    invoke-virtual {v1}, Landroid/widget/SearchView;->getQuery()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Ldef/alb;->a(Landroid/widget/SearchView;Ljava/lang/CharSequence;Z)Ldef/alb;

    move-result-object v0

    return-object v0
.end method

.method protected a(Lio/reactivex/Observer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observer<",
            "-",
            "Ldef/alb;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-static {p1}, Lcom/jakewharton/rxbinding2/internal/c;->b(Lio/reactivex/Observer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 23
    :cond_0
    new-instance v0, Ldef/akz$a;

    iget-object v1, p0, Ldef/akz;->bpP:Landroid/widget/SearchView;

    invoke-direct {v0, v1, p1}, Ldef/akz$a;-><init>(Landroid/widget/SearchView;Lio/reactivex/Observer;)V

    .line 24
    iget-object v1, p0, Ldef/akz;->bpP:Landroid/widget/SearchView;

    invoke-virtual {v1, v0}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    .line 25
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
