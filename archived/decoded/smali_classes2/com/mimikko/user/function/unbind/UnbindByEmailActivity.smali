.class public Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "UnbindByEmailActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/unbind/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/unbind/b;",
        ">;",
        "Lcom/mimikko/user/function/unbind/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/unbind/email"
.end annotation


# instance fields
.field private cWK:Lio/reactivex/disposables/CompositeDisposable;

.field dmA:Landroid/widget/EditText;

.field dmB:Landroid/widget/EditText;

.field private dmC:Landroid/widget/Button;

.field private dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private dmE:Landroid/widget/ImageView;

.field private dmF:Landroid/widget/ImageView;

.field private dmG:Ldef/blo;

.field private dmH:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private dmJ:Ljava/lang/Runnable;

.field private dmK:Landroid/os/CountDownTimer;

.field private dub:Lcom/mimikko/user/beans/UnbindUIInfo;

.field private duc:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field handler:Landroid/os/Handler;

.field type:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->handler:Landroid/os/Handler;

    .line 45
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 236
    new-instance v0, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByEmailActivity$DuTk0xqUCpMSf1QwGHJxpxqjB9U;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByEmailActivity$DuTk0xqUCpMSf1QwGHJxpxqjB9U;-><init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic ZO()V
    .locals 1

    const/4 v0, 0x1

    .line 236
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fk(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Lcom/mimikko/user/beans/models/UserEntity;)Z
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->f(Lcom/mimikko/user/beans/models/UserEntity;)Z

    move-result p0

    return p0
.end method

.method private aCj()V
    .locals 4

    .line 117
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 118
    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmA:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 120
    invoke-static {v1}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v0}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 124
    :cond_0
    invoke-static {v1}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 129
    :cond_1
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UnbindUIInfo;->getType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 140
    :pswitch_0
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmG:Ldef/blo;

    sget-object v3, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v3}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result v3

    invoke-interface {v2, v3, v1, v0}, Ldef/blo;->f(ILjava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 137
    :pswitch_1
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmG:Ldef/blo;

    sget-object v3, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v3}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result v3

    invoke-interface {v2, v3, v1, v0}, Ldef/blo;->f(ILjava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 134
    :pswitch_2
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmG:Ldef/blo;

    invoke-interface {v2, v1, v0}, Ldef/blo;->au(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 131
    :pswitch_3
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmG:Ldef/blo;

    invoke-interface {v2, v1, v0}, Ldef/blo;->at(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :goto_0
    return-void

    .line 121
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fB(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private aCk()V
    .locals 1

    .line 185
    new-instance v0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;-><init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->duc:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->azA()V

    return-void
.end method

.method private azA()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 149
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 153
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmG:Ldef/blo;

    invoke-interface {v1, v0}, Ldef/blo;->lp(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 150
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private azC()V
    .locals 1

    .line 160
    new-instance v0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;-><init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Landroid/widget/Button;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmC:Landroid/widget/Button;

    return-object p0
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->aCj()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->countDown()V

    return-void
.end method

.method private countDown()V
    .locals 7

    .line 219
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 220
    new-instance v0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$3;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$3;-><init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;JJ)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmJ:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lcom/mimikko/user/beans/UnbindUIInfo;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    return-object p0
.end method

.method private f(Lcom/mimikko/user/beans/models/UserEntity;)Z
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UnbindUIInfo;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 260
    :pswitch_0
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getWxOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lD(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 257
    :pswitch_1
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getQqOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lE(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 254
    :pswitch_2
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getEmail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lF(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 251
    :pswitch_3
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getPhonenum()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lG(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic lambda$-jQf929EN471MnxvJbpXbXvhOFA(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$DuTk0xqUCpMSf1QwGHJxpxqjB9U(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->ZO()V

    return-void
.end method

.method public static synthetic lambda$xDl3bvaeae43P4meh4ZE70fpYZw(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aCi()Lcom/mimikko/user/function/unbind/b;
    .locals 1

    .line 49
    new-instance v0, Lcom/mimikko/user/function/unbind/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/unbind/b;-><init>()V

    return-object v0
.end method

.method public abY()V
    .locals 1

    .line 67
    sget v0, Lcom/mimikko/user/b$i;->et_unbind_email_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmA:Landroid/widget/EditText;

    .line 68
    sget v0, Lcom/mimikko/user/b$i;->et_unbind_email_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmB:Landroid/widget/EditText;

    .line 69
    sget v0, Lcom/mimikko/user/b$i;->btn_unbind_email_send_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmC:Landroid/widget/Button;

    .line 70
    sget v0, Lcom/mimikko/user/b$i;->btn_unbind_email_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 71
    sget v0, Lcom/mimikko/user/b$i;->iv_unbind_email_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmE:Landroid/widget/ImageView;

    .line 72
    sget v0, Lcom/mimikko/user/b$i;->iv_unbind_email_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmF:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 74
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 79
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->type:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->finish()V

    return-void

    .line 85
    :cond_0
    new-instance v0, Lcom/mimikko/user/beans/UnbindUIInfo;

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->type:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/mimikko/user/beans/UnbindUIInfo;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    .line 86
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UnbindUIInfo;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->finish()V

    return-void

    .line 91
    :cond_1
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object v0

    if-nez v0, :cond_2

    .line 93
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->finish()V

    return-void

    .line 97
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UnbindUIInfo;->getTitleRes()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->setTitle(I)V

    .line 99
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmG:Ldef/blo;

    .line 101
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->azC()V

    .line 103
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->aCk()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByEmailActivity$xDl3bvaeae43P4meh4ZE70fpYZw;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByEmailActivity$xDl3bvaeae43P4meh4ZE70fpYZw;-><init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)V

    .line 110
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByEmailActivity$-jQf929EN471MnxvJbpXbXvhOFA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByEmailActivity$-jQf929EN471MnxvJbpXbXvhOFA;-><init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)V

    .line 113
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->aCi()Lcom/mimikko/user/function/unbind/b;

    move-result-object v0

    return-object v0
.end method

.method public fk(Z)V
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 240
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 241
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 242
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 244
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 54
    sget v0, Lcom/mimikko/user/b$l;->activity_unbind_by_email:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 59
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmE:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 60
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmF:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 61
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 273
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 274
    iput-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    .line 276
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_2

    .line 277
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 278
    iput-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 280
    :cond_2
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
