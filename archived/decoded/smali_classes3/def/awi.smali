.class public abstract Ldef/awi;
.super Landroid/support/v4/app/Fragment;
.source "BaseFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/awi$a;
    }
.end annotation


# static fields
.field protected static final bJM:I = 0x3e8


# instance fields
.field bYu:Landroid/view/View$OnLayoutChangeListener;

.field private views:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 34
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Ldef/awi;->views:Landroid/util/SparseArray;

    .line 38
    new-instance v0, Ldef/awi$1;

    invoke-direct {v0, p0}, Ldef/awi$1;-><init>(Ldef/awi;)V

    iput-object v0, p0, Ldef/awi;->bYu:Landroid/view/View$OnLayoutChangeListener;

    return-void
.end method

.method private static synthetic aY(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 121
    invoke-static {p0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3e8

    .line 122
    invoke-virtual {p0, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic aZ(Landroid/view/View;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic l(Ljava/lang/Integer;)Lio/reactivex/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/awi;->kf(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3e8

    .line 115
    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$0dxCpsbRPqedM3oaZtBF4jdjAV0(Landroid/view/View;)Z
    .locals 0

    invoke-static {p0}, Ldef/awi;->aZ(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$OlGNkwiH3b9Ydx10kZ5QNDmOoPo(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Ldef/awi;->aY(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$RQABPxy3zVPFACDIDHwqDYPCqq0(Ldef/awi;Ljava/lang/Integer;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/awi;->m(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$xXfTzbl7j-EjiH3GzyqGCYH_fxU(Ldef/awi;Ljava/lang/Integer;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-direct {p0, p1}, Ldef/awi;->l(Ljava/lang/Integer;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method private synthetic m(Ljava/lang/Integer;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/awi;->kf(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public aX(Landroid/view/View;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 119
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$awi$0dxCpsbRPqedM3oaZtBF4jdjAV0;->INSTANCE:Ldef/-$$Lambda$awi$0dxCpsbRPqedM3oaZtBF4jdjAV0;

    .line 120
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;->INSTANCE:Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;

    .line 121
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected abstract adg()I
.end method

.method protected adh()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public fB(Ljava/lang/String;)V
    .locals 1

    .line 126
    invoke-virtual {p0}, Ldef/awi;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public kf(I)Landroid/view/View;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Ldef/awi;->views:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    return-object v0

    .line 98
    :cond_0
    invoke-virtual {p0}, Ldef/awi;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 102
    :cond_1
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public kg(I)Lio/reactivex/Observable;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 112
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awi$RQABPxy3zVPFACDIDHwqDYPCqq0;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awi$RQABPxy3zVPFACDIDHwqDYPCqq0;-><init>(Ldef/awi;)V

    .line 113
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awi$xXfTzbl7j-EjiH3GzyqGCYH_fxU;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awi$xXfTzbl7j-EjiH3GzyqGCYH_fxU;-><init>(Ldef/awi;)V

    .line 114
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public o(Landroid/view/View;I)Landroid/view/View;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Landroid/view/View;",
            "I)TT;"
        }
    .end annotation

    .line 108
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 48
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 49
    invoke-virtual {p0}, Ldef/awi;->adh()Z

    move-result p1

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    .line 50
    invoke-virtual {p0, p1}, Ldef/awi;->setAllowEnterTransitionOverlap(Z)V

    .line 51
    invoke-virtual {p0, p1}, Ldef/awi;->setAllowReturnTransitionOverlap(Z)V

    .line 52
    new-instance p1, Ldef/awi$a;

    invoke-direct {p1}, Ldef/awi$a;-><init>()V

    invoke-virtual {p0, p1}, Ldef/awi;->setSharedElementEnterTransition(Ljava/lang/Object;)V

    .line 53
    new-instance p1, Ldef/awi$a;

    invoke-direct {p1}, Ldef/awi$a;-><init>()V

    invoke-virtual {p0, p1}, Ldef/awi;->setSharedElementReturnTransition(Ljava/lang/Object;)V

    .line 54
    new-instance p1, Landroid/transition/Fade;

    invoke-direct {p1}, Landroid/transition/Fade;-><init>()V

    invoke-virtual {p0, p1}, Ldef/awi;->setEnterTransition(Ljava/lang/Object;)V

    .line 55
    new-instance p1, Landroid/transition/Explode;

    invoke-direct {p1}, Landroid/transition/Explode;-><init>()V

    invoke-virtual {p0, p1}, Ldef/awi;->setExitTransition(Ljava/lang/Object;)V

    .line 56
    new-instance p1, Landroid/transition/Fade;

    invoke-direct {p1}, Landroid/transition/Fade;-><init>()V

    invoke-virtual {p0, p1}, Ldef/awi;->setReenterTransition(Ljava/lang/Object;)V

    .line 57
    new-instance p1, Landroid/transition/Fade;

    invoke-direct {p1}, Landroid/transition/Fade;-><init>()V

    invoke-virtual {p0, p1}, Ldef/awi;->setReturnTransition(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 64
    invoke-virtual {p0}, Ldef/awi;->adg()I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 69
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 70
    invoke-virtual {p0, p1}, Ldef/awi;->aV(Landroid/view/View;)V

    .line 71
    iget-object p2, p0, Ldef/awi;->bYu:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method
