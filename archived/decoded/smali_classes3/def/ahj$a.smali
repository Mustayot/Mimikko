.class final Ldef/ahj$a;
.super Lio/reactivex/Observable;
.source "InitialValueObservable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ahj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/reactivex/Observable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic bpf:Ldef/ahj;


# direct methods
.method constructor <init>(Ldef/ahj;)V
    .locals 0

    .line 20
    iput-object p1, p0, Ldef/ahj$a;->bpf:Ldef/ahj;

    invoke-direct {p0}, Lio/reactivex/Observable;-><init>()V

    return-void
.end method


# virtual methods
.method protected subscribeActual(Lio/reactivex/Observer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observer<",
            "-TT;>;)V"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Ldef/ahj$a;->bpf:Ldef/ahj;

    invoke-virtual {v0, p1}, Ldef/ahj;->a(Lio/reactivex/Observer;)V

    return-void
.end method
