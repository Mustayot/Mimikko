.class public Lcom/mimikko/user/function/skin/SelectedSkinActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "SelectedSkinActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/skin/c$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/skin/d;",
        ">;",
        "Lcom/mimikko/user/function/skin/c$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/skin/seleted"
.end annotation


# instance fields
.field private dtj:Landroid/widget/ProgressBar;

.field private dtu:Landroid/widget/CheckBox;

.field private dtv:Landroid/widget/CheckBox;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private a(Landroid/widget/CheckBox;I)V
    .locals 4

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_title_not_choice:I

    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 81
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$h;->ic_title_choice:I

    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v1

    .line 82
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 83
    invoke-static {v0, v1}, Ldef/bgu;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    .line 84
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 85
    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setTextColor(I)V

    return-void
.end method

.method private aCb()V
    .locals 4

    .line 112
    invoke-static {p0}, Lcom/mimikko/common/utils/e;->cu(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/skin/custom"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 115
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/servant/sdcard"

    .line 116
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "url"

    const-string v2, "/user/skin/custom"

    .line 117
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "title"

    .line 118
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$q;->app_custom_skin:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const v1, 0x8000

    .line 119
    invoke-virtual {v0, v1}, Ldef/att;->jm(I)Ldef/att;

    move-result-object v0

    .line 120
    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private synthetic acc()V
    .locals 0

    .line 42
    invoke-static {p0}, Ldef/blp;->u(Landroid/app/Activity;)V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p1, 0x0

    .line 57
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->fA(Z)V

    .line 58
    iget-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtj:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 59
    iget-object p1, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/skin/d;

    invoke-virtual {p1}, Lcom/mimikko/user/function/skin/d;->aCc()V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->aCb()V

    return-void
.end method

.method public static synthetic lambda$NmrH8AftIorJvWt05zCV3Hn1iuQ(Lcom/mimikko/user/function/skin/SelectedSkinActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->acc()V

    return-void
.end method

.method public static synthetic lambda$X2cBhsLiFxLv5x8ffxB-FXAZlFI(Lcom/mimikko/user/function/skin/SelectedSkinActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$qxhdUnQTDdt3DQahgUYlHW5Xf20(Lcom/mimikko/user/function/skin/SelectedSkinActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aBZ()Lcom/mimikko/user/function/skin/d;
    .locals 1

    .line 65
    new-instance v0, Lcom/mimikko/user/function/skin/d;

    invoke-direct {v0}, Lcom/mimikko/user/function/skin/d;-><init>()V

    return-object v0
.end method

.method public aCa()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtj:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtj:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 107
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bjl;->avm()V

    :cond_0
    return-void
.end method

.method public abY()V
    .locals 2

    .line 35
    sget v0, Lcom/mimikko/user/b$i;->cb_skin_default:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtu:Landroid/widget/CheckBox;

    .line 36
    sget v0, Lcom/mimikko/user/b$i;->cb_skin_custom:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtv:Landroid/widget/CheckBox;

    .line 37
    sget v0, Lcom/mimikko/user/b$i;->pb_loading:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtj:Landroid/widget/ProgressBar;

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->eP(Z)V

    .line 41
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$SelectedSkinActivity$NmrH8AftIorJvWt05zCV3Hn1iuQ;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$SelectedSkinActivity$NmrH8AftIorJvWt05zCV3Hn1iuQ;-><init>(Lcom/mimikko/user/function/skin/SelectedSkinActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/skin/d;

    invoke-virtual {v0}, Lcom/mimikko/user/function/skin/d;->aBX()V

    return-void
.end method

.method public acf()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 53
    sget v0, Lcom/mimikko/user/b$i;->layout_skin_custom:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$SelectedSkinActivity$qxhdUnQTDdt3DQahgUYlHW5Xf20;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$SelectedSkinActivity$qxhdUnQTDdt3DQahgUYlHW5Xf20;-><init>(Lcom/mimikko/user/function/skin/SelectedSkinActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 56
    sget v0, Lcom/mimikko/user/b$i;->layout_skin_default:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$SelectedSkinActivity$X2cBhsLiFxLv5x8ffxB-FXAZlFI;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$SelectedSkinActivity$X2cBhsLiFxLv5x8ffxB-FXAZlFI;-><init>(Lcom/mimikko/user/function/skin/SelectedSkinActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->aBZ()Lcom/mimikko/user/function/skin/d;

    move-result-object v0

    return-object v0
.end method

.method public fA(Z)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtv:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 91
    iget-object v0, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtu:Landroid/widget/CheckBox;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 70
    sget v0, Lcom/mimikko/user/b$l;->activity_seleted_skin:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtu:Landroid/widget/CheckBox;

    invoke-direct {p0, p1, p4}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->a(Landroid/widget/CheckBox;I)V

    .line 76
    iget-object p1, p0, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->dtv:Landroid/widget/CheckBox;

    invoke-direct {p0, p1, p4}, Lcom/mimikko/user/function/skin/SelectedSkinActivity;->a(Landroid/widget/CheckBox;I)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 97
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onBackPressed()V

    return-void
.end method
