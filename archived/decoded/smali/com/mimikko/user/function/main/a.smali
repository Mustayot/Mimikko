.class public Lcom/mimikko/user/function/main/a;
.super Ldef/bjq;
.source "MinePageFragment.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;
.implements Lcom/mimikko/user/function/main/b$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/main/a$a;,
        Lcom/mimikko/user/function/main/a$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MinePageFragment"

.field public static final dqx:Ljava/lang/String; = "path_logout"

.field private static final dqy:I = 0xc8


# instance fields
.field private dmn:Ldef/blo;

.field private dqA:Landroid/widget/ImageView;

.field private dqB:Landroid/widget/TextView;

.field private dqC:Landroid/widget/ImageView;

.field private dqD:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private dqE:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private dqF:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private dqG:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private dqH:Landroid/support/v7/widget/RecyclerView;

.field private dqI:Landroid/view/View;

.field private dqJ:Landroid/widget/TextView;

.field private dqK:Landroid/widget/TextView;

.field private dqL:Landroid/view/View;

.field private dqM:Landroid/support/v7/widget/RecyclerView;

.field private dqN:Lcom/mimikko/user/function/main/a$a;

.field private dqO:Z

.field private dqP:Lcom/mimikko/user/beans/UserVipInfo;

.field dqQ:Lcom/mimikko/user/function/main/b$a;

.field private dqz:Landroid/widget/TextView;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/a;)Landroid/content/Context;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/a;Lcom/mimikko/user/beans/UserVipInfo;)Lcom/mimikko/user/beans/UserVipInfo;
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/a;Ljava/lang/String;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->kQ(Ljava/lang/String;)V

    return-void
.end method

.method public static aAU()Lcom/mimikko/user/function/main/a;
    .locals 1

    .line 120
    new-instance v0, Lcom/mimikko/user/function/main/a;

    invoke-direct {v0}, Lcom/mimikko/user/function/main/a;-><init>()V

    return-object v0
.end method

.method private aAV()Z
    .locals 1

    # PATCH v7 (T2 显示): 语义回到「用户名是否为空」。
    #   恒返回 true 时 aAW() 永远走 :cond_0，只能显示「设置用户名」，真实名字被读出却不用。
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->getUserName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method private aAW()V
    .locals 3

    .line 242
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->getUserName()Ljava/lang/String;

    move-result-object v0

    .line 243
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAV()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 244
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqB:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/user/b$q;->setting_user_name:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 245
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqC:Landroid/widget/ImageView;

    sget v2, Lcom/mimikko/user/b$h;->ic_profile_user:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x0

    .line 246
    iput-boolean v1, p0, Lcom/mimikko/user/function/main/a;->dqO:Z

    goto :goto_0

    .line 248
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqB:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqC:Landroid/widget/ImageView;

    sget v2, Lcom/mimikko/user/b$h;->ic_btn_copy_14dp:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    # PATCH v7 (T2 改名): dqO 恒为 false。
    #   点名字 cD(): dqO==true 时直接 return（什么都不做）
    #   点头像 c()  : dqO==true 时改成复制名字
    #   上一版 T2 让名字显示出来 -> 走这里置 dqO=true -> 改名入口被关掉。
    #   名字照常显示，但两处点击都回到「改名对话框」。
    const/4 v1, 0x0

    .line 250
    iput-boolean v1, p0, Lcom/mimikko/user/function/main/a;->dqO:Z

    .line 252
    :goto_0
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqB:Landroid/widget/TextView;

    new-instance v2, Lcom/mimikko/user/function/main/-$$Lambda$a$Pi37Bswrz3RzC1fU0v8FdWQWJlw;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/main/-$$Lambda$a$Pi37Bswrz3RzC1fU0v8FdWQWJlw;-><init>(Lcom/mimikko/user/function/main/a;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqC:Landroid/widget/ImageView;

    new-instance v2, Lcom/mimikko/user/function/main/-$$Lambda$a$4K-hgZyJMYjj77pEO9YbB0EAWWY;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/user/function/main/-$$Lambda$a$4K-hgZyJMYjj77pEO9YbB0EAWWY;-><init>(Lcom/mimikko/user/function/main/a;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private aAX()V
    .locals 5

    .line 268
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/user/b$l;->dialog_setting_user_id:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 269
    sget v1, Lcom/mimikko/user/b$i;->setting_user_id_count:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 270
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 271
    sget v1, Lcom/mimikko/user/b$i;->setting_user_id:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 272
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 273
    new-instance v3, Ldef/bfz$a;

    iget-object v4, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v4, Lcom/mimikko/user/b$q;->setting_user_id:I

    invoke-virtual {v3, v4}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v3

    .line 274
    invoke-virtual {v3, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    sget v3, Lcom/mimikko/user/b$q;->ok:I

    new-instance v4, Lcom/mimikko/user/function/main/-$$Lambda$a$O6ju_b9izqfuqh0pukLrGl-e8qE;

    invoke-direct {v4, p0, v1}, Lcom/mimikko/user/function/main/-$$Lambda$a$O6ju_b9izqfuqh0pukLrGl-e8qE;-><init>(Lcom/mimikko/user/function/main/a;Landroid/widget/EditText;)V

    .line 275
    invoke-virtual {v0, v3, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    .line 279
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$a$2a9UDQRE4dK0Mq3RtYG8jneo4k0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$a$2a9UDQRE4dK0Mq3RtYG8jneo4k0;-><init>(Lcom/mimikko/user/function/main/a;)V

    .line 280
    invoke-virtual {v0, v1}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 281
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    .line 282
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x20008

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 285
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_0
    return-void
.end method

.method private aAZ()V
    .locals 2

    .line 398
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/mimikko/user/function/main/a$3;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/a$3;-><init>(Lcom/mimikko/user/function/main/a;)V

    invoke-static {v0, v1}, Ldef/bee;->a(Landroid/content/Context;Ldef/bed;)V

    return-void
.end method

.method private synthetic aBd()V
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Ldef/blr;->u(Landroid/app/Activity;)V

    return-void
.end method

.method private synthetic b(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 276
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 277
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->kR(Ljava/lang/String;)V

    return-void
.end method

.method private b(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 325
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getTitleList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/main/a;->bE(Ljava/util/List;)V

    .line 327
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getCreationTime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgs;->ie(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 329
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 330
    invoke-virtual {v1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 331
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgs;->e(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v0

    .line 333
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqD:Lcom/mimikko/user/widget/UserExtraInfoView;

    if-ltz v0, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "0"

    :goto_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 335
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqD:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->mine_page_extra_info_days:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(I)V

    .line 337
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqE:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getCoins()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 338
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqE:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->mine_page_extra_info_coins:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(I)V

    .line 340
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqF:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getLevel()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 341
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqF:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->mine_page_extra_info_level:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(I)V

    .line 343
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqG:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getExp()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 344
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqG:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v0, Lcom/mimikko/user/b$q;->mine_page_extra_info_exp:I

    invoke-virtual {p1, v0}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/main/a;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAW()V

    return-void
.end method

.method private bE(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;)V"
        }
    .end annotation

    .line 353
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqH:Landroid/support/v7/widget/RecyclerView;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 355
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    .line 356
    invoke-static {v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->cp(Landroid/content/Context;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object v0

    .line 357
    invoke-virtual {v0, p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->ag(Ljava/util/List;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$l;->item_user_title_icon:I

    .line 358
    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->jq(I)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$i;->image:I

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$a$UeYBAU0rk0-qTf_fogdTrM0u0Tw;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$a$UeYBAU0rk0-qTf_fogdTrM0u0Tw;-><init>(Lcom/mimikko/user/function/main/a;)V

    .line 359
    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/AutoAdapter$a;->b(ILdef/ij;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqH:Landroid/support/v7/widget/RecyclerView;

    .line 362
    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(Landroid/support/v7/widget/RecyclerView;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    .line 363
    invoke-virtual {p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->XQ()Lcom/mimikko/common/utils/AutoAdapter;

    return-void
.end method

.method private synthetic bx(Landroid/view/View;)V
    .locals 0

    .line 165
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAZ()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/main/a;)Landroid/content/Context;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private synthetic c(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 258
    iget-boolean p2, p0, Lcom/mimikko/user/function/main/a;->dqO:Z

    if-eqz p2, :cond_0

    .line 259
    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    invoke-static {p2, p1}, Ldef/bgp;->W(Landroid/content/Context;Ljava/lang/String;)Z

    .line 260
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    sget p2, Lcom/mimikko/user/b$q;->msg_copy_id_suc:I

    invoke-static {p1, p2}, Ldef/bht;->K(Landroid/content/Context;I)V

    goto :goto_0

    .line 262
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAX()V

    :goto_0
    return-void
.end method

.method private synthetic cD(Landroid/view/View;)V
    .locals 0

    .line 253
    iget-boolean p1, p0, Lcom/mimikko/user/function/main/a;->dqO:Z

    if-nez p1, :cond_0

    .line 254
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAX()V

    :cond_0
    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/main/a;)Landroid/content/Context;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/main/a;)Lcom/mimikko/user/beans/UserVipInfo;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    return-object p0
.end method

.method private synthetic f(Ljava/util/Map$Entry;)V
    .locals 3

    .line 360
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    .line 361
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/common/bean/e;

    invoke-virtual {v2}, Lcom/mimikko/common/bean/e;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 360
    invoke-virtual {v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method private kQ(Ljava/lang/String;)V
    .locals 2

    .line 219
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 220
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 221
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Av()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 222
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->default_avatar:I

    .line 223
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 224
    invoke-static {p0}, Lcom/bumptech/glide/d;->a(Landroid/support/v4/app/Fragment;)Lcom/bumptech/glide/l;

    move-result-object v1

    .line 225
    invoke-virtual {v1, p1}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    .line 226
    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqA:Landroid/widget/ImageView;

    .line 227
    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method private kR(Ljava/lang/String;)V
    .locals 2

    .line 297
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 298
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    const-string v0, "\u7528\u6237\u540d\u79f0\u4e0d\u80fd\u4e3a\u7a7a\uff01"

    invoke-static {p1, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    # PATCH: 服务器已死, 绕开网络直接本地改 ID
    :cond_0
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bma;->lC(Ljava/lang/String;)Z

    # PATCH v8 (T2c 去卡死): 摘掉 bma.fD(true)。
    #   fD() 内部是 bra.cs(entity).blockingGet() —— 在主线程上同步写本地库。
    #   库稍慢、或此刻 bma 锁被别的线程握着，主线程就一直等，
    #   表现正是「点确定的瞬间界面卡死、什么点不动」。
    #   ModifyUserName 这个标志位全项目无人读取（只有 fD 写、服务端回包时同步）；
    #   持久化本来就由 lC() 写 SharedPreferences(key_local_id)
    #   + 启动时 aCV() 读 SP 回填完成，这一步纯属多余。
    #   删掉后：名字照样能改，退出重进仍是新名字，界面不再卡。
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAW()V

    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30005

    invoke-virtual {v0, v1, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$2a9UDQRE4dK0Mq3RtYG8jneo4k0(Lcom/mimikko/user/function/main/a;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->m(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$4K-hgZyJMYjj77pEO9YbB0EAWWY(Lcom/mimikko/user/function/main/a;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/main/a;->c(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$O6ju_b9izqfuqh0pukLrGl-e8qE(Lcom/mimikko/user/function/main/a;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/main/a;->b(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$Pi37Bswrz3RzC1fU0v8FdWQWJlw(Lcom/mimikko/user/function/main/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->cD(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$UeYBAU0rk0-qTf_fogdTrM0u0Tw(Lcom/mimikko/user/function/main/a;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->f(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$aVHu__-hio5nx2WVnsq0dLVc9dk(Lcom/mimikko/user/function/main/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->bx(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$bLdqTkUwY3OA_QhK5QYzwNYMWQo(Lcom/mimikko/user/function/main/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aBd()V

    return-void
.end method

.method public static synthetic lambda$vT1RZzMTAyN_wobROKvGol4WxGU(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/main/a;->r(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private synthetic m(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 280
    iput-object p1, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private static synthetic r(Landroid/content/DialogInterface;I)V
    .locals 1

    const-string p0, "MinePageFragment"

    const-string p1, " onItemClick exit login"

    .line 506
    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const v0, 0x30002

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public aAY()V
    .locals 8

    .line 383
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqI:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v1, v1, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    if-lez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 384
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v0, v0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    if-gtz v0, :cond_1

    goto :goto_1

    .line 388
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqJ:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/user/b$q;->mine_page_vip_level_text:I

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v5, v5, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-virtual {p0, v1, v4}, Lcom/mimikko/user/function/main/a;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqK:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/user/b$q;->mine_page_vip_expire_time_text:I

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    new-instance v5, Ljava/util/Date;

    iget-object v6, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget-wide v6, v6, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    sget v6, Lcom/mimikko/user/b$q;->mine_page_vip_expire_time_format:I

    .line 390
    invoke-static {v4, v5, v6}, Ldef/bgs;->a(Landroid/content/Context;Ljava/util/Date;I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 389
    invoke-virtual {p0, v1, v3}, Lcom/mimikko/user/function/main/a;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public aBa()V
    .locals 1

    .line 529
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/main/b$a;->aBg()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    .line 530
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->aAY()V

    return-void
.end method

.method public aBb()V
    .locals 0

    return-void
.end method

.method public aBc()V
    .locals 1

    .line 540
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/main/b$a;->aBi()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/main/a;->b(Lcom/mimikko/user/beans/UserInformation;)V

    return-void
.end method

.method public aeq()V
    .locals 3

    .line 544
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 545
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$f;->textColorBlackTint_custom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    goto :goto_0

    .line 546
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 547
    :goto_0
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqD:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getPrimaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 548
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqD:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getSecondaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 550
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqE:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getPrimaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 551
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqE:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getSecondaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 553
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqG:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getPrimaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 554
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqG:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getSecondaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 556
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqF:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getPrimaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 557
    iget-object v2, p0, Lcom/mimikko/user/function/main/a;->dqF:Lcom/mimikko/user/widget/UserExtraInfoView;

    invoke-virtual {v2}, Lcom/mimikko/user/widget/UserExtraInfoView;->getSecondaryView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 559
    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->dqL:Landroid/view/View;

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public ahz()V
    .locals 2

    .line 469
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/main/b$a;->fy(Z)V

    .line 471
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dmn:Ldef/blo;

    invoke-interface {v0}, Ldef/blo;->aCB()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/main/a$5;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/a$5;-><init>(Lcom/mimikko/user/function/main/a;)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public ef(Z)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30006
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 373
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->aCX()Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 375
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getTitleList()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->bE(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 125
    sget v0, Lcom/mimikko/user/b$l;->fragment_mine_page:I

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 429
    invoke-super {p0, p1, p2, p3}, Ldef/bjq;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    .line 431
    invoke-static {p3}, Ldef/bec;->p(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "MinePageFragment"

    .line 432
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onActivityResult: avatarPath="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    :try_start_0
    invoke-static {p1}, Ldef/bgw;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 435
    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 436
    invoke-static {p3}, Lcom/mimikko/common/network/a;->N(Ljava/io/File;)Lokhttp3/y$b;

    move-result-object p3

    .line 437
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dmn:Ldef/blo;

    const/4 v1, 0x1

    invoke-interface {v0, p3, p2, v1}, Ldef/blo;->a(Lokhttp3/y$b;Ljava/lang/String;Z)Lio/reactivex/Observable;

    move-result-object p2

    new-instance p3, Lcom/mimikko/user/function/main/a$4;

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    invoke-direct {p3, p0, v0, p1}, Lcom/mimikko/user/function/main/a$4;-><init>(Lcom/mimikko/user/function/main/a;Landroid/content/Context;Ljava/lang/String;)V

    sget-object v0, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    .line 460
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/a;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v0

    .line 437
    invoke-static {p2, p3, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    const-string p3, "MinePageFragment"

    .line 462
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onActivityResult: avatarPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 130
    invoke-super {p0, p1}, Ldef/bjq;->onAttach(Landroid/content/Context;)V

    .line 131
    check-cast p1, Lcom/mimikko/user/function/main/b$a;

    iput-object p1, p0, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 136
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x7

    .line 138
    new-array p1, p1, [Lcom/mimikko/user/function/main/a$b;

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_useridcard_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_user_info:I

    const-string v3, "/user/info"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x0

    aput-object v0, p1, v1

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_award_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_my_award:I

    const-string v3, "/user/my_award"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x1

    aput-object v0, p1, v1

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_safe_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_account_bind:I

    const-string v3, "/user/securitycenter"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x2

    aput-object v0, p1, v1

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_invite_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_invite_friends:I

    const-string v3, "/user/invitefriends"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x3

    aput-object v0, p1, v1

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_customskin_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_custom_skin:I

    const-string v3, "/user/skin/seleted"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x4

    aput-object v0, p1, v1

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_feedback_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_feedback:I

    const-string v3, "/user/feedback"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x5

    aput-object v0, p1, v1

    new-instance v0, Lcom/mimikko/user/function/main/a$b;

    sget v1, Lcom/mimikko/user/b$h;->ic_mine_card_logout_40dp:I

    sget v2, Lcom/mimikko/user/b$q;->mine_page_card_title_logout:I

    const-string v3, "path_logout"

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/user/function/main/a$b;-><init>(IILjava/lang/String;)V

    const/4 v1, 0x6

    aput-object v0, p1, v1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 146
    new-instance v0, Lcom/mimikko/user/function/main/a$a;

    invoke-direct {v0}, Lcom/mimikko/user/function/main/a$a;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/main/a;->dqN:Lcom/mimikko/user/function/main/a$a;

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqN:Lcom/mimikko/user/function/main/a$a;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/main/a$a;->addAll(Ljava/util/Collection;)V

    .line 148
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqN:Lcom/mimikko/user/function/main/a$a;

    invoke-virtual {p1, p0}, Lcom/mimikko/user/function/main/a$a;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 150
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/main/b$a;->aBg()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/a;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    .line 151
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 519
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 520
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 521
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 523
    iput-object v0, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    .line 524
    invoke-super {p0}, Ldef/bjq;->onDestroy()V

    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 496
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqN:Lcom/mimikko/user/function/main/a$a;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/function/main/a$a;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/main/a$b;

    if-nez p1, :cond_0

    return-void

    .line 500
    :cond_0
    iget-object p2, p1, Lcom/mimikko/user/function/main/a$b;->path:Ljava/lang/String;

    const-string p3, "path_logout"

    invoke-static {p2, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 501
    new-instance p1, Ldef/bfz$a;

    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 502
    sget p2, Lcom/mimikko/user/b$h;->ic_prompt_warning_100dp:I

    invoke-virtual {p1, p2}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$q;->loginout_tip:I

    .line 503
    invoke-virtual {p1, p2}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$q;->cancel:I

    const/4 p3, 0x0

    .line 504
    invoke-virtual {p1, p2, p3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$q;->ok:I

    sget-object p3, Lcom/mimikko/user/function/main/-$$Lambda$a$vT1RZzMTAyN_wobROKvGol4WxGU;->INSTANCE:Lcom/mimikko/user/function/main/-$$Lambda$a$vT1RZzMTAyN_wobROKvGol4WxGU;

    .line 505
    invoke-virtual {p1, p2, p3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 509
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/a;->mDialog:Landroid/app/Dialog;

    goto :goto_0

    .line 511
    :cond_1
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    iget-object p1, p1, Lcom/mimikko/user/function/main/a$b;->path:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    const/16 p3, 0x12c

    .line 512
    invoke-virtual {p1, p2, p3}, Ldef/att;->o(Landroid/content/Context;I)V

    :goto_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 156
    invoke-super {p0, p1, p2}, Ldef/bjq;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 157
    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p2

    const-class v0, Ldef/blo;

    invoke-virtual {p2, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/blo;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dmn:Ldef/blo;

    .line 158
    sget p2, Lcom/mimikko/user/b$i;->main_content:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 159
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    .line 160
    invoke-static {v1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v2

    .line 161
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v3

    .line 159
    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 162
    sget p2, Lcom/mimikko/user/b$i;->header_bg:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqL:Landroid/view/View;

    .line 163
    sget p2, Lcom/mimikko/user/b$i;->share_card_btn:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqz:Landroid/widget/TextView;

    .line 164
    sget p2, Lcom/mimikko/user/b$i;->user_avatar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqA:Landroid/widget/ImageView;

    .line 165
    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->dqA:Landroid/widget/ImageView;

    new-instance v0, Lcom/mimikko/user/function/main/-$$Lambda$a$aVHu__-hio5nx2WVnsq0dLVc9dk;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/main/-$$Lambda$a$aVHu__-hio5nx2WVnsq0dLVc9dk;-><init>(Lcom/mimikko/user/function/main/a;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    sget p2, Lcom/mimikko/user/b$i;->user_name:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqB:Landroid/widget/TextView;

    .line 167
    sget p2, Lcom/mimikko/user/b$i;->user_name_profile:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqC:Landroid/widget/ImageView;

    .line 168
    sget p2, Lcom/mimikko/user/b$i;->extra_info_days:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqD:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 169
    sget p2, Lcom/mimikko/user/b$i;->extra_info_coins:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqE:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 170
    sget p2, Lcom/mimikko/user/b$i;->extra_info_level:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqF:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 171
    sget p2, Lcom/mimikko/user/b$i;->extra_info_exp:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqG:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 172
    sget p2, Lcom/mimikko/user/b$i;->rlv_user_titles:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqH:Landroid/support/v7/widget/RecyclerView;

    .line 173
    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->dqH:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    iget-object v1, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 175
    sget p2, Lcom/mimikko/user/b$i;->user_vip_content:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqI:Landroid/view/View;

    .line 176
    sget p2, Lcom/mimikko/user/b$i;->user_vip_level:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqJ:Landroid/widget/TextView;

    .line 177
    sget p2, Lcom/mimikko/user/b$i;->user_vip_expire_time:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/a;->dqK:Landroid/widget/TextView;

    .line 180
    sget p2, Lcom/mimikko/user/b$i;->function_list:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    iput-object p1, p0, Lcom/mimikko/user/function/main/a;->dqM:Landroid/support/v7/widget/RecyclerView;

    .line 181
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqM:Landroid/support/v7/widget/RecyclerView;

    new-instance p2, Landroid/support/v7/widget/GridLayoutManager;

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    const/4 v1, 0x4

    invoke-direct {p2, v0, v1}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 182
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqM:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->dqN:Lcom/mimikko/user/function/main/a$a;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 184
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    .line 185
    iget-object p2, p0, Lcom/mimikko/user/function/main/a;->dqz:Landroid/widget/TextView;

    .line 186
    invoke-static {p1}, Ldef/bgr;->nV(I)I

    move-result v0

    const v1, 0x10100a7

    .line 185
    invoke-static {v1, p1, v0}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 187
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqz:Landroid/widget/TextView;

    new-instance p2, Lcom/mimikko/user/function/main/a$1;

    invoke-direct {p2, p0}, Lcom/mimikko/user/function/main/a$1;-><init>(Lcom/mimikko/user/function/main/a;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$h;->img_user_center_bg_chara:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 195
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->mContext:Landroid/content/Context;

    .line 196
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->avd()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/mimikko/user/b$f;->toolbarBackgroundCustom:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/mimikko/user/b$f;->colorPrimary:I

    .line 195
    :goto_0
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-direct {p2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 197
    iget-object v0, p0, Lcom/mimikko/user/function/main/a;->dqL:Landroid/view/View;

    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/graphics/drawable/Drawable;

    aput-object p2, v3, v2

    const/4 p2, 0x1

    aput-object p1, v3, p2

    invoke-direct {v1, v3}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->Xq()Z

    move-result p1

    if-nez p1, :cond_2

    .line 200
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 201
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_1
    return-void

    .line 205
    :cond_2
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->avA()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->kQ(Ljava/lang/String;)V

    .line 206
    invoke-direct {p0}, Lcom/mimikko/user/function/main/a;->aAW()V

    .line 207
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/main/b$a;->aBi()Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/a;->b(Lcom/mimikko/user/beans/UserInformation;)V

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->aAY()V

    .line 209
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/a;->aeq()V

    .line 210
    iget-object p1, p0, Lcom/mimikko/user/function/main/a;->dqM:Landroid/support/v7/widget/RecyclerView;

    new-instance p2, Lcom/mimikko/user/function/main/-$$Lambda$a$bLdqTkUwY3OA_QhK5QYzwNYMWQo;

    invoke-direct {p2, p0}, Lcom/mimikko/user/function/main/-$$Lambda$a$bLdqTkUwY3OA_QhK5QYzwNYMWQo;-><init>(Lcom/mimikko/user/function/main/a;)V

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
