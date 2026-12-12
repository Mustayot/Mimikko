.class final Ldef/aik$a;
.super Lio/reactivex/android/MainThreadDisposable;
.source "ViewGroupHierarchyChangeEventObservable.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aik;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation


# instance fields
.field private final bpx:Landroid/view/ViewGroup;

.field private final observer:Lio/reactivex/Observer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observer<",
            "-",
            "Ldef/aij;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Lio/reactivex/Observer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lio/reactivex/Observer<",
            "-",
            "Ldef/aij;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Lio/reactivex/android/MainThreadDisposable;-><init>()V

    .line 35
    iput-object p1, p0, Ldef/aik$a;->bpx:Landroid/view/ViewGroup;

    .line 36
    iput-object p2, p0, Ldef/aik$a;->observer:Lio/reactivex/Observer;

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 40
    invoke-virtual {p0}, Ldef/aik$a;->isDisposed()Z

    move-result p1

    if-nez p1, :cond_0

    .line 41
    iget-object p1, p0, Ldef/aik$a;->observer:Lio/reactivex/Observer;

    iget-object v0, p0, Ldef/aik$a;->bpx:Landroid/view/ViewGroup;

    invoke-static {v0, p2}, Ldef/ail;->a(Landroid/view/ViewGroup;Landroid/view/View;)Ldef/ail;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 46
    invoke-virtual {p0}, Ldef/aik$a;->isDisposed()Z

    move-result p1

    if-nez p1, :cond_0

    .line 47
    iget-object p1, p0, Ldef/aik$a;->observer:Lio/reactivex/Observer;

    iget-object v0, p0, Ldef/aik$a;->bpx:Landroid/view/ViewGroup;

    invoke-static {v0, p2}, Ldef/aim;->b(Landroid/view/ViewGroup;Landroid/view/View;)Ldef/aim;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method protected onDispose()V
    .locals 2

    .line 52
    iget-object v0, p0, Ldef/aik$a;->bpx:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    return-void
.end method
