.class final Ldef/ale;
.super Ldef/ahj;
.source "SeekBarChangeObservable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ale$a;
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
.field private final bpS:Landroid/widget/SeekBar;

.field private final bql:Ljava/lang/Boolean;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/widget/SeekBar;Ljava/lang/Boolean;)V
    .locals 0
    .param p2    # Ljava/lang/Boolean;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 16
    invoke-direct {p0}, Ldef/ahj;-><init>()V

    .line 17
    iput-object p1, p0, Ldef/ale;->bpS:Landroid/widget/SeekBar;

    .line 18
    iput-object p2, p0, Ldef/ale;->bql:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method protected synthetic OA()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-virtual {p0}, Ldef/ale;->Pd()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected Pd()Ljava/lang/Integer;
    .locals 1

    .line 31
    iget-object v0, p0, Ldef/ale;->bpS:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected a(Lio/reactivex/Observer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observer<",
            "-",
            "Ljava/lang/Integer;",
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
    new-instance v0, Ldef/ale$a;

    iget-object v1, p0, Ldef/ale;->bpS:Landroid/widget/SeekBar;

    iget-object v2, p0, Ldef/ale;->bql:Ljava/lang/Boolean;

    invoke-direct {v0, v1, v2, p1}, Ldef/ale$a;-><init>(Landroid/widget/SeekBar;Ljava/lang/Boolean;Lio/reactivex/Observer;)V

    .line 26
    iget-object v1, p0, Ldef/ale;->bpS:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 27
    invoke-interface {p1, v0}, Lio/reactivex/Observer;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    return-void
.end method
