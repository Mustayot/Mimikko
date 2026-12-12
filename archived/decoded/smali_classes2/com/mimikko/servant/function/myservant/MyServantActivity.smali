.class public Lcom/mimikko/servant/function/myservant/MyServantActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "MyServantActivity.java"

# interfaces
.implements Lcom/mimikko/servant/function/myservant/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/servant/function/myservant/b;",
        ">;",
        "Lcom/mimikko/servant/function/myservant/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/servant/my"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MyServantActivity"

.field public static final dgP:I = 0x1

.field public static final dgQ:I = 0x2

.field public static final dgR:I = 0x3


# instance fields
.field private bXI:Landroid/app/Dialog;

.field dgS:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field dgT:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field dgU:Landroid/widget/TextView;

.field dgV:Lcom/makeramen/roundedimageview/RoundedImageView;

.field dgW:Landroid/widget/ImageView;

.field dgX:Landroid/widget/TextView;

.field dgY:Landroid/widget/TextView;

.field dgZ:Landroid/widget/TextView;

.field dha:Landroid/widget/TextView;

.field dhb:Landroid/widget/ProgressBar;

.field dhc:Landroid/widget/ProgressBar;

.field dhd:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

.field dhe:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhf:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhg:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhh:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhi:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

.field dhl:Landroid/widget/TextView;

.field dhm:Landroid/widget/TextView;

.field private dhn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/VoicePackageInfo;",
            ">;"
        }
    .end annotation
.end field

.field final dho:Ljava/lang/Runnable;

.field private mDialog:Landroid/app/Dialog;

.field private mType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 87
    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$4pozvtM4-Dz4pxkY4au-ZawBgds;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$4pozvtM4-Dz4pxkY4au-ZawBgds;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dho:Ljava/lang/Runnable;

    return-void
.end method

.method private a(Landroid/widget/ProgressBar;Landroid/widget/TextView;III)V
    .locals 3
    .param p1    # Landroid/widget/ProgressBar;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 573
    sget v0, Lcom/mimikko/servant/b$i;->tag_progress_animation:I

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 574
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 575
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 577
    :cond_0
    invoke-virtual {p1, p5}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 578
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->isDestroyed()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    if-gtz p5, :cond_1

    goto :goto_0

    .line 585
    :cond_1
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p5

    const/4 v0, 0x2

    .line 586
    new-array v0, v0, [I

    aput p5, v0, v1

    aput p4, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p4

    .line 587
    new-instance p5, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;

    invoke-direct {p5, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;-><init>(Landroid/widget/ProgressBar;Landroid/widget/TextView;I)V

    invoke-virtual {p4, p5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 p1, 0x190

    .line 593
    invoke-virtual {p4, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 594
    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->start()V

    return-void

    .line 579
    :cond_2
    :goto_0
    invoke-virtual {p1, p4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 580
    invoke-virtual {p2}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 581
    new-array p5, v2, [Ljava/lang/Object;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    aput-object p4, p5, v1

    invoke-virtual {p1, p3, p5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static synthetic a(Landroid/widget/ProgressBar;Landroid/widget/TextView;ILandroid/animation/ValueAnimator;)V
    .locals 2

    .line 588
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    .line 589
    invoke-virtual {p0, p3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 590
    invoke-virtual {p1}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    .line 591
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v1, 0x0

    aput-object p3, v0, v1

    invoke-virtual {p0, p2, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/servant/beans/VoicePackageInfo;Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p2, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 435
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x7d1

    invoke-static {p0, p3, p2}, Ldef/bhf;->a(Landroid/app/Activity;I[Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 438
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/servant/function/myservant/b;->g(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    :cond_0
    return-void
.end method

.method private synthetic aU(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 189
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->axX()V

    return-void
.end method

.method private synthetic aY(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/servant/choose"

    .line 220
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aZ(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 216
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->axT()V

    return-void
.end method

.method private synthetic acb()V
    .locals 0

    .line 158
    invoke-static {p0}, Ldef/blg;->am(Landroid/app/Activity;)Z

    return-void
.end method

.method private synthetic afE()V
    .locals 0

    .line 88
    invoke-static {p0}, Ldef/blg;->an(Landroid/app/Activity;)Z

    return-void
.end method

.method private axT()V
    .locals 3

    .line 552
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dismissDialog()V

    .line 553
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/servant/b$n;->servant_love_rule_label:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->servant_love_rule:I

    .line 554
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    const v1, 0x800003

    .line 555
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->know:I

    const/4 v2, 0x0

    .line 556
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$QnFOYoKKwauf-Ug42OQObn3Jzo0;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$QnFOYoKKwauf-Ug42OQObn3Jzo0;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 557
    invoke-virtual {v0, v1}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 558
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic b(Lcom/mimikko/servant/beans/VoicePackageInfo;Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p2, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 417
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x7d1

    invoke-static {p0, p3, p2}, Ldef/bhf;->a(Landroid/app/Activity;I[Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 419
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/servant/function/myservant/b;->f(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    :cond_0
    return-void
.end method

.method private synthetic b(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1

    if-ltz p3, :cond_1

    .line 367
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p3, v0, :cond_0

    goto :goto_0

    .line 370
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/servant/function/myservant/b;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/ServantColor;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/beans/ServantColor;)V

    .line 371
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic ba(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 212
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->axW()V

    return-void
.end method

.method private synthetic bb(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 208
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->axV()V

    return-void
.end method

.method private synthetic bc(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 204
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->ayb()V

    return-void
.end method

.method private synthetic bd(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 200
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->aya()V

    return-void
.end method

.method private synthetic be(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 197
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->axZ()V

    return-void
.end method

.method private synthetic bf(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 193
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->axY()V

    return-void
.end method

.method private synthetic bg(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 185
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/myservant/b;->axU()V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/servant/settings"

    .line 182
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private br(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/VoicePackageInfo;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 506
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 507
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/VoicePackageInfo;

    .line 508
    iget v2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mType:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevelDisplayName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    iget v2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 509
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object v2

    .line 510
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->oK(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private synthetic c(Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 391
    iget p3, p1, Ldef/bgh;->value:I

    if-ltz p3, :cond_2

    iget p3, p1, Ldef/bgh;->value:I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p4

    if-lt p3, p4, :cond_0

    goto :goto_1

    .line 394
    :cond_0
    iget p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mType:I

    const/4 p4, 0x3

    if-eq p3, p4, :cond_1

    .line 395
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p3, Lcom/mimikko/servant/function/myservant/b;

    iget p1, p1, Ldef/bgh;->value:I

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {p3, p1}, Lcom/mimikko/servant/function/myservant/b;->d(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    goto :goto_0

    .line 397
    :cond_1
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast p3, Lcom/mimikko/servant/function/myservant/b;

    iget p1, p1, Ldef/bgh;->value:I

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {p3, p1}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static synthetic d(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 389
    iput p2, p0, Ldef/bgh;->value:I

    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 564
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 565
    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private synthetic f(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 557
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic g(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 454
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic h(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 441
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic i(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 422
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic j(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 401
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    .line 402
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhn:Ljava/util/List;

    return-void
.end method

.method private synthetic jv(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 357
    :try_start_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 359
    :catch_0
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/mimikko/servant/b$f;->normal:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$2_nfes5zO_HvcCDGNQSZvP_QNzA(Landroid/widget/ProgressBar;Landroid/widget/TextView;ILandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->a(Landroid/widget/ProgressBar;Landroid/widget/TextView;ILandroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic lambda$3nGpbq24ew5KBM1nYI-Zkb6IPpQ(Lcom/mimikko/servant/function/myservant/MyServantActivity;Lcom/mimikko/servant/beans/VoicePackageInfo;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->a(Lcom/mimikko/servant/beans/VoicePackageInfo;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$4pozvtM4-Dz4pxkY4au-ZawBgds(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->afE()V

    return-void
.end method

.method public static synthetic lambda$5Nb6b4lvGiWW6RxLVSMs2O7Kx_c(Lcom/mimikko/servant/function/myservant/MyServantActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->o(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$9m6FFUAsklz_UcU3tUZflGElzKU(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aZ(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$CyEkW7FOtKJ7JJWhgNFlVHchBvM(Lcom/mimikko/servant/function/myservant/MyServantActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->j(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$F35aGiC0MdYPyL4_p2PiGnfJhSU(Lcom/mimikko/servant/function/myservant/MyServantActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->g(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$FXOXPSIsG3sHsLhhWrFRTO_AhUw(Lcom/mimikko/servant/function/myservant/MyServantActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->i(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$Jw4eyZyH2p-zYLPeB2lFkAa7Jis(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bd(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$K9Td2pRbRIoH6Tg8RnxcMX9Omis(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bf(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$LVae7uiKjDJ2iWlYJZiE-8fZV0o(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->jv(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$PWFqUVxD7SCWxEqkeFztLx6rSCs(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->acb()V

    return-void
.end method

.method public static synthetic lambda$QnFOYoKKwauf-Ug42OQObn3Jzo0(Lcom/mimikko/servant/function/myservant/MyServantActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->f(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$Vwwx58HnednO1tOgJtJ0fL4ZGh8(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->ba(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$WOc19WJDdevjkcTMND7_Wfzhe08(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->be(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$XAWGvwMEHzerw8lnB96MhAzT9ic(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aU(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$bsbmpTwQrU32OU41W7KkQ-jfXxU(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bc(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$bzvZLgzFMkBPdhYoVqjg8GoziRU(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aY(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$f2yrTpBfeTX-OYcy8hQGkOlNQw4(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bg(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$fPvGaJMI0XGGYuqjzoREWHT0-5o(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bb(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$jrsSMw-hBhNOMujvOtblxcLZSfc(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->c(Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$k1KcOni7eFxLYMbw-BAlZmF24Vs(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->b(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$qt7MbG2ujuvT16ToLTqGReV02fw(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$rCFGo9Nv-J_cd2NXFeoTfO4YsWs(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->d(Ldef/bgh;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$xGXcgNf69AOenmNqFAj_OKinS4I(Lcom/mimikko/servant/function/myservant/MyServantActivity;Lcom/mimikko/servant/beans/VoicePackageInfo;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->b(Lcom/mimikko/servant/beans/VoicePackageInfo;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$yoPZK5mAFT7O8lhka8Bpy_vloA4(Lcom/mimikko/servant/function/myservant/MyServantActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->h(Landroid/content/DialogInterface;)V

    return-void
.end method

.method private synthetic o(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 453
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/store/shopcenter"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private oK(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    const/4 v1, -0x1

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, -0x1

    goto :goto_0

    .line 534
    :pswitch_0
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_verify_failed:I

    goto :goto_0

    .line 525
    :pswitch_1
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_unzipping:I

    goto :goto_0

    .line 522
    :pswitch_2
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_downloading:I

    goto :goto_0

    .line 540
    :pswitch_3
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_unzip_failed:I

    goto :goto_0

    .line 537
    :pswitch_4
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_download_failed:I

    goto :goto_0

    .line 531
    :pswitch_5
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_need_update:I

    goto :goto_0

    .line 528
    :pswitch_6
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_need_download:I

    goto :goto_0

    .line 519
    :cond_0
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_verify:I

    :goto_0
    if-eq p1, v1, :cond_1

    .line 546
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/ServantAppearanceData;I)V
    .locals 4

    .line 353
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object p1

    .line 354
    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;

    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    .line 355
    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$oUHVGBiR7NgrhxAR-ppy3ElH2xg;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$oUHVGBiR7NgrhxAR-ppy3ElH2xg;

    invoke-virtual {v1, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v1

    new-instance v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$LVae7uiKjDJ2iWlYJZiE-8fZV0o;

    invoke-direct {v2, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$LVae7uiKjDJ2iWlYJZiE-8fZV0o;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    invoke-virtual {v1, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v1

    .line 361
    invoke-virtual {v1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v1

    .line 363
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dismissDialog()V

    .line 365
    new-instance v2, Ldef/bfz$a;

    invoke-direct {v2, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v3, Lcom/mimikko/servant/b$n;->servant_appearance_color:I

    invoke-virtual {v2, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v2

    new-instance v3, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$k1KcOni7eFxLYMbw-BAlZmF24Vs;

    invoke-direct {v3, p0, p1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$k1KcOni7eFxLYMbw-BAlZmF24Vs;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ljava/util/List;)V

    .line 366
    invoke-virtual {v2, v0, v1, p2, v3}, Ldef/bfz$a;->a(Ljava/util/List;Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/servant/b$n;->cancel:I

    const/4 v0, 0x0

    .line 373
    invoke-virtual {p1, p2, v0}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 374
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public a(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 5

    .line 410
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dismissDialog()V

    .line 411
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/servant/b$h;->ic_prompt_download_100dp:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->servant_package_format:I

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    .line 413
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 414
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    .line 412
    invoke-virtual {p0, v1, v2}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->cancel:I

    const/4 v2, 0x0

    .line 415
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->ok:I

    new-instance v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$xGXcgNf69AOenmNqFAj_OKinS4I;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$xGXcgNf69AOenmNqFAj_OKinS4I;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 416
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$FXOXPSIsG3sHsLhhWrFRTO_AhUw;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$FXOXPSIsG3sHsLhhWrFRTO_AhUw;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 422
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 423
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public a(Ljava/util/List;II)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/VoicePackageInfo;",
            ">;II)V"
        }
    .end annotation

    .line 380
    iput p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mType:I

    .line 381
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhn:Ljava/util/List;

    .line 382
    new-instance p3, Ldef/bgh;

    invoke-direct {p3, p2}, Ldef/bgh;-><init>(I)V

    .line 383
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->br(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 385
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dismissDialog()V

    .line 386
    new-instance v1, Ldef/bfz$a;

    invoke-direct {v1, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    iget v2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    sget v2, Lcom/mimikko/servant/b$n;->servant_language:I

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mType:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    sget v2, Lcom/mimikko/servant/b$n;->servant_level:I

    goto :goto_0

    :cond_1
    sget v2, Lcom/mimikko/servant/b$n;->servant_nickname:I

    .line 387
    :goto_0
    invoke-virtual {v1, v2}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    new-instance v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$rCFGo9Nv-J_cd2NXFeoTfO4YsWs;

    invoke-direct {v2, p3}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$rCFGo9Nv-J_cd2NXFeoTfO4YsWs;-><init>(Ldef/bgh;)V

    .line 389
    invoke-virtual {v1, v0, p2, v2}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p2

    sget v0, Lcom/mimikko/servant/b$n;->ok:I

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$jrsSMw-hBhNOMujvOtblxcLZSfc;

    invoke-direct {v1, p0, p3, p1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$jrsSMw-hBhNOMujvOtblxcLZSfc;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;Ldef/bgh;Ljava/util/List;)V

    .line 390
    invoke-virtual {p2, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$CyEkW7FOtKJ7JJWhgNFlVHchBvM;

    invoke-direct {p2, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$CyEkW7FOtKJ7JJWhgNFlVHchBvM;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 400
    invoke-virtual {p1, p2}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/servant/b$n;->cancel:I

    const/4 p3, 0x0

    .line 404
    invoke-virtual {p1, p2, p3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 405
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public abY()V
    .locals 2

    const/4 v0, 0x0

    .line 126
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->eP(Z)V

    .line 128
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgS:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 129
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_data_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgT:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 130
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_exchange_rule:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgU:Landroid/widget/TextView;

    .line 131
    sget v0, Lcom/mimikko/servant/b$i;->riv_servant_info_avatar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/makeramen/roundedimageview/RoundedImageView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgV:Lcom/makeramen/roundedimageview/RoundedImageView;

    .line 133
    sget v0, Lcom/mimikko/servant/b$i;->iv_servant_info_level_upgrade_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgW:Landroid/widget/ImageView;

    .line 134
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_level_upgrade:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgX:Landroid/widget/TextView;

    .line 136
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_level:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgY:Landroid/widget/TextView;

    .line 138
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_love_value:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgZ:Landroid/widget/TextView;

    .line 139
    sget v0, Lcom/mimikko/servant/b$i;->pb_servant_info_love:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhb:Landroid/widget/ProgressBar;

    .line 141
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_energy_value:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dha:Landroid/widget/TextView;

    .line 142
    sget v0, Lcom/mimikko/servant/b$i;->pb_servant_info_energy_value:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhc:Landroid/widget/ProgressBar;

    .line 144
    sget v0, Lcom/mimikko/servant/b$i;->btn_servant_love_award:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhd:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    .line 146
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhe:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 147
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_appearance:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhf:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 148
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_appearance_color:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhg:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 149
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_voice_language:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhh:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 150
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_setting:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhi:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 151
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_voice_level:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 152
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_voice_nickname:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 154
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_notice:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhl:Landroid/widget/TextView;

    .line 155
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_info_download:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhm:Landroid/widget/TextView;

    .line 157
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$PWFqUVxD7SCWxEqkeFztLx6rSCs;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$PWFqUVxD7SCWxEqkeFztLx6rSCs;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 3

    .line 164
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v0

    if-nez v0, :cond_0

    .line 165
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 166
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_servant_pkg_version"

    const/4 v2, 0x6

    .line 167
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 168
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 169
    sget v0, Lcom/mimikko/servant/b$n;->msg_servant_reunzip_data:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->fB(Ljava/lang/String;)V

    .line 170
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->finish()V

    goto :goto_0

    .line 172
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/myservant/b;->ZQ()V

    :goto_0
    return-void
.end method

.method public acf()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhi:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$qt7MbG2ujuvT16ToLTqGReV02fw;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$qt7MbG2ujuvT16ToLTqGReV02fw;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 181
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 185
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhd:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$f2yrTpBfeTX-OYcy8hQGkOlNQw4;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$f2yrTpBfeTX-OYcy8hQGkOlNQw4;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 188
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhf:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$XAWGvwMEHzerw8lnB96MhAzT9ic;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$XAWGvwMEHzerw8lnB96MhAzT9ic;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 189
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 192
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhg:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$K9Td2pRbRIoH6Tg8RnxcMX9Omis;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$K9Td2pRbRIoH6Tg8RnxcMX9Omis;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 193
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 196
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhh:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$WOc19WJDdevjkcTMND7_Wfzhe08;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$WOc19WJDdevjkcTMND7_Wfzhe08;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 197
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 199
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$Jw4eyZyH2p-zYLPeB2lFkAa7Jis;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$Jw4eyZyH2p-zYLPeB2lFkAa7Jis;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 200
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 203
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$bsbmpTwQrU32OU41W7KkQ-jfXxU;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$bsbmpTwQrU32OU41W7KkQ-jfXxU;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 204
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 207
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgX:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$fPvGaJMI0XGGYuqjzoREWHT0-5o;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$fPvGaJMI0XGGYuqjzoREWHT0-5o;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 208
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 211
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhm:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$Vwwx58HnednO1tOgJtJ0fL4ZGh8;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$Vwwx58HnednO1tOgJtJ0fL4ZGh8;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 212
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 215
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgU:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$9m6FFUAsklz_UcU3tUZflGElzKU;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$9m6FFUAsklz_UcU3tUZflGElzKU;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 216
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 219
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhe:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$bzvZLgzFMkBPdhYoVqjg8GoziRU;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$bzvZLgzFMkBPdhYoVqjg8GoziRU;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public ach()V
    .locals 1

    .line 475
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 478
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->axt()V

    .line 479
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bXI:Landroid/app/Dialog;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->axS()Lcom/mimikko/servant/function/myservant/b;

    move-result-object v0

    return-object v0
.end method

.method public ah(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 447
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dismissDialog()V

    .line 448
    new-instance p1, Ldef/bfz$a;

    invoke-direct {p1, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget p2, Lcom/mimikko/servant/b$h;->ic_image_tip_alert:I

    .line 449
    invoke-virtual {p1, p2}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/servant/b$n;->servant_need_buy_sound_tip:I

    .line 450
    invoke-virtual {p1, p2}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 v0, 0x0

    .line 451
    invoke-virtual {p1, p2, v0}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$5Nb6b4lvGiWW6RxLVSMs2O7Kx_c;

    invoke-direct {p2, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$5Nb6b4lvGiWW6RxLVSMs2O7Kx_c;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    const v0, 0x104000a

    .line 452
    invoke-virtual {p1, v0, p2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$F35aGiC0MdYPyL4_p2PiGnfJhSU;

    invoke-direct {p2, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$F35aGiC0MdYPyL4_p2PiGnfJhSU;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 454
    invoke-virtual {p1, p2}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 455
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected axS()Lcom/mimikko/servant/function/myservant/b;
    .locals 1

    .line 92
    new-instance v0, Lcom/mimikko/servant/function/myservant/b;

    invoke-direct {v0}, Lcom/mimikko/servant/function/myservant/b;-><init>()V

    return-object v0
.end method

.method public axt()V
    .locals 1

    .line 484
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 485
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 487
    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->bXI:Landroid/app/Dialog;

    return-void
.end method

.method public b(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 5

    .line 428
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dismissDialog()V

    .line 429
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/servant/b$h;->ic_prompt_download_100dp:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->servant_nickname_package_format:I

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    .line 431
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 432
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    .line 430
    invoke-virtual {p0, v1, v2}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->cancel:I

    const/4 v2, 0x0

    .line 433
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->ok:I

    new-instance v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$3nGpbq24ew5KBM1nYI-Zkb6IPpQ;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$3nGpbq24ew5KBM1nYI-Zkb6IPpQ;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 434
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$yoPZK5mAFT7O8lhka8Bpy_vloA4;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$yoPZK5mAFT7O8lhka8Bpy_vloA4;-><init>(Lcom/mimikko/servant/function/myservant/MyServantActivity;)V

    .line 441
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 442
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public bZ(II)V
    .locals 6

    .line 283
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhb:Landroid/widget/ProgressBar;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgZ:Landroid/widget/TextView;

    sget v3, Lcom/mimikko/servant/b$n;->servant_love:I

    move-object v0, p0

    move v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->a(Landroid/widget/ProgressBar;Landroid/widget/TextView;III)V

    return-void
.end method

.method public c(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 3

    .line 460
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhn:Ljava/util/List;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 464
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhn:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "MyServantActivity"

    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " notifyVoicePackageStatusChanged: not found vpk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "MyServantActivity"

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " notifyVoicePackageStatusChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhn:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->br(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 470
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->mDialog:Landroid/app/Dialog;

    check-cast v0, Ldef/bfz;

    invoke-virtual {v0, p1}, Ldef/bfz;->bi(Ljava/util/List;)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public ca(II)V
    .locals 6

    .line 288
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhc:Landroid/widget/ProgressBar;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dha:Landroid/widget/TextView;

    sget v3, Lcom/mimikko/servant/b$n;->servant_energy:I

    move-object v0, p0

    move v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->a(Landroid/widget/ProgressBar;Landroid/widget/TextView;III)V

    .line 289
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dho:Ljava/lang/Runnable;

    const-wide/16 v0, 0x190

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public fd(Z)V
    .locals 4

    .line 324
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    .line 325
    sget v0, Lcom/mimikko/servant/b$i;->v_line_voice_level:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    :cond_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public fe(Z)V
    .locals 4

    .line 330
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    .line 331
    sget v0, Lcom/mimikko/servant/b$i;->v_line_voice_nickname:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    :cond_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 97
    sget v0, Lcom/mimikko/servant/b$l;->activity_my_servant:I

    return v0
.end method

.method public jr(Ljava/lang/String;)V
    .locals 2

    .line 270
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgV:Lcom/makeramen/roundedimageview/RoundedImageView;

    invoke-virtual {v0, p0, p1, v1}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 271
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgV:Lcom/makeramen/roundedimageview/RoundedImageView;

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dho:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/makeramen/roundedimageview/RoundedImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public js(Ljava/lang/String;)V
    .locals 2

    .line 336
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhl:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 337
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhl:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public jt(Ljava/lang/String;)V
    .locals 1

    # PATCH: 等级显示恒为满级 Lv 100（数据层不动，避免破坏语音包匹配）
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgY:Landroid/widget/TextView;

    const-string p1, "Lv 100 \u2605 \u6ee1\u7ea7"

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public ju(Ljava/lang/String;)V
    .locals 2

    .line 347
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhm:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 348
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhm:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public k(Ljava/lang/String;Z)V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgS:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhe:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 278
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhe:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setClickable(Z)V

    return-void
.end method

.method public l(Ljava/lang/String;Z)V
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhf:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 295
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhf:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setClickable(Z)V

    return-void
.end method

.method public m(Ljava/lang/String;Z)V
    .locals 1

    .line 300
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhg:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 301
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhg:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setClickable(Z)V

    return-void
.end method

.method public n(Ljava/lang/String;Z)V
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhh:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 307
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhh:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setClickable(Z)V

    return-void
.end method

.method protected o(IIII)V
    .locals 1

    .line 103
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhh:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 104
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhf:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 105
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhg:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 106
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhi:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 107
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhe:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 108
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 109
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p3, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 111
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgW:Landroid/widget/ImageView;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 113
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgS:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    .line 114
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgT:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    .line 116
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgX:Landroid/widget/TextView;

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/mimikko/servant/b$f;->textColorGray_custom:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 116
    invoke-static {p4, p1}, Ldef/bgu;->bM(II)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 119
    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhd:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setNormalBackgroundColor(I)V

    .line 120
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhd:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setPressedBackgroundColor(I)V

    return-void
.end method

.method public o(Ljava/lang/String;Z)V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 313
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhk:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setClickable(Z)V

    return-void
.end method

.method public oJ(I)V
    .locals 3

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p1, 0x0

    goto :goto_0

    .line 254
    :pswitch_1
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_verify_failed:I

    goto :goto_0

    .line 242
    :pswitch_2
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_unzipping:I

    goto :goto_0

    .line 239
    :pswitch_3
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_downloading:I

    goto :goto_0

    .line 251
    :pswitch_4
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_unzip_failed:I

    goto :goto_0

    .line 248
    :pswitch_5
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_download_failed:I

    goto :goto_0

    .line 236
    :pswitch_6
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_need_download:I

    goto :goto_0

    .line 245
    :pswitch_7
    sget p1, Lcom/mimikko/servant/b$n;->servant_upgrade:I

    goto :goto_0

    .line 233
    :pswitch_8
    sget p1, Lcom/mimikko/servant/b$n;->servant_info_vpk_verify:I

    :goto_0
    if-eqz p1, :cond_0

    .line 261
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgX:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 263
    :cond_0
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgX:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    :goto_1
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dgW:Landroid/widget/ImageView;

    sget v2, Lcom/mimikko/servant/b$n;->servant_upgrade:I

    if-ne p1, v2, :cond_1

    goto :goto_2

    :cond_1
    const/16 v0, 0x8

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 1

    .line 499
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 502
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onBackPressed()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 492
    invoke-virtual {p0}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->axt()V

    .line 493
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dho:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 494
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 225
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onResume()V

    .line 226
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/myservant/b;->onResume()V

    return-void
.end method

.method public p(Ljava/lang/String;Z)V
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 319
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/MyServantActivity;->dhj:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setClickable(Z)V

    return-void
.end method
