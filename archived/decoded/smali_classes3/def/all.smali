.class final Ldef/all;
.super Ldef/ahj;
.source "TextViewBeforeTextChangeEventObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/all$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ahj<",
        "Ldef/alk;",
        ">;"
    }
.end annotation


# instance fields
.field private final bpT:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/all;->bpT:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 10
    invoke-virtual {p0}, Ldef/all;->PA()Ldef/alk;

    move-result-object v0

    return-object v0
.end method

.method protected PA()Ldef/alk;
    .locals 3

    .line 26
    iget-object v0, p0, Ldef/all;->bpT:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/all;->bpT:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, v2}, Ldef/alk;->a(Landroid/widget/TextView;Ljava/lang/CharSequence;III)Ldef/alk;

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
            "Ldef/alk;",
            ">;)V"
        }
    .end annotation

    .line 20
    new-instance v0, Ldef/all$a;

    iget-object v1, p0, Ldef/all;->bpT:Landroid/widget/TextView;

    invoke-direct {v0, v1, p1}, Ldef/all$a;-><init>(Landroid/widget/TextView;Lio/reactivex/Observer;)V

    .line 21
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    .line 22
    iget-object p1, p0, Ldef/all;->bpT:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method
