.class public Lcom/mimikko/user/function/verify/VerifyUserActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "VerifyUserActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/user/verify"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "VerifyUserActivity"


# instance fields
.field private bXI:Landroid/app/Dialog;

.field private dmn:Ldef/blo;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    return-void
.end method

.method private synthetic a(Landroid/widget/TextView;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 80
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 81
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->an(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/verify/VerifyUserActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->acz()V

    return-void
.end method

.method private aCA()V
    .locals 3

    .line 125
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const v2, 0x30008

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 126
    invoke-virtual {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->finish()V

    return-void
.end method

.method private acy()V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 142
    iput-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private acz()V
    .locals 1

    .line 130
    invoke-direct {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->acy()V

    .line 131
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 132
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private an(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 97
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    invoke-static {p2}, Lcom/mimikko/common/utils/f;->eE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 102
    new-instance v0, Lcom/mimikko/user/beans/MultiTypeLoginForm;

    invoke-direct {v0, p1, p2}, Lcom/mimikko/user/beans/MultiTypeLoginForm;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    new-instance p1, Lcom/mimikko/common/network/a$b;

    invoke-direct {p1, v0}, Lcom/mimikko/common/network/a$b;-><init>(Lcom/mimikko/common/network/d;)V

    invoke-virtual {p1}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object p1

    .line 104
    iget-object p2, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->dmn:Ldef/blo;

    invoke-interface {p2, p1}, Ldef/blo;->d(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;

    invoke-direct {p2, p0, p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;-><init>(Lcom/mimikko/user/function/verify/VerifyUserActivity;Landroid/content/Context;)V

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->agL()Ldef/bnu;

    move-result-object v0

    .line 104
    invoke-static {p1, p2, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void

    .line 98
    :cond_1
    :goto_0
    sget p1, Lcom/mimikko/user/b$q;->login_account_pwd_not_null:I

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->mj(I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/verify/VerifyUserActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->aCA()V

    return-void
.end method

.method private static synthetic c(Landroid/widget/EditText;)V
    .locals 0

    .line 72
    invoke-static {p0}, Ldef/bgx;->bY(Landroid/view/View;)V

    return-void
.end method

.method private synthetic c(Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p2, 0x0

    .line 89
    iput-object p2, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->mDialog:Landroid/app/Dialog;

    .line 90
    invoke-static {p1}, Ldef/bgx;->hide(Landroid/view/View;)V

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->finish()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/verify/VerifyUserActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->acy()V

    return-void
.end method

.method private init()V
    .locals 6

    .line 66
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$l;->layout_verify_user:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 67
    sget v1, Lcom/mimikko/user/b$i;->tv_note_user_id:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 68
    sget v2, Lcom/mimikko/user/b$i;->tv_note_user_pswd:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 70
    invoke-static {}, Ldef/bjw;->getUserName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    new-instance v3, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$lzwHjs90DG8aymKQpfK2e0CkuhE;

    invoke-direct {v3, v2}, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$lzwHjs90DG8aymKQpfK2e0CkuhE;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 73
    new-instance v3, Ldef/bfz$a;

    invoke-direct {v3, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v4, Lcom/mimikko/user/b$q;->verify_user:I

    .line 74
    invoke-virtual {v3, v4}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v3

    const v4, 0x800003

    .line 75
    invoke-virtual {v3, v4}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object v3

    sget v4, Lcom/mimikko/user/b$q;->verify_user_input_pswd_tip:I

    .line 76
    invoke-virtual {v3, v4}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v3

    .line 77
    invoke-virtual {v3, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    const/4 v3, 0x0

    .line 78
    invoke-virtual {v0, v3}, Ldef/bfz$a;->eI(Z)Ldef/bfz$a;

    move-result-object v0

    sget v4, Lcom/mimikko/user/b$q;->confirm:I

    new-instance v5, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$vJY9NODwVHDIIB23jX_A9Uojv2Y;

    invoke-direct {v5, p0, v1, v2}, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$vJY9NODwVHDIIB23jX_A9Uojv2Y;-><init>(Lcom/mimikko/user/function/verify/VerifyUserActivity;Landroid/widget/TextView;Landroid/widget/EditText;)V

    .line 79
    invoke-virtual {v0, v4, v5}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v3}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    sget-object v3, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$mgcyhnh08TS1L_NOonwHPmKFpDs;->INSTANCE:Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$mgcyhnh08TS1L_NOonwHPmKFpDs;

    .line 85
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$LaFNSNKF03znD5k-UMg6Yzle5fw;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/verify/-$$Lambda$VerifyUserActivity$LaFNSNKF03znD5k-UMg6Yzle5fw;-><init>(Lcom/mimikko/user/function/verify/VerifyUserActivity;Landroid/widget/EditText;)V

    .line 88
    invoke-virtual {v0, v1}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public static synthetic lambda$LaFNSNKF03znD5k-UMg6Yzle5fw(Lcom/mimikko/user/function/verify/VerifyUserActivity;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->c(Landroid/widget/EditText;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$lzwHjs90DG8aymKQpfK2e0CkuhE(Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->c(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic lambda$mgcyhnh08TS1L_NOonwHPmKFpDs(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->w(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$vJY9NODwVHDIIB23jX_A9Uojv2Y(Lcom/mimikko/user/function/verify/VerifyUserActivity;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->a(Landroid/widget/TextView;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private mj(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 146
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static synthetic w(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 86
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method


# virtual methods
.method protected getLayoutId()I
    .locals 1

    .line 52
    sget v0, Lcom/mimikko/user/b$l;->activity_verify_user:I

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 151
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 57
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 59
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/blo;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/blo;

    iput-object p1, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->dmn:Ldef/blo;

    .line 60
    invoke-virtual {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->avt()V

    .line 61
    invoke-direct {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->init()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 158
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onDestroy()V

    .line 159
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity;->mDialog:Landroid/app/Dialog;

    .line 163
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->acy()V

    return-void
.end method
