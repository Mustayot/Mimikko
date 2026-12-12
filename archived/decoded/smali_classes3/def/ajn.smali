.class final Ldef/ajn;
.super Ldef/ahj;
.source "AdapterViewSelectionObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ajn$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ahj<",
        "Ldef/ajm;",
        ">;"
    }
.end annotation


# instance fields
.field private final bpH:Landroid/widget/AdapterView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/AdapterView<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 18
    iput-object p1, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 13
    invoke-virtual {p0}, Ldef/ajn;->Pe()Ldef/ajm;

    move-result-object v0

    return-object v0
.end method

.method protected Pe()Ldef/ajm;
    .locals 5

    .line 31
    iget-object v0, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 33
    iget-object v0, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-static {v0}, Ldef/ajl;->a(Landroid/widget/AdapterView;)Ldef/ajm;

    move-result-object v0

    return-object v0

    .line 35
    :cond_0
    iget-object v1, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-virtual {v1}, Landroid/widget/AdapterView;->getSelectedView()Landroid/view/View;

    move-result-object v1

    .line 36
    iget-object v2, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-virtual {v2}, Landroid/widget/AdapterView;->getSelectedItemId()J

    move-result-wide v2

    .line 37
    iget-object v4, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-static {v4, v1, v0, v2, v3}, Ldef/ajj;->c(Landroid/widget/AdapterView;Landroid/view/View;IJ)Ldef/ajm;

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
            "Ldef/ajm;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-static {p1}, Lcom/jakewharton/rxbinding2/internal/c;->b(Lio/reactivex/Observer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 25
    :cond_0
    new-instance v0, Ldef/ajn$a;

    iget-object v1, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-direct {v0, v1, p1}, Ldef/ajn$a;-><init>(Landroid/widget/AdapterView;Lio/reactivex/Observer;)V

    .line 26
    iget-object v1, p0, Ldef/ajn;->bpH:Landroid/widget/AdapterView;

    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 27
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
