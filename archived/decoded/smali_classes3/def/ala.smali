.class final Ldef/ala;
.super Ldef/ahj;
.source "SearchViewQueryTextChangesObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ala$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ahj<",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# instance fields
.field private final bpP:Landroid/widget/SearchView;


# direct methods
.method constructor <init>(Landroid/widget/SearchView;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/ala;->bpP:Landroid/widget/SearchView;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 11
    invoke-virtual {p0}, Ldef/ala;->Px()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method protected Px()Ljava/lang/CharSequence;
    .locals 1

    .line 28
    iget-object v0, p0, Ldef/ala;->bpP:Landroid/widget/SearchView;

    invoke-virtual {v0}, Landroid/widget/SearchView;->getQuery()Ljava/lang/CharSequence;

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
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 19
    invoke-static {p1}, Lcom/jakewharton/rxbinding2/internal/c;->b(Lio/reactivex/Observer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    new-instance v0, Ldef/ala$a;

    iget-object v1, p0, Ldef/ala;->bpP:Landroid/widget/SearchView;

    invoke-direct {v0, v1, p1}, Ldef/ala$a;-><init>(Landroid/widget/SearchView;Lio/reactivex/Observer;)V

    .line 23
    iget-object v1, p0, Ldef/ala;->bpP:Landroid/widget/SearchView;

    invoke-virtual {v1, v0}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    .line 24
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
