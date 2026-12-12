.class public Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;
.super Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;
.source "DailyShareView.java"


# instance fields
.field private ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    new-instance p1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    return-void
.end method

.method private synthetic bi(Landroid/view/View;)V
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->aip()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 57
    sget-object p1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->TAG:Ljava/lang/String;

    const-string v0, "goDailyShare()"

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ahs()V

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ail()V

    .line 61
    sget-object p1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->TAG:Ljava/lang/String;

    const-string v0, "updateDailyShare() + recordFlipCardState(true)"

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->aht()V

    :goto_0
    return-void
.end method

.method public static synthetic lambda$6JpxwixgwjLHc73GHRWFw0O4hDA(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->bi(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 73
    invoke-super {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->onAttachedToWindow()V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ahv()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 79
    invoke-super {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->onDetachedFromWindow()V

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ahw()V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 54
    invoke-super {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->onFinishInflate()V

    .line 55
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/-$$Lambda$DailyShareView$6JpxwixgwjLHc73GHRWFw0O4hDA;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/-$$Lambda$DailyShareView$6JpxwixgwjLHc73GHRWFw0O4hDA;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 66
    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cis:[I

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 67
    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->TAG:Ljava/lang/String;

    const-string v2, "onFinishInflate "

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cis:[I

    aget v0, v1, v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setFrontImage(I)V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ciA:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->refresh()V

    return-void
.end method

.method public setBackImage(Ljava/lang/String;)V
    .locals 3

    .line 42
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->daily_back_img:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 43
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public setFrontImage(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 47
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->daily_front_img:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 48
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 38
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->daily_back_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
