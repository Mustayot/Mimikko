.class public Lcom/mimikko/user/function/login/LoginActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "LoginActivity.java"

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
    path = "/user/saveLoginInfo"
.end annotation


# static fields
.field private static final dpN:I = 0x7d0


# instance fields
.field private dmJ:Ljava/lang/Runnable;

.field private dpQ:Landroid/widget/EditText;

.field private dpR:Landroid/widget/EditText;

.field private dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private dpU:Landroid/widget/TextView;

.field private dpV:Landroid/widget/TextView;

.field private dpW:Landroid/widget/ImageView;

.field private dpX:Landroid/widget/ImageView;

.field private dpY:Landroid/widget/ImageView;

.field private dpZ:Landroid/widget/ImageView;

.field private dqa:Landroid/view/View;

.field private dqb:Landroid/view/View;

.field private dqc:Landroid/view/View;

.field private dqd:Landroid/view/View;

.field private dqe:Landroid/view/View;

.field private dqf:Z

.field private dqg:Landroid/widget/PopupWindow;

.field private dqh:Landroid/app/AlertDialog;

.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqf:Z

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->handler:Landroid/os/Handler;

    .line 49
    new-instance v0, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$5Wilgk0pmFfhiUcX5G2gJ2JCDeA;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$5Wilgk0pmFfhiUcX5G2gJ2JCDeA;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic a(Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 161
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->cYO:Ldef/bih;

    if-eqz p2, :cond_0

    .line 162
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/login/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/user/function/login/b;->b(Lcom/mimikko/user/beans/OAuthPayload;)V

    :cond_0
    return-void
.end method

.method private aAF()V
    .locals 4

    .line 207
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpQ:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 208
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpR:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 209
    iget-object v2, p0, Lcom/mimikko/user/function/login/LoginActivity;->cYO:Ldef/bih;

    check-cast v2, Lcom/mimikko/user/function/login/b;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Lcom/mimikko/user/function/login/b;->a(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/user/beans/OAuthPayload;)V

    return-void
.end method

.method private aAI()V
    .locals 4

    .line 214
    invoke-static {}, Lcom/mimikko/user/function/login/c;->aAP()Lcom/mimikko/user/function/login/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/function/login/c;->aAQ()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    sget v0, Lcom/mimikko/user/b$i;->user_login_id_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    .line 221
    iget-boolean v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqf:Z

    if-nez v1, :cond_2

    .line 223
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 224
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_1
    const/4 v1, 0x4

    .line 227
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/login/LoginActivity;->oY(I)V

    .line 229
    invoke-static {}, Lcom/mimikko/user/function/login/c;->aAP()Lcom/mimikko/user/function/login/c;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$nE7twIL8JYLzbndoj_72yT7mt4E;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$nE7twIL8JYLzbndoj_72yT7mt4E;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    new-instance v3, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$6UTzWf9KwfuZFtdXaMDRcFuvKk8;

    invoke-direct {v3, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$6UTzWf9KwfuZFtdXaMDRcFuvKk8;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    invoke-virtual {v1, p0, v0, v2, v3}, Lcom/mimikko/user/function/login/c;->a(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;Ldef/ij;)Landroid/widget/PopupWindow;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    .line 246
    sget v0, Lcom/mimikko/user/b$i;->user_right_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    sget v1, Lcom/mimikko/user/b$h;->ic_line_user_up_arrow:I

    .line 247
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 248
    iput-boolean v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqf:Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 251
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->oY(I)V

    .line 253
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    if-nez v1, :cond_3

    goto :goto_1

    .line 257
    :cond_3
    sget v1, Lcom/mimikko/user/b$i;->user_right_icon:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/AppCompatImageView;

    sget v2, Lcom/mimikko/user/b$h;->ic_line_user_down_arrow:I

    .line 258
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    .line 260
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 261
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 v1, 0x0

    .line 262
    iput-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    .line 264
    :cond_4
    iput-boolean v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqf:Z

    :goto_0
    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method private synthetic aAJ()V
    .locals 2

    .line 233
    sget v0, Lcom/mimikko/user/b$i;->user_right_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    sget v1, Lcom/mimikko/user/b$h;->ic_line_user_down_arrow:I

    .line 234
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    const/4 v0, 0x0

    .line 235
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->oY(I)V

    .line 236
    iput-boolean v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqf:Z

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    return-void
.end method

.method private synthetic aN(Landroid/view/View;)V
    .locals 0

    .line 137
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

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

    .line 120
    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->WEIXIN:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->b(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    return-void
.end method

.method private synthetic afE()V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->fv(Z)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 154
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/user/bind/oauth"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "payload"

    .line 155
    invoke-virtual {p2, p3, p1}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    .line 156
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 157
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->finish()V

    return-void
.end method

.method private b(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/login/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/login/b;->c(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    return-void
.end method

.method private synthetic bc(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 134
    invoke-direct {p0}, Lcom/mimikko/user/function/login/LoginActivity;->aAI()V

    return-void
.end method

.method private synthetic bd(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 130
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/register"

    .line 131
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic be(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/findpassword/phone"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 127
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic bf(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->onFinish()V

    return-void
.end method

.method private synthetic bg(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->QQ:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->b(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/findpassword/phone"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 114
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    invoke-direct {p0}, Lcom/mimikko/user/function/login/LoginActivity;->aAF()V

    return-void
.end method

.method private synthetic kK(Ljava/lang/String;)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpQ:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 242
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->oY(I)V

    .line 243
    iput-boolean p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqf:Z

    const/4 p1, 0x0

    .line 244
    iput-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    return-void
.end method

.method private l(Landroid/view/View;Z)V
    .locals 3

    .line 287
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p2, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 288
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p2, :cond_1

    const-wide/16 v1, 0x190

    goto :goto_1

    :cond_1
    const-wide/16 v1, 0xc8

    .line 289
    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/LoginActivity$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimikko/user/function/login/LoginActivity$1;-><init>(Lcom/mimikko/user/function/login/LoginActivity;Landroid/view/View;Z)V

    .line 290
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method public static synthetic lambda$3L6Wg0iSh3i7BgX25MYqOFtt6_I(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->bg(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$5Wilgk0pmFfhiUcX5G2gJ2JCDeA(Lcom/mimikko/user/function/login/LoginActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/login/LoginActivity;->afE()V

    return-void
.end method

.method public static synthetic lambda$6UTzWf9KwfuZFtdXaMDRcFuvKk8(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->kK(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$AM0DDYkvRIxqi_VOP7QDjfDeQ_g(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$IAa0z9jzhZWhc68hzZZX-kiqllc(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$T0f18D5ouw7j7iukqYSDHlXGqJg(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->bc(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$i5Pl0Rqu7AhOSCaM2moC9WE28uA(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->bf(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$kpyPca_TsSIZFtTS7RSl03Iyyj0(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->aU(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$n4g30hjjcMB-xi6MshVpIVIgNEY(Lcom/mimikko/user/function/login/LoginActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->aN(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$nE7twIL8JYLzbndoj_72yT7mt4E(Lcom/mimikko/user/function/login/LoginActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/login/LoginActivity;->aAJ()V

    return-void
.end method

.method public static synthetic lambda$oY1xPcQfch2NZeGEDPYexfmUDrQ(Lcom/mimikko/user/function/login/LoginActivity;Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/login/LoginActivity;->a(Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$yNeUq5skt7Dc6YHf2ntYN6ZeXL0(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->bd(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$yans1LxQZDAhjZ_-MPntkkbzf3U(Lcom/mimikko/user/function/login/LoginActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->be(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$z6xfzdwzQjhSgrHbM0GtX9VHn8o(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/login/LoginActivity;->q(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$zgpKOj0ti5N0zDR3hlQNgisoZOA(Lcom/mimikko/user/function/login/LoginActivity;Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/login/LoginActivity;->b(Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private oY(I)V
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 272
    :goto_0
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqd:Landroid/view/View;

    invoke-direct {p0, v1, p1}, Lcom/mimikko/user/function/login/LoginActivity;->l(Landroid/view/View;Z)V

    .line 273
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqa:Landroid/view/View;

    invoke-direct {p0, v1, p1}, Lcom/mimikko/user/function/login/LoginActivity;->l(Landroid/view/View;Z)V

    .line 274
    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqb:Landroid/view/View;

    invoke-direct {p0, v1, p1}, Lcom/mimikko/user/function/login/LoginActivity;->l(Landroid/view/View;Z)V

    if-eqz p1, :cond_1

    .line 277
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqc:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 278
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqe:Landroid/view/View;

    sget v0, Lcom/mimikko/user/b$h;->bg_login_round:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_1

    .line 280
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqc:Landroid/view/View;

    sget v1, Lcom/mimikko/user/b$h;->bg_login_round_upper:I

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 281
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqe:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_1
    return-void
.end method

.method private static synthetic q(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/OAuthPayload;)V
    .locals 3

    .line 146
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 149
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$q;->login_bind_account:I

    .line 150
    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/login/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->login_tip_nologin:I

    .line 151
    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/login/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->login_yes:I

    .line 152
    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/login/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;-><init>(Lcom/mimikko/user/function/login/LoginActivity;Lcom/mimikko/user/beans/OAuthPayload;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 159
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$q;->login_no:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$oY1xPcQfch2NZeGEDPYexfmUDrQ;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$oY1xPcQfch2NZeGEDPYexfmUDrQ;-><init>(Lcom/mimikko/user/function/login/LoginActivity;Lcom/mimikko/user/beans/OAuthPayload;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 165
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->login_nologin:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$z6xfzdwzQjhSgrHbM0GtX9VHn8o;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$z6xfzdwzQjhSgrHbM0GtX9VHn8o;

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 166
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqh:Landroid/app/AlertDialog;

    return-void
.end method

.method protected aAE()Lcom/mimikko/user/function/login/b;
    .locals 1

    .line 54
    new-instance v0, Lcom/mimikko/user/function/login/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/login/b;-><init>()V

    return-object v0
.end method

.method public aAG()V
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 180
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->finish()V

    return-void
.end method

.method public aAH()V
    .locals 4

    .line 203
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 1

    .line 83
    sget v0, Lcom/mimikko/user/b$i;->et_username:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpQ:Landroid/widget/EditText;

    .line 84
    sget v0, Lcom/mimikko/user/b$i;->et_password:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpR:Landroid/widget/EditText;

    .line 85
    sget v0, Lcom/mimikko/user/b$i;->login_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 86
    sget v0, Lcom/mimikko/user/b$i;->icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpW:Landroid/widget/ImageView;

    .line 87
    sget v0, Lcom/mimikko/user/b$i;->user_Pic:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpX:Landroid/widget/ImageView;

    .line 88
    sget v0, Lcom/mimikko/user/b$i;->pwd_pic:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpY:Landroid/widget/ImageView;

    .line 89
    sget v0, Lcom/mimikko/user/b$i;->tv_forget_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpU:Landroid/widget/TextView;

    .line 90
    sget v0, Lcom/mimikko/user/b$i;->tv_register:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpV:Landroid/widget/TextView;

    .line 91
    sget v0, Lcom/mimikko/user/b$i;->user_right_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpZ:Landroid/widget/ImageView;

    .line 93
    sget v0, Lcom/mimikko/user/b$i;->user_login_id_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqc:Landroid/view/View;

    .line 94
    sget v0, Lcom/mimikko/user/b$i;->user_service_helper_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqd:Landroid/view/View;

    .line 95
    sget v0, Lcom/mimikko/user/b$i;->login_divider_gray:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqa:Landroid/view/View;

    .line 96
    sget v0, Lcom/mimikko/user/b$i;->user_login_pwd_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqb:Landroid/view/View;

    .line 97
    sget v0, Lcom/mimikko/user/b$i;->relative_linear:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqe:Landroid/view/View;

    .line 98
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    return-void
.end method

.method public aca()V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/login/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/login/b;->init()V

    .line 104
    invoke-static {}, Lcom/mimikko/user/function/login/c;->aAP()Lcom/mimikko/user/function/login/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/function/login/c;->aAR()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$AM0DDYkvRIxqi_VOP7QDjfDeQ_g;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$AM0DDYkvRIxqi_VOP7QDjfDeQ_g;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 110
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 112
    sget v0, Lcom/mimikko/user/b$i;->tv_forget_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$IAa0z9jzhZWhc68hzZZX-kiqllc;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$IAa0z9jzhZWhc68hzZZX-kiqllc;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 113
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 116
    sget v0, Lcom/mimikko/user/b$i;->layout_qq:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$3L6Wg0iSh3i7BgX25MYqOFtt6_I;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$3L6Wg0iSh3i7BgX25MYqOFtt6_I;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 117
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 119
    sget v0, Lcom/mimikko/user/b$i;->layout_wechat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$kpyPca_TsSIZFtTS7RSl03Iyyj0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$kpyPca_TsSIZFtTS7RSl03Iyyj0;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 120
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 122
    sget v0, Lcom/mimikko/user/b$i;->tv_not_login:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$i5Pl0Rqu7AhOSCaM2moC9WE28uA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$i5Pl0Rqu7AhOSCaM2moC9WE28uA;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 123
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 125
    sget v0, Lcom/mimikko/user/b$i;->tv_forget_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$yans1LxQZDAhjZ_-MPntkkbzf3U;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$yans1LxQZDAhjZ_-MPntkkbzf3U;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 126
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 129
    sget v0, Lcom/mimikko/user/b$i;->tv_register:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$yNeUq5skt7Dc6YHf2ntYN6ZeXL0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$yNeUq5skt7Dc6YHf2ntYN6ZeXL0;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 130
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 133
    sget v0, Lcom/mimikko/user/b$i;->user_right_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/login/LoginActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$T0f18D5ouw7j7iukqYSDHlXGqJg;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$T0f18D5ouw7j7iukqYSDHlXGqJg;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    .line 134
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 136
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpQ:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$n4g30hjjcMB-xi6MshVpIVIgNEY;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$n4g30hjjcMB-xi6MshVpIVIgNEY;-><init>(Lcom/mimikko/user/function/login/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/mimikko/user/function/login/LoginActivity;->aAE()Lcom/mimikko/user/function/login/b;

    move-result-object v0

    return-object v0
.end method

.method public fv(Z)V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 172
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 173
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpQ:Landroid/widget/EditText;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 174
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpR:Landroid/widget/EditText;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 59
    sget v0, Lcom/mimikko/user/b$l;->activity_login:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 73
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpW:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 74
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpX:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 75
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpY:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 76
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpU:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpV:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 78
    iget-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity;->dpT:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 306
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 308
    invoke-static {p0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/umeng/socialize/UMShareAPI;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    .line 190
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqh:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 191
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqh:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 192
    iput-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqh:Landroid/app/AlertDialog;

    .line 195
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 196
    iget-object v0, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 197
    iput-object v1, p0, Lcom/mimikko/user/function/login/LoginActivity;->dqg:Landroid/widget/PopupWindow;

    :cond_2
    return-void
.end method
