.class final Ldef/akg;
.super Ldef/ahj;
.source "RadioGroupCheckedChangeObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/akg$a;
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
.field private final bpY:Landroid/widget/RadioGroup;


# direct methods
.method constructor <init>(Landroid/widget/RadioGroup;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/akg;->bpY:Landroid/widget/RadioGroup;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 11
    invoke-virtual {p0}, Ldef/akg;->Pd()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected Pd()Ljava/lang/Integer;
    .locals 1

    .line 28
    iget-object v0, p0, Ldef/akg;->bpY:Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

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

    .line 19
    invoke-static {p1}, Lcom/jakewharton/rxbinding2/internal/c;->b(Lio/reactivex/Observer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    new-instance v0, Ldef/akg$a;

    iget-object v1, p0, Ldef/akg;->bpY:Landroid/widget/RadioGroup;

    invoke-direct {v0, v1, p1}, Ldef/akg$a;-><init>(Landroid/widget/RadioGroup;Lio/reactivex/Observer;)V

    .line 23
    iget-object v1, p0, Ldef/akg;->bpY:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 24
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
