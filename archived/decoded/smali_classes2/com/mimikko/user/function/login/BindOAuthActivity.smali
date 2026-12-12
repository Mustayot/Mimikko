.class public Lcom/mimikko/user/function/login/BindOAuthActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "BindOAuthActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/login/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/login/b;",
        ">;",
        "Lcom/mimikko/user/function/login/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/bind/oauth"
.end annotation


# static fields
.field private static final dpN:I = 0x7d0


# instance fields
.field private dmJ:Ljava/lang/Runnable;

.field dpO:Lcom/mimikko/user/beans/OAuthPayload;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field private dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private dpQ:Landroid/widget/EditText;

.field private dpR:Landroid/widget/EditText;

.field private dpS:Z

.field handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpS:Z

    .line 39
    new-instance v0, Lcom/mimikko/user/function/login/-$$Lambda$BindOAuthActivity$fruHpiYHd2iAJUi5668iWZtBQRk;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/login/-$$Lambda$BindOAuthActivity$fruHpiYHd2iAJUi5668iWZtBQRk;-><init>(Lcom/mimikko/user/function/login/BindOAuthActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private aAF()V
    .locals 4

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpQ:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 81
    iget-object v1, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpR:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 82
    iget-object v2, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->cYO:Ldef/bih;

    check-cast v2, Lcom/mimikko/user/function/login/b;

    iget-object v3, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    invoke-virtual {v2, v0, v1, v3}, Lcom/mimikko/user/function/login/b;->a(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/user/beans/OAuthPayload;)V

    return-void
.end method

.method private synthetic afE()V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->fv(Z)V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->aAF()V

    return-void
.end method

.method public static synthetic lambda$8paCmFGBJGY92OjNLceEpGNwqZs(Lcom/mimikko/user/function/login/BindOAuthActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/BindOAuthActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$fruHpiYHd2iAJUi5668iWZtBQRk(Lcom/mimikko/user/function/login/BindOAuthActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->afE()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/OAuthPayload;)V
    .locals 0

    return-void
.end method

.method protected aAE()Lcom/mimikko/user/function/login/b;
    .locals 1

    .line 43
    new-instance v0, Lcom/mimikko/user/function/login/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/login/b;-><init>()V

    return-object v0
.end method

.method public aAG()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpS:Z

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->finish()V

    return-void
.end method

.method public aAH()V
    .locals 4

    .line 107
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public abY()V
    .locals 1

    .line 58
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 59
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    if-nez v0, :cond_0

    .line 60
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->finish()V

    return-void

    .line 63
    :cond_0
    sget v0, Lcom/mimikko/user/b$i;->et_username:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpQ:Landroid/widget/EditText;

    .line 64
    sget v0, Lcom/mimikko/user/b$i;->et_password:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpR:Landroid/widget/EditText;

    .line 65
    sget v0, Lcom/mimikko/user/b$i;->login_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/4 v0, 0x1

    .line 66
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/login/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/login/b;->init()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$BindOAuthActivity$8paCmFGBJGY92OjNLceEpGNwqZs;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$BindOAuthActivity$8paCmFGBJGY92OjNLceEpGNwqZs;-><init>(Lcom/mimikko/user/function/login/BindOAuthActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/BindOAuthActivity;->aAE()Lcom/mimikko/user/function/login/b;

    move-result-object v0

    return-object v0
.end method

.method public fv(Z)V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 93
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 94
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpQ:Landroid/widget/EditText;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpR:Landroid/widget/EditText;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 48
    sget v0, Lcom/mimikko/user/b$l;->activity_bind_oauth:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 53
    iget-object p2, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpP:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 115
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpS:Z

    if-nez v0, :cond_1

    .line 116
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->logout()V

    .line 117
    invoke-static {p0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    invoke-virtual {v1}, Lcom/mimikko/user/beans/OAuthPayload;->getAuthType()Lcom/mimikko/user/enums/AuthType;

    move-result-object v1

    invoke-static {v1}, Ldef/blv;->a(Lcom/mimikko/user/enums/AuthType;)Lcom/umeng/socialize/bean/SHARE_MEDIA;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/umeng/socialize/UMShareAPI;->deleteOauth(Landroid/app/Activity;Lcom/umeng/socialize/bean/SHARE_MEDIA;Lcom/umeng/socialize/UMAuthListener;)V

    .line 119
    :cond_1
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
