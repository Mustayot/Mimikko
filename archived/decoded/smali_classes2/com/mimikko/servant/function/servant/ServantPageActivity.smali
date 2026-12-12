.class public Lcom/mimikko/servant/function/servant/ServantPageActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "ServantPageActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/servant/page"
.end annotation


# static fields
.field public static final RESUME_OR_PAUSE_DELAY:J = 0x0L

.field private static final TAG:Ljava/lang/String; = "ServantPageActivity"


# instance fields
.field private dhH:Ldef/bkz;

.field private dhI:Ljava/lang/Runnable;

.field private dhJ:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    .line 124
    new-instance v0, Lcom/mimikko/servant/function/servant/ServantPageActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/servant/ServantPageActivity$1;-><init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhI:Ljava/lang/Runnable;

    .line 132
    new-instance v0, Lcom/mimikko/servant/function/servant/ServantPageActivity$2;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/servant/ServantPageActivity$2;-><init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhJ:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/servant/ServantPageActivity;)Ldef/bkz;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhH:Ldef/bkz;

    return-object p0
.end method

.method private synthetic aD(Landroid/view/View;)V
    .locals 1

    .line 68
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/bangumi/main"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 69
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aE(Landroid/view/View;)V
    .locals 1

    .line 66
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/servant/my"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 67
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private aym()V
    .locals 0

    return-void
.end method

.method private synthetic cA(Landroid/view/View;)V
    .locals 1

    .line 70
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/schedule/alltasks"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 71
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private cb(II)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 81
    invoke-static {p0, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    .line 83
    invoke-static {p2}, Ldef/bgr;->nV(I)I

    move-result v0

    const v1, 0x10100a7

    .line 82
    invoke-static {v1, p2, v0}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 84
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, p2}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private synthetic cz(Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->finish()V

    return-void
.end method

.method public static synthetic lambda$LrXUOFijP_J2OuSeMOezAuh4LoY(Lcom/mimikko/servant/function/servant/ServantPageActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->cA(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$NM4dizcCVGrsW2IhDrfnr9HOpiE(Lcom/mimikko/servant/function/servant/ServantPageActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->cz(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$ONJxwTjHoE8YwkUSPdtVecrBMY8(Lcom/mimikko/servant/function/servant/ServantPageActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->aD(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$umXxB4WqzMnOxPQKI0C_AV0ibjU(Lcom/mimikko/servant/function/servant/ServantPageActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->aE(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected anw()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public finish()V
    .locals 2

    .line 120
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->finish()V

    .line 121
    sget v0, Lcom/mimikko/servant/b$a;->wallpaper_activity_close_enter:I

    sget v1, Lcom/mimikko/servant/b$a;->wallpaper_activity_close_exit:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 43
    sget v0, Lcom/mimikko/servant/b$l;->activity_servant_page:I

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 53
    sget v0, Lcom/mimikko/servant/b$a;->wallpaper_activity_open_enter:I

    sget v1, Lcom/mimikko/servant/b$a;->wallpaper_activity_open_exit:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->overridePendingTransition(II)V

    .line 55
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 56
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 57
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    new-instance p1, Ldef/bkz;

    invoke-direct {p1, p0}, Ldef/bkz;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhH:Ldef/bkz;

    .line 60
    iget-object p1, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhH:Ldef/bkz;

    invoke-virtual {p1}, Ldef/bkz;->ayr()Landroid/view/View;

    move-result-object p1

    .line 61
    iget-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhH:Ldef/bkz;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/bkz;->jI(I)V

    .line 62
    sget v0, Lcom/mimikko/servant/b$i;->servant_view_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    .line 63
    invoke-virtual {v0, p1, v1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 66
    sget p1, Lcom/mimikko/servant/b$i;->btn_servant:I

    new-instance v0, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$umXxB4WqzMnOxPQKI0C_AV0ibjU;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$umXxB4WqzMnOxPQKI0C_AV0ibjU;-><init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 68
    sget p1, Lcom/mimikko/servant/b$i;->btn_bangumi:I

    new-instance v0, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$ONJxwTjHoE8YwkUSPdtVecrBMY8;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$ONJxwTjHoE8YwkUSPdtVecrBMY8;-><init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 70
    sget p1, Lcom/mimikko/servant/b$i;->btn_schedule:I

    new-instance v0, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$LrXUOFijP_J2OuSeMOezAuh4LoY;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$LrXUOFijP_J2OuSeMOezAuh4LoY;-><init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 72
    sget p1, Lcom/mimikko/servant/b$i;->btn_exist:I

    new-instance v0, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$NM4dizcCVGrsW2IhDrfnr9HOpiE;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/servant/-$$Lambda$ServantPageActivity$NM4dizcCVGrsW2IhDrfnr9HOpiE;-><init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 74
    sget p1, Lcom/mimikko/servant/b$i;->btn_servant:I

    sget v0, Lcom/mimikko/servant/b$f;->servant_page_bg_btn_servant:I

    invoke-direct {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->cb(II)V

    .line 75
    sget p1, Lcom/mimikko/servant/b$i;->btn_bangumi:I

    sget v0, Lcom/mimikko/servant/b$f;->servant_page_bg_btn_bangumi:I

    invoke-direct {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->cb(II)V

    .line 76
    sget p1, Lcom/mimikko/servant/b$i;->btn_schedule:I

    sget v0, Lcom/mimikko/servant/b$f;->servant_page_bg_btn_schedule:I

    invoke-direct {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->cb(II)V

    .line 77
    sget p1, Lcom/mimikko/servant/b$i;->btn_exist:I

    sget v0, Lcom/mimikko/servant/b$f;->servant_page_bg_btn_exist:I

    invoke-direct {p0, p1, v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->cb(II)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 112
    invoke-direct {p0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->aym()V

    const-string v0, "ServantPageActivity"

    const-string v1, "onDestroy"

    .line 113
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhH:Ldef/bkz;

    invoke-virtual {v0}, Ldef/bkz;->atu()V

    .line 115
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 94
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onStart()V

    const-string v0, "ServantPageActivity"

    const-string v1, "onStart..."

    .line 95
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-direct {p0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->aym()V

    .line 98
    iget-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhI:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 103
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onStop()V

    const-string v0, "ServantPageActivity"

    const-string v1, "onStop..."

    .line 104
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-direct {p0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->aym()V

    .line 107
    iget-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity;->dhJ:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
