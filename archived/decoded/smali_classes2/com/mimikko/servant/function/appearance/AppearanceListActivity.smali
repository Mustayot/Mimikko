.class public Lcom/mimikko/servant/function/appearance/AppearanceListActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "AppearanceListActivity.java"

# interfaces
.implements Lcom/mimikko/servant/function/appearance/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/servant/function/appearance/a$a;",
        ">;",
        "Lcom/mimikko/servant/function/appearance/a$b;"
    }
.end annotation


# instance fields
.field private bXI:Landroid/app/Dialog;

.field private dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/servant/beans/ServantAppearanceData;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 99
    iget-object p2, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/appearance/a$a;

    invoke-interface {p2, p1}, Lcom/mimikko/servant/function/appearance/a$a;->b(Lcom/mimikko/servant/beans/ServantAppearanceData;)V

    return-void
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 0

    .line 74
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$a;

    invoke-interface {p1}, Lcom/mimikko/servant/function/appearance/a$a;->axu()V

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 77
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 78
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ge p3, p2, :cond_0

    .line 79
    iget-object p2, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/appearance/a$a;

    invoke-interface {p2, p1, p3}, Lcom/mimikko/servant/function/appearance/a$a;->m(Ljava/util/List;I)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$cCZQXdwJHjFNNSiTAUkNSBTp-ls(Lcom/mimikko/servant/function/appearance/AppearanceListActivity;Lcom/mimikko/servant/beans/ServantAppearanceData;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->a(Lcom/mimikko/servant/beans/ServantAppearanceData;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$tKlpp3mCLQvApryb3fs65VnJSAI(Lcom/mimikko/servant/function/appearance/AppearanceListActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$wrrtMSiA1dYLa2dgZPdRB5_mzys(Lcom/mimikko/servant/function/appearance/AppearanceListActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/ServantAppearanceData;)V
    .locals 5

    .line 95
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/servant/b$h;->ic_prompt_download_100dp:I

    .line 96
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->servant_download_appearance_msg:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 97
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v1, v2}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->cancel:I

    const/4 v2, 0x0

    .line 98
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->ok:I

    new-instance v2, Lcom/mimikko/servant/function/appearance/-$$Lambda$AppearanceListActivity$cCZQXdwJHjFNNSiTAUkNSBTp-ls;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/servant/function/appearance/-$$Lambda$AppearanceListActivity$cCZQXdwJHjFNNSiTAUkNSBTp-ls;-><init>(Lcom/mimikko/servant/function/appearance/AppearanceListActivity;Lcom/mimikko/servant/beans/ServantAppearanceData;)V

    .line 99
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 100
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 1

    .line 50
    sget v0, Lcom/mimikko/servant/b$i;->recycler_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 v0, 0x1

    .line 51
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 5

    .line 57
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 58
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v2}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 59
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v3}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 60
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 61
    iget-object v2, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v3, Ldef/bgm;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v0, v4, v1}, Ldef/bgm;-><init>(IIZZ)V

    invoke-virtual {v2, v3}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 63
    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/support/v7/widget/RecyclerView;->getPaddingLeft()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v3}, Landroid/support/v7/widget/RecyclerView;->getPaddingTop()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 64
    invoke-virtual {v4}, Landroid/support/v7/widget/RecyclerView;->getPaddingRight()I

    move-result v4

    .line 63
    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/support/v7/widget/RecyclerView;->setPadding(IIII)V

    .line 65
    new-instance v0, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    .line 66
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 68
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$a;

    invoke-virtual {p0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/appearance/a$a;->q(Landroid/content/Intent;)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 74
    sget v0, Lcom/mimikko/servant/b$n;->save:I

    new-instance v1, Lcom/mimikko/servant/function/appearance/-$$Lambda$AppearanceListActivity$tKlpp3mCLQvApryb3fs65VnJSAI;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/appearance/-$$Lambda$AppearanceListActivity$tKlpp3mCLQvApryb3fs65VnJSAI;-><init>(Lcom/mimikko/servant/function/appearance/AppearanceListActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    new-instance v1, Lcom/mimikko/servant/function/appearance/-$$Lambda$AppearanceListActivity$wrrtMSiA1dYLa2dgZPdRB5_mzys;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/appearance/-$$Lambda$AppearanceListActivity$wrrtMSiA1dYLa2dgZPdRB5_mzys;-><init>(Lcom/mimikko/servant/function/appearance/AppearanceListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    return-void
.end method

.method public ach()V
    .locals 1

    .line 105
    invoke-virtual {p0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->axt()V

    .line 109
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->bXI:Landroid/app/Dialog;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 25
    invoke-virtual {p0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->axs()Lcom/mimikko/servant/function/appearance/b;

    move-result-object v0

    return-object v0
.end method

.method protected axs()Lcom/mimikko/servant/function/appearance/b;
    .locals 1

    .line 45
    new-instance v0, Lcom/mimikko/servant/function/appearance/b;

    invoke-direct {v0}, Lcom/mimikko/servant/function/appearance/b;-><init>()V

    return-object v0
.end method

.method public axt()V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->bXI:Landroid/app/Dialog;

    return-void
.end method

.method public bn(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantAppearanceData;",
            ">;)V"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 87
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->clearAll()V

    .line 88
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->addAll(Ljava/util/Collection;)V

    .line 90
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->dfP:Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 35
    sget v0, Lcom/mimikko/servant/b$l;->layout_common_list:I

    return v0
.end method

.method protected onDestroy()V
    .locals 0

    .line 127
    invoke-virtual {p0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->axt()V

    .line 128
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method

.method public onFinish()V
    .locals 0

    .line 122
    invoke-virtual {p0}, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;->finish()V

    return-void
.end method
