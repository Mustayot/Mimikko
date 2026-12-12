.class public Lcom/mimikko/user/function/award/MyAwardActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "MyAwardActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/award/a$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/award/MyAwardActivity$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/award/a$b;",
        ">;",
        "Lcom/mimikko/user/function/award/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/my_award"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MyAwardActivity"


# instance fields
.field private cvG:I

.field private dlT:Landroid/support/v7/widget/RecyclerView;

.field private dlU:Landroid/support/v7/widget/RecyclerView;

.field private dlV:Landroid/widget/LinearLayout;

.field private dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

.field private dlX:Lcom/mimikko/user/function/award/c;

.field private dlY:Landroid/widget/TextView;

.field private dlZ:Landroid/widget/TextView;

.field private dma:Lcom/mimikko/user/function/award/MyAwardActivity$a;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/award/MyAwardActivity;)Lcom/mimikko/user/function/award/c;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    return-object p0
.end method

.method private synthetic a(Lcom/mimikko/user/function/award/c;I)V
    .locals 0

    .line 148
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/award/a$b;

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/award/a$b;->oS(I)V

    return-void
.end method

.method private a(Ldef/bfz;Ljava/lang/String;)V
    .locals 6

    .line 304
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    .line 306
    invoke-virtual {p1}, Ldef/bfz;->atK()Landroid/widget/ImageView;

    move-result-object v3

    .line 307
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 308
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    move-object v1, p0

    move-object v2, p2

    .line 305
    invoke-virtual/range {v0 .. v5}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 2

    .line 130
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/center"

    .line 131
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "which_tab"

    const-string v1, "task"

    .line 132
    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const/high16 v0, 0x4000000

    .line 133
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    .line 134
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 135
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->finish()V

    return-void
.end method

.method private azv()V
    .locals 3

    .line 295
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$q;->text_reward_rule_title:I

    .line 296
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->text_reward_rule_content:I

    .line 297
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    const v1, 0x800003

    .line 298
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->know:I

    const/4 v2, 0x0

    .line 299
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 300
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic azw()V
    .locals 0

    .line 213
    invoke-static {p0}, Ldef/blq;->aq(Landroid/app/Activity;)Z

    return-void
.end method

.method private b(Lcom/mimikko/user/function/award/d;)V
    .locals 5

    .line 272
    iget-object v0, p1, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/award/e;

    .line 273
    iget v3, v1, Lcom/mimikko/user/function/award/e;->progress:I

    iget v4, p1, Lcom/mimikko/user/function/award/d;->dmu:I

    if-le v3, v4, :cond_0

    .line 274
    iget v0, v1, Lcom/mimikko/user/function/award/e;->progress:I

    iget p1, p1, Lcom/mimikko/user/function/award/d;->dmu:I

    sub-int p1, v0, p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 278
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlY:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/user/b$q;->text_next_get_reward_value:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-virtual {p0, v1, v3}, Lcom/mimikko/user/function/award/MyAwardActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->azv()V

    return-void
.end method

.method private synthetic c(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 242
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->kn(Ljava/lang/String;)V

    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 172
    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 118
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/function/award/MyAwardAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/AwardModel;

    if-eqz p1, :cond_0

    .line 120
    iget-object p1, p1, Lcom/mimikko/user/beans/AwardModel;->id:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->kn(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private kn(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 285
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    .line 286
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/award/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/award/a$b;->kn(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic l(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 256
    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public static synthetic lambda$3McOUBiRBPUA3-oNLjYMrJODtuQ(Lcom/mimikko/user/function/award/MyAwardActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->l(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$bEbWRwXk3TTI8_8ymA-AwXnp-TI(Lcom/mimikko/user/function/award/MyAwardActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$cPILGZ9B98j10fX5HeoRWU2yOLM(Lcom/mimikko/user/function/award/MyAwardActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/award/MyAwardActivity;->c(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$jnBqVvi_OmuFRlSlnELagv_aPuM(Lcom/mimikko/user/function/award/MyAwardActivity;Lcom/mimikko/user/function/award/c;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Lcom/mimikko/user/function/award/c;I)V

    return-void
.end method

.method public static synthetic lambda$nUD7kFv-Z96LpBnFHbaFLyrrW5I(Lcom/mimikko/user/function/award/MyAwardActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->azw()V

    return-void
.end method

.method public static synthetic lambda$sQS4kRjWlh7JQAWwos3Aae_XYdI(Lcom/mimikko/user/function/award/MyAwardActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$tJZzzkEXsIr-2H4s1nK6rATZCdI(Lcom/mimikko/user/function/award/MyAwardActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/award/MyAwardActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/function/award/d;)V
    .locals 2
    .param p1    # Lcom/mimikko/user/function/award/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    .line 208
    iget-object v0, p1, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 209
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->b(Lcom/mimikko/user/function/award/d;)V

    .line 210
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dma:Lcom/mimikko/user/function/award/MyAwardActivity$a;

    iget v1, p1, Lcom/mimikko/user/function/award/d;->dmu:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->oQ(I)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    iget v1, p1, Lcom/mimikko/user/function/award/d;->dmu:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/award/c;->oQ(I)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    iget-object p1, p1, Lcom/mimikko/user/function/award/d;->dmw:Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/award/c;->bA(Ljava/util/List;)V

    .line 213
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlU:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$nUD7kFv-Z96LpBnFHbaFLyrrW5I;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$nUD7kFv-Z96LpBnFHbaFLyrrW5I;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public a(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 177
    invoke-direct {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->dismissDialog()V

    const-string v0, "MyAwardActivity"

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onExchangeComplete success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", exchangeId ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 180
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/MyAwardAdapter;->getData()Ljava/util/List;

    move-result-object p1

    .line 181
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/user/beans/AwardModel;

    .line 182
    iget-object v1, p3, Lcom/mimikko/user/beans/AwardModel;->id:Ljava/lang/String;

    invoke-static {v1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 183
    iput-boolean v0, p3, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    .line 184
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/MyAwardAdapter;->notifyDataSetChanged()V

    return-void

    .line 188
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/c;->getData()Ljava/util/List;

    move-result-object p1

    .line 189
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/user/function/award/e;

    .line 190
    iget-object v1, p3, Lcom/mimikko/user/function/award/e;->dmy:Ljava/lang/String;

    invoke-static {v1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 191
    iput-boolean v0, p3, Lcom/mimikko/user/function/award/e;->exchanged:Z

    .line 192
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/c;->notifyDataSetChanged()V

    return-void

    .line 197
    :cond_3
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "\u5151\u6362\u5931\u8d25!"

    .line 198
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 200
    :cond_4
    invoke-static {p0, p3}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 267
    sget v0, Lcom/mimikko/user/b$l;->common_new_toolbar:I

    return v0
.end method

.method public abY()V
    .locals 2

    .line 84
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->abY()V

    const/4 v0, 0x1

    .line 85
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->eP(Z)V

    .line 86
    sget v0, Lcom/mimikko/user/b$i;->rlv_reward_progress:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlU:Landroid/support/v7/widget/RecyclerView;

    .line 87
    sget v0, Lcom/mimikko/user/b$i;->ll_reward_header:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlV:Landroid/widget/LinearLayout;

    .line 88
    sget v0, Lcom/mimikko/user/b$i;->tv_reward_next_value:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlY:Landroid/widget/TextView;

    .line 89
    sget v0, Lcom/mimikko/user/b$i;->tv_reward_rule:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlZ:Landroid/widget/TextView;

    .line 90
    sget v0, Lcom/mimikko/user/b$i;->rlv_reward_list:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlT:Landroid/support/v7/widget/RecyclerView;

    .line 91
    new-instance v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/award/MyAwardActivity$a;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dma:Lcom/mimikko/user/function/award/MyAwardActivity$a;

    .line 92
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlU:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dma:Lcom/mimikko/user/function/award/MyAwardActivity$a;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 98
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cvG:I

    .line 100
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlU:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 101
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlT:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bgm;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bgm;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 102
    new-instance v0, Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/award/MyAwardAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    .line 103
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlT:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 105
    new-instance v0, Lcom/mimikko/user/function/award/c;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/award/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    .line 106
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlU:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 107
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->asy()V

    return-void
.end method

.method public acf()V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlZ:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$bEbWRwXk3TTI8_8ymA-AwXnp-TI;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$bEbWRwXk3TTI8_8ymA-AwXnp-TI;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    new-instance v1, Lcom/mimikko/user/function/award/-$$Lambda$UBUYiKzv4RbXjaBZpWx5RxXnkC0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/award/-$$Lambda$UBUYiKzv4RbXjaBZpWx5RxXnkC0;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/award/MyAwardAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 117
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    new-instance v1, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$tJZzzkEXsIr-2H4s1nK6rATZCdI;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$tJZzzkEXsIr-2H4s1nK6rATZCdI;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/award/MyAwardAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 125
    sget v0, Lcom/mimikko/user/b$q;->text_title_menu:I

    new-instance v1, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$sQS4kRjWlh7JQAWwos3Aae_XYdI;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$sQS4kRjWlh7JQAWwos3Aae_XYdI;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/award/MyAwardActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 138
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_user_task:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 140
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    .line 139
    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 142
    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getMenuTextView()Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    .line 143
    invoke-virtual {v1, v0, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlX:Lcom/mimikko/user/function/award/c;

    new-instance v1, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$jnBqVvi_OmuFRlSlnELagv_aPuM;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$jnBqVvi_OmuFRlSlnELagv_aPuM;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/award/c;->a(Lcom/mimikko/user/function/award/c$a;)V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->azu()Lcom/mimikko/user/function/award/a$b;

    move-result-object v0

    return-object v0
.end method

.method public aeq()V
    .locals 1

    .line 319
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->aeq()V

    .line 320
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    if-eqz v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/user/function/award/MyAwardAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public asy()V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/award/MyAwardAdapter;->showLoading()V

    .line 291
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/award/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/award/a$b;->asy()V

    return-void
.end method

.method protected azu()Lcom/mimikko/user/function/award/a$b;
    .locals 1

    .line 74
    new-instance v0, Lcom/mimikko/user/function/award/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/award/b;-><init>()V

    return-object v0
.end method

.method public b(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 219
    sget v0, Lcom/mimikko/user/b$q;->dialog_reward_no_complete_tip:I

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/award/MyAwardActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 220
    iget p2, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cvG:I

    invoke-static {p1, p2}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 221
    new-instance p2, Ldef/bfz$a;

    .line 222
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/mimikko/user/b$h;->blank_loading:I

    .line 223
    invoke-virtual {p2, v0}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object p2

    .line 224
    invoke-virtual {p2, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v0, 0x0

    .line 225
    invoke-virtual {p1, p2, v0}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 226
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 227
    invoke-direct {p0, p1, p3}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Ldef/bfz;Ljava/lang/String;)V

    .line 228
    invoke-virtual {p1}, Ldef/bfz;->show()V

    .line 229
    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public b(ZLjava/util/List;)V
    .locals 3
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/AwardModel;",
            ">;)V"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/award/MyAwardAdapter;->clearAll()V

    const-string v0, "MyAwardActivity"

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLoadRewardListComplete success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", list="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 157
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 158
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {p1, p2}, Lcom/mimikko/user/function/award/MyAwardAdapter;->addAll(Ljava/util/Collection;)V

    goto :goto_0

    .line 160
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/MyAwardAdapter;->auv()V

    goto :goto_0

    .line 163
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlW:Lcom/mimikko/user/function/award/MyAwardAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/MyAwardAdapter;->auu()V

    :goto_0
    return-void
.end method

.method public g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 234
    sget v0, Lcom/mimikko/user/b$q;->dialog_reward_complete_tip:I

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/award/MyAwardActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 235
    iget v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->cvG:I

    invoke-static {p2, v0}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object p2

    .line 236
    new-instance v0, Ldef/bfz$a;

    .line 237
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$h;->blank_loading:I

    .line 238
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    .line 239
    invoke-virtual {v0, p2}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v1, 0x0

    .line 240
    invoke-virtual {p2, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$q;->dialog_reward_positive_text:I

    new-instance v1, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$cPILGZ9B98j10fX5HeoRWU2yOLM;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$cPILGZ9B98j10fX5HeoRWU2yOLM;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;Ljava/lang/String;)V

    .line 241
    invoke-virtual {p2, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 243
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 244
    invoke-direct {p0, p1, p3}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Ldef/bfz;Ljava/lang/String;)V

    .line 245
    invoke-virtual {p1}, Ldef/bfz;->show()V

    .line 246
    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 69
    sget v0, Lcom/mimikko/user/b$l;->activity_my_reward:I

    return v0
.end method

.method public km(Ljava/lang/String;)V
    .locals 2

    .line 251
    new-instance v0, Ldef/bfz$a;

    .line 252
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_failed_100dp:I

    .line 253
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    .line 254
    invoke-virtual {v0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v1, 0x0

    .line 255
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$3McOUBiRBPUA3-oNLjYMrJODtuQ;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/award/-$$Lambda$MyAwardActivity$3McOUBiRBPUA3-oNLjYMrJODtuQ;-><init>(Lcom/mimikko/user/function/award/MyAwardActivity;)V

    .line 256
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 79
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity;->dlV:Landroid/widget/LinearLayout;

    sget p2, Lcom/mimikko/user/b$f;->toolbarBackgroundCustom:I

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 313
    invoke-direct {p0}, Lcom/mimikko/user/function/award/MyAwardActivity;->dismissDialog()V

    .line 314
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
