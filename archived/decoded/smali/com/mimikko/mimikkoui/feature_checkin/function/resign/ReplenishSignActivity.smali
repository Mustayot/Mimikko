.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "ReplenishSignActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;
.implements Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;",
        ">;",
        "Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;"
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/checkin/replenishSign"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ReplenishSignActivity"


# instance fields
.field private bWA:Z

.field private bWB:Landroid/widget/TextView;

.field private bWC:I

.field private bWv:Landroid/widget/TextView;

.field private bWw:Landroid/view/View;

.field private bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

.field private bWy:Landroid/widget/FrameLayout;

.field private bWz:Landroid/support/design/widget/AppBarLayout;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private synthetic a(Landroid/support/design/widget/AppBarLayout;I)V
    .locals 2

    .line 117
    iput p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWC:I

    .line 118
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setPivotX(F)V

    .line 119
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    neg-int p2, p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p2, p2, p1

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v1, v1, p2

    sub-float v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    const v1, 0x3dcccccd    # 0.1f

    mul-float p2, p2, v1

    sub-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 123
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->acg()V

    return-void
.end method

.method private static synthetic a(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p0, :cond_0

    .line 179
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private acg()V
    .locals 3

    .line 130
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/shopcenter"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const v1, 0x8000

    .line 131
    invoke-virtual {v0, v1}, Ldef/att;->jm(I)Ldef/att;

    move-result-object v0

    const-string v1, "WhichPage"

    const-string v2, "Vip"

    .line 132
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 133
    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic ack()V
    .locals 1

    .line 150
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWC:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, v0}, Ldef/awd;->d(Landroid/app/Activity;Z)V

    return-void
.end method

.method private synthetic j(Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    .line 72
    new-instance p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V

    return-object p1
.end method

.method public static synthetic lambda$DHx8IPbw475BIMgAp4Hh2VXgVLM(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->ack()V

    return-void
.end method

.method public static synthetic lambda$Mre_NcFOmNDNPc7nW7GP0REpR7M(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->a(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$baj--g0Z9XHWmGHDd8ZFp-h6SvY(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;Landroid/support/design/widget/AppBarLayout;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->a(Landroid/support/design/widget/AppBarLayout;I)V

    return-void
.end method

.method public static synthetic lambda$wfYL41W88S2x-JuN38RPqW4795Y(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->j(Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 173
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->aci()V

    .line 174
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Ldef/auu$h;->ic_image_tip_alert:I

    .line 175
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Ldef/auu$m;->msg_confirm_resign:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 176
    invoke-virtual {p0, v1, v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$Mre_NcFOmNDNPc7nW7GP0REpR7M;

    invoke-direct {v0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$Mre_NcFOmNDNPc7nW7GP0REpR7M;-><init>(Ljava/lang/Runnable;)V

    const p2, 0x104000a

    .line 177
    invoke-virtual {p1, p2, v0}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 v0, 0x0

    .line 181
    invoke-virtual {p1, p2, v0}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 182
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public abY()V
    .locals 3

    .line 67
    sget v0, Ldef/auu$i;->appbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/AppBarLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWz:Landroid/support/design/widget/AppBarLayout;

    .line 68
    sget v0, Ldef/auu$i;->layout_date_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    .line 69
    sget v0, Ldef/auu$i;->layout_replenish:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    .line 70
    sget v0, Ldef/auu$i;->replenish_explain_text:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWB:Landroid/widget/TextView;

    .line 71
    sget v0, Ldef/auu$m;->replenish_explain_text_all:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 72
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWB:Landroid/widget/TextView;

    new-instance v2, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$wfYL41W88S2x-JuN38RPqW4795Y;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$wfYL41W88S2x-JuN38RPqW4795Y;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V

    invoke-static {v0, v2}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWB:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 75
    sget v0, Ldef/auu$i;->introduce_header:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    .line 76
    sget v1, Ldef/auu$i;->tv_header_label:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWv:Landroid/widget/TextView;

    .line 77
    sget v1, Ldef/auu$i;->iv_header_line:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWw:Landroid/view/View;

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWy:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setPivotY(F)V

    const/4 v0, 0x1

    .line 81
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWv:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/auu$m;->resign_note:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->init()V

    return-void
.end method

.method protected ace()Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;
    .locals 1

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;-><init>()V

    return-object v0
.end method

.method public acf()V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWz:Landroid/support/design/widget/AppBarLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$baj--g0Z9XHWmGHDd8ZFp-h6SvY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$baj--g0Z9XHWmGHDd8ZFp-h6SvY;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/AppBarLayout;->addOnOffsetChangedListener(Landroid/support/design/widget/AppBarLayout$OnOffsetChangedListener;)V

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->getAdapter()Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    return-void
.end method

.method public ach()V
    .locals 1

    .line 157
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->aci()V

    .line 158
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public aci()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->ace()Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    move-result-object v0

    return-object v0
.end method

.method public ah(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;)V"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->setData(Ljava/util/List;)V

    .line 149
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWA:Z

    if-nez p1, :cond_0

    .line 150
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$DHx8IPbw475BIMgAp4Hh2VXgVLM;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$ReplenishSignActivity$DHx8IPbw475BIMgAp4Hh2VXgVLM;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->post(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 p1, 0x1

    .line 152
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWA:Z

    return-void
.end method

.method public fr(Ljava/lang/String;)V
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->setDateTitle(Ljava/lang/String;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 51
    sget v0, Ldef/auu$l;->activity_replenish_sign:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 61
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWw:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->setReplenishTextColor(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->aci()V

    .line 194
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 187
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->getAdapter()Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->getData()Ljava/util/List;

    move-result-object p1

    .line 188
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-virtual {p2, p1, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->f(Ljava/util/List;I)V

    return-void
.end method

.method public setReplenishCardCount(I)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->bWx:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->setReplenishCardCount(I)V

    return-void
.end method
