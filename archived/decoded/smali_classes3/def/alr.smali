.class final Ldef/alr;
.super Ldef/ahj;
.source "TextViewTextObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/alr$a;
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
.field private final bpT:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 14
    iput-object p1, p0, Ldef/alr;->bpT:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 10
    invoke-virtual {p0}, Ldef/alr;->Px()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method protected Px()Ljava/lang/CharSequence;
    .locals 1

    .line 25
    iget-object v0, p0, Ldef/alr;->bpT:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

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
    new-instance v0, Ldef/alr$a;

    iget-object v1, p0, Ldef/alr;->bpT:Landroid/widget/TextView;

    invoke-direct {v0, v1, p1}, Ldef/alr$a;-><init>(Landroid/widget/TextView;Lio/reactivex/Observer;)V

    .line 20
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    .line 21
    iget-object p1, p0, Ldef/alr;->bpT:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method
