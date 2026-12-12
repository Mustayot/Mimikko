.class public abstract Ldef/bfw;
.super Ldef/bfv;
.source "BasePageFragment.java"


# static fields
.field private static final ANIM_DUR:I = 0xdc

.field public static final cRU:J = 0x5L


# instance fields
.field protected cRV:Z

.field protected cRW:Z

.field protected cRX:Z

.field private cRY:Ljava/lang/Runnable;

.field private cqm:Z

.field protected mHandler:Landroid/os/Handler;

.field protected mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ldef/bfv;-><init>()V

    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/bfw;->mTag:Ljava/lang/String;

    return-void
.end method

.method private synthetic b(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 100
    iput-object v0, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    .line 101
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 102
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-eqz v1, :cond_0

    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onViewCreated: container is not empty"

    invoke-static {v1, v2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 107
    :cond_0
    invoke-virtual {p0}, Ldef/bfw;->getLayoutId()I

    move-result v1

    if-eqz v1, :cond_1

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldef/bfw;->mTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#lazyLoadLayout"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {p0}, Ldef/bfw;->getLayoutId()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/bfw;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#lazyLoadLayout"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 111
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 112
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 v1, 0xdc

    .line 113
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 114
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 116
    :cond_1
    invoke-virtual {p0, p1, p2}, Ldef/bfw;->a(Landroid/view/View;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 117
    iput-boolean p1, p0, Ldef/bfw;->cRV:Z

    .line 118
    invoke-virtual {p0}, Ldef/bfw;->atH()Z

    return-void
.end method

.method public static synthetic lambda$iWrg8bTHjlIJdGhKVUQECV1gzmY(Ldef/bfw;Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bfw;->b(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 89
    iget-object p1, p0, Ldef/bfw;->mTag:Ljava/lang/String;

    const-string p2, "onViewInitiated: "

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abstract ahz()V
.end method

.method protected atC()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected atD()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected atE()J
    .locals 2

    const-wide/16 v0, 0x5

    return-wide v0
.end method

.method public final atF()V
    .locals 1

    const/4 v0, 0x1

    .line 166
    iput-boolean v0, p0, Ldef/bfw;->cqm:Z

    const/4 v0, 0x0

    .line 167
    invoke-virtual {p0, v0}, Ldef/bfw;->eH(Z)Z

    return-void
.end method

.method public final atG()V
    .locals 1

    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, Ldef/bfw;->cRX:Z

    return-void
.end method

.method public atH()Z
    .locals 1

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p0, v0}, Ldef/bfw;->eH(Z)Z

    move-result v0

    return v0
.end method

.method public atI()Z
    .locals 1

    .line 182
    iget-boolean v0, p0, Ldef/bfw;->cRX:Z

    return v0
.end method

.method public eH(Z)Z
    .locals 2

    .line 190
    iget-boolean v0, p0, Ldef/bfw;->cRW:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/bfw;->cRV:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/bfw;->cRX:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ldef/bfw;->cqm:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_1

    .line 191
    :cond_0
    invoke-virtual {p0}, Ldef/bfw;->ahz()V

    const/4 p1, 0x1

    .line 192
    iput-boolean p1, p0, Ldef/bfw;->cRX:Z

    .line 193
    iput-boolean v1, p0, Ldef/bfw;->cqm:Z

    return p1

    :cond_1
    return v1
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 143
    invoke-super {p0, p1}, Ldef/bfv;->onActivityCreated(Landroid/os/Bundle;)V

    .line 144
    invoke-virtual {p0}, Ldef/bfw;->atH()Z

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 57
    invoke-super {p0, p1}, Ldef/bfv;->onCreate(Landroid/os/Bundle;)V

    .line 58
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Ldef/bfw;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 65
    invoke-virtual {p0}, Ldef/bfw;->atD()I

    move-result p3

    .line 66
    invoke-virtual {p0}, Ldef/bfw;->getLayoutId()I

    move-result v0

    .line 67
    invoke-virtual {p0}, Ldef/bfw;->atC()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    if-eqz p3, :cond_0

    .line 69
    invoke-virtual {p1, p3, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 71
    :cond_0
    new-instance p1, Landroid/widget/FrameLayout;

    iget-object p2, p0, Ldef/bfw;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_1
    if-eqz p3, :cond_3

    .line 75
    invoke-virtual {p1, p3, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 78
    invoke-virtual {p1, v0, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    return-object p2

    :cond_3
    if-eqz v0, :cond_4

    .line 82
    invoke-virtual {p1, v0, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, Ldef/bfw;->cRV:Z

    .line 131
    iget-object v0, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Ldef/bfw;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 133
    iput-object v0, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    .line 135
    :cond_0
    invoke-super {p0}, Ldef/bfv;->onDestroyView()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 94
    invoke-super {p0, p1, p2}, Ldef/bfv;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 95
    invoke-virtual {p0}, Ldef/bfw;->atC()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 96
    iget-object v0, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Ldef/bfw;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 99
    :cond_0
    new-instance v0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;

    invoke-direct {v0, p0, p1, p2}, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;-><init>(Ldef/bfw;Landroid/view/View;Landroid/os/Bundle;)V

    iput-object v0, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    .line 120
    iget-object p1, p0, Ldef/bfw;->mTag:Ljava/lang/String;

    const-string p2, "post lazy Initiated: "

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object p1, p0, Ldef/bfw;->mHandler:Landroid/os/Handler;

    iget-object p2, p0, Ldef/bfw;->cRY:Ljava/lang/Runnable;

    invoke-virtual {p0}, Ldef/bfw;->atE()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 123
    :cond_1
    invoke-virtual {p0, p1, p2}, Ldef/bfw;->a(Landroid/view/View;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 124
    iput-boolean p1, p0, Ldef/bfw;->cRV:Z

    :goto_0
    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 0

    .line 152
    invoke-super {p0, p1}, Ldef/bfv;->setUserVisibleHint(Z)V

    .line 153
    iput-boolean p1, p0, Ldef/bfw;->cRW:Z

    .line 154
    invoke-virtual {p0}, Ldef/bfw;->atH()Z

    return-void
.end method
