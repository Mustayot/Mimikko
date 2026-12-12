.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;
.super Ljava/lang/Object;
.source "ServicePageImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;


# static fields
.field private static final TAG:Ljava/lang/String; = "ServicePageImpl"

.field public static final cjB:Ljava/lang/String; = "com.mimikko.mimikkoui.servicepage_service.ServicePageService"


# instance fields
.field private cwS:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;

.field cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

.field private mContext:Landroid/content/Context;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Qz()V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwS:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;

    sget v1, Ldef/bak$i;->recycler_view:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 48
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->anB()Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 51
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->anz()V

    return-void
.end method

.method private synthetic anK()V
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->d(Landroid/content/Context;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static synthetic lambda$uqElqUWyLoxa1-AOL1HMfOWInPY(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->anK()V

    return-void
.end method


# virtual methods
.method public f(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .locals 2

    .line 38
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    .line 39
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Ldef/bak$l;->service_page:I

    const/4 v1, 0x0

    .line 40
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwS:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;

    .line 41
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->Qz()V

    .line 42
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 43
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwS:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;

    return-object p1
.end method

.method public gK(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30012
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string v0, "com.mimikko.mimikkoui.servicepage_service.ServicePageService"

    .line 87
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "ServicePageImpl"

    const-string v0, "scrollInAction: service page"

    .line 88
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->ahi()V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anI()V

    .line 82
    :cond_0
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anG()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ServicePageImpl"

    const-string v1, "onResume: cards changed"

    .line 59
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->cwT:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->anz()V

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anH()V

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-eqz v0, :cond_1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$ServicePageImpl$uqElqUWyLoxa1-AOL1HMfOWInPY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$ServicePageImpl$uqElqUWyLoxa1-AOL1HMfOWInPY;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageImpl;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
