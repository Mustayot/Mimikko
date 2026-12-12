.class final Ldef/aki;
.super Ldef/ahj;
.source "RatingBarRatingChangeEventObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aki$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ahj<",
        "Ldef/akh;",
        ">;"
    }
.end annotation


# instance fields
.field private final bpN:Landroid/widget/RatingBar;


# direct methods
.method constructor <init>(Landroid/widget/RatingBar;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 16
    iput-object p1, p0, Ldef/aki;->bpN:Landroid/widget/RatingBar;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 11
    invoke-virtual {p0}, Ldef/aki;->Pu()Ldef/akh;

    move-result-object v0

    return-object v0
.end method

.method protected Pu()Ldef/akh;
    .locals 3

    .line 29
    iget-object v0, p0, Ldef/aki;->bpN:Landroid/widget/RatingBar;

    iget-object v1, p0, Ldef/aki;->bpN:Landroid/widget/RatingBar;

    invoke-virtual {v1}, Landroid/widget/RatingBar;->getRating()F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Ldef/akh;->a(Landroid/widget/RatingBar;FZ)Ldef/akh;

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
            "Ldef/akh;",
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
    new-instance v0, Ldef/aki$a;

    iget-object v1, p0, Ldef/aki;->bpN:Landroid/widget/RatingBar;

    invoke-direct {v0, v1, p1}, Ldef/aki$a;-><init>(Landroid/widget/RatingBar;Lio/reactivex/Observer;)V

    .line 24
    iget-object v1, p0, Ldef/aki;->bpN:Landroid/widget/RatingBar;

    invoke-virtual {v1, v0}, Landroid/widget/RatingBar;->setOnRatingBarChangeListener(Landroid/widget/RatingBar$OnRatingBarChangeListener;)V

    .line 25
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
