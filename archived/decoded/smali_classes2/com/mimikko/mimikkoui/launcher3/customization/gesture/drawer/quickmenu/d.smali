.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;
.super Ldef/ayk;
.source "QuickMenuManager.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;
.implements Ldef/ayo;


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickMenuManager"


# instance fields
.field private coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

.field private coV:Z

.field private coW:Landroid/view/ViewGroup;

.field private cox:Z


# direct methods
.method private constructor <init>(Z)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ldef/ayk;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coV:Z

    .line 31
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->cox:Z

    return-void
.end method

.method public static akA()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->dP(Z)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    move-result-object v0

    return-object v0
.end method

.method private akB()V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coW:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    .line 152
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getQuickMenuPoolView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getQuickMenuRecyclerView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v2

    .line 151
    invoke-static {v0, v1, v2}, Ldef/azp;->a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method private akC()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coW:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getQuickMenuRecyclerView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/azp;->b(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method private akD()V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coW:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/azp;->eD(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic akF()V
    .locals 2

    const/4 v0, 0x0

    .line 110
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coV:Z

    .line 111
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akD()V

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setVisibility(I)V

    return-void
.end method

.method private synthetic akG()V
    .locals 2

    const/4 v0, 0x1

    .line 88
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coV:Z

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coW:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    .line 90
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getQuickMenuRecyclerView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v1

    .line 89
    invoke-static {v0, v1}, Ldef/azp;->a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method public static dP(Z)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;
    .locals 1

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;-><init>(Z)V

    return-object v0
.end method

.method public static synthetic lambda$Q-KiA_yR9fagg3c5SvcQbhQ980s(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->m(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static synthetic lambda$UtbGQzVbU-kTotAe-R23L7Pw5aY(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akG()V

    return-void
.end method

.method public static synthetic lambda$aEQYbWpSqnHf5s9h2LiNeiD3K0w(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akF()V

    return-void
.end method

.method public static synthetic lambda$bzVdi5p5H0DxuK8nxfB60APKVVE(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akC()V

    return-void
.end method

.method public static synthetic lambda$mAFhXOIMaqwZSCG5qdv2OgHGpm8(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akB()V

    return-void
.end method

.method private synthetic m(Landroid/view/ViewGroup;)V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coW:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    .line 143
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getQuickMenuRecyclerView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v1

    .line 142
    invoke-static {v0, v1, p1}, Ldef/azp;->a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public agG()V
    .locals 0

    return-void
.end method

.method public akE()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public akp()Landroid/view/View;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    return-object v0
.end method

.method public akq()Z
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aks()Z

    move-result v0

    return v0
.end method

.method public i(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coW:Landroid/view/ViewGroup;

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 48
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    .line 49
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setQuickMenuManager(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V

    .line 50
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setItemOperateCallback(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;)V

    .line 51
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$mAFhXOIMaqwZSCG5qdv2OgHGpm8;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$mAFhXOIMaqwZSCG5qdv2OgHGpm8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setQuickPoolOpenedRunnable(Ljava/lang/Runnable;)V

    .line 52
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$bzVdi5p5H0DxuK8nxfB60APKVVE;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$bzVdi5p5H0DxuK8nxfB60APKVVE;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setQuickPoolClosedRunnable(Ljava/lang/Runnable;)V

    .line 53
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->cox:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setEnabled(Z)V

    .line 54
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->cox:Z

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setPreviewState(Z)V

    .line 55
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    return-object p1
.end method

.method public isShowing()Z
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public k(Landroid/view/ViewGroup;)V
    .locals 1

    .line 141
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$Q-KiA_yR9fagg3c5SvcQbhQ980s;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$Q-KiA_yR9fagg3c5SvcQbhQ980s;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;Landroid/view/ViewGroup;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ly(I)V
    .locals 4

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->onBackPressed()Z

    move-result v0

    if-nez v0, :cond_2

    .line 102
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coV:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 105
    :cond_0
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30016

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 106
    invoke-static {p1}, Ldef/ayj;->lt(I)I

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 109
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$aEQYbWpSqnHf5s9h2LiNeiD3K0w;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$aEQYbWpSqnHf5s9h2LiNeiD3K0w;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V

    invoke-virtual {p1, v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->c(ILjava/lang/Runnable;)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public n(IZ)V
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->onBackPressed()Z

    move-result v0

    if-nez v0, :cond_2

    .line 121
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coV:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    const-string p1, "QuickMenuManager"

    const-string p2, "hidden not alreadyOnHome"

    .line 125
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 128
    :cond_1
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->ly(I)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public onHidden()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public show(I)V
    .locals 3

    .line 84
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const v2, 0x30018

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 85
    invoke-super {p0, p1}, Ldef/ayk;->show(I)V

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->agG()V

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->coU:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;

    invoke-static {p1}, Ldef/ayj;->lt(I)I

    move-result p1

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$UtbGQzVbU-kTotAe-R23L7Pw5aY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$d$UtbGQzVbU-kTotAe-R23L7Pw5aY;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->b(ILjava/lang/Runnable;)V

    return-void
.end method

.method public z(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
