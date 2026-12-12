.class public Lcom/mimikko/servant/function/choose/ServantChooseActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "ServantChooseActivity.java"

# interfaces
.implements Lcom/mimikko/servant/function/choose/a$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;,
        Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/servant/function/choose/b;",
        ">;",
        "Lcom/mimikko/servant/function/choose/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/servant/choose"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantChooseActivity"


# instance fields
.field private dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

.field private mDialog:Landroid/app/Dialog;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private a(Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 5

    .line 96
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 99
    :cond_0
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/servant/b$h;->ic_prompt_clean_100dp:I

    .line 100
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->servant_clear_model_msg:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 101
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->cancel:I

    const/4 v2, 0x0

    .line 102
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->ok:I

    new-instance v2, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$Esic0Khv6mZYmHMM3SPmO1irORE;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$Esic0Khv6mZYmHMM3SPmO1irORE;-><init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;Lcom/mimikko/servant/beans/ServantItemModel;)V

    .line 103
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 118
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic a(Lcom/mimikko/servant/beans/ServantItemModel;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 104
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 105
    invoke-static {p2}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    move-result p3

    .line 106
    invoke-static {p2}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result p2

    if-eqz p3, :cond_0

    if-nez p2, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u5220\u9664\u6210\u529f!"

    invoke-static {p2, p3}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 p2, 0x3

    .line 109
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 110
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->jW(Ljava/lang/String;)Z

    move-result p2

    const-string p3, "ServantChooseActivity"

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  onDeleteServantModel success "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " servantId "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p2

    const p3, 0x30028

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 113
    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->oo()V

    goto :goto_0

    .line 115
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "\u5220\u9664\u5931\u8d25!"

    invoke-static {p1, p2}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private axv()V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->clearAll()V

    .line 132
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->showLoading()V

    .line 133
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/choose/b;->axv()V

    return-void
.end method

.method private axx()Z
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic l(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 64
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/ServantItemModel;

    if-nez p1, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    .line 69
    sget p3, Lcom/mimikko/servant/b$i;->tv_servant_choose_delete:I

    if-ne p2, p3, :cond_1

    .line 70
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->a(Lcom/mimikko/servant/beans/ServantItemModel;)V

    goto :goto_0

    .line 71
    :cond_1
    sget p3, Lcom/mimikko/servant/b$i;->tv_servant_choose_status:I

    if-ne p2, p3, :cond_2

    .line 72
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result p2

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 84
    :pswitch_1
    iget-object p2, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/servant/function/choose/b;->e(Lcom/mimikko/servant/beans/ServantItemModel;)V

    const/16 p2, 0x8

    .line 85
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 86
    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->oo()V

    goto :goto_0

    .line 76
    :pswitch_2
    iget-object p2, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/servant/function/choose/b;->d(Lcom/mimikko/servant/beans/ServantItemModel;)V

    goto :goto_0

    .line 79
    :pswitch_3
    iget-object p2, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/servant/function/choose/b;->c(Lcom/mimikko/servant/beans/ServantItemModel;)V

    :cond_2
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static synthetic lambda$2N9Aa-jPh6GnIKuuQSKdPn_bkuM(Lcom/mimikko/servant/function/choose/ServantChooseActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->l(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$Esic0Khv6mZYmHMM3SPmO1irORE(Lcom/mimikko/servant/function/choose/ServantChooseActivity;Lcom/mimikko/servant/beans/ServantItemModel;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->a(Lcom/mimikko/servant/beans/ServantItemModel;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$Sd26KmuzfVZe56o2EugYkVNjEsY(Lcom/mimikko/servant/function/choose/ServantChooseActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->axv()V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 46
    sget v0, Lcom/mimikko/servant/b$i;->servant_choose_recycler:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    return-void
.end method

.method public aca()V
    .locals 4

    const/4 v0, 0x1

    .line 51
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->eP(Z)V

    .line 52
    new-instance v1, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    iget-object v2, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->cYO:Ldef/bih;

    check-cast v2, Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {v2}, Lcom/mimikko/servant/function/choose/b;->axy()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;-><init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;Ljava/util/List;)V

    iput-object v1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    .line 53
    iget-object v1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 54
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 55
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;

    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/servant/b$g;->servant_list_item_space:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;-><init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 56
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    new-instance v1, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$Sd26KmuzfVZe56o2EugYkVNjEsY;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$Sd26KmuzfVZe56o2EugYkVNjEsY;-><init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 57
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->axv()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    new-instance v1, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$Sd26KmuzfVZe56o2EugYkVNjEsY;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$Sd26KmuzfVZe56o2EugYkVNjEsY;-><init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    new-instance v1, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$2N9Aa-jPh6GnIKuuQSKdPn_bkuM;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/choose/-$$Lambda$ServantChooseActivity$2N9Aa-jPh6GnIKuuQSKdPn_bkuM;-><init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->axw()Lcom/mimikko/servant/function/choose/b;

    move-result-object v0

    return-object v0
.end method

.method public aeq()V
    .locals 1

    .line 124
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->aeq()V

    .line 125
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method protected axw()Lcom/mimikko/servant/function/choose/b;
    .locals 1

    .line 138
    new-instance v0, Lcom/mimikko/servant/function/choose/b;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/choose/b;-><init>(Lcom/mimikko/servant/function/choose/a$a;)V

    return-object v0
.end method

.method public dismissDialog()V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 175
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 176
    iput-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method public fc(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 160
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->auu()V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 143
    sget v0, Lcom/mimikko/servant/b$l;->activity_servant_choose:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 186
    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dismissDialog()V

    .line 187
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method

.method public oo()V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->dga:Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->notifyDataSetChanged()V

    return-void
.end method

.method public showDialog()V
    .locals 1

    .line 166
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->axx()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity;->mDialog:Landroid/app/Dialog;

    return-void

    :cond_1
    :goto_0
    return-void
.end method
