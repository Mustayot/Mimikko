.class final Ldef/ajk;
.super Ldef/ahj;
.source "AdapterViewItemSelectionObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ajk$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ahj<",
        "Ljava/lang/Integer;",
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

    .line 16
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 17
    iput-object p1, p0, Ldef/ajk;->bpH:Landroid/widget/AdapterView;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 13
    invoke-virtual {p0}, Ldef/ajk;->Pd()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected Pd()Ljava/lang/Integer;
    .locals 1

    .line 30
    iget-object v0, p0, Ldef/ajk;->bpH:Landroid/widget/AdapterView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-static {p1}, Lcom/jakewharton/rxbinding2/internal/c;->b(Lio/reactivex/Observer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 24
    :cond_0
    new-instance v0, Ldef/ajk$a;

    iget-object v1, p0, Ldef/ajk;->bpH:Landroid/widget/AdapterView;

    invoke-direct {v0, v1, p1}, Ldef/ajk$a;-><init>(Landroid/widget/AdapterView;Lio/reactivex/Observer;)V

    .line 25
    iget-object v1, p0, Ldef/ajk;->bpH:Landroid/widget/AdapterView;

    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 26
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
