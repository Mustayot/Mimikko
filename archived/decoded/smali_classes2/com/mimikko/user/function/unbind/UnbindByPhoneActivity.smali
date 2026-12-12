.class public Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "UnbindByPhoneActivity.java"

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
    path = "/user/unbind/phone"
.end annotation


# instance fields
.field private cWK:Lio/reactivex/disposables/CompositeDisposable;

.field dmB:Landroid/widget/EditText;

.field private dmC:Landroid/widget/Button;

.field private dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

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

.field dmM:Landroid/widget/EditText;

.field private dmN:Landroid/widget/ImageView;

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

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->handler:Landroid/os/Handler;

    .line 48
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 217
    new-instance v0, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByPhoneActivity$V9qe-Mdes1dcDOA6HtcGfHoUg8w;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByPhoneActivity$V9qe-Mdes1dcDOA6HtcGfHoUg8w;-><init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic ZO()V
    .locals 1

    const/4 v0, 0x1

    .line 217
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fk(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private aCl()V
    .locals 4

    .line 116
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 117
    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmM:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-static {v1}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v0}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 124
    :cond_0
    invoke-static {v1}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_phone:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 129
    :cond_1
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UnbindUIInfo;->getType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 140
    :pswitch_0
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmG:Ldef/blo;

    sget-object v3, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v3}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result v3

    invoke-interface {v2, v3, v1, v0}, Ldef/blo;->e(ILjava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 137
    :pswitch_1
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmG:Ldef/blo;

    sget-object v3, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v3}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result v3

    invoke-interface {v2, v3, v1, v0}, Ldef/blo;->e(ILjava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 134
    :pswitch_2
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmG:Ldef/blo;

    invoke-interface {v2, v1, v0}, Ldef/blo;->as(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 131
    :pswitch_3
    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmG:Ldef/blo;

    invoke-interface {v2, v1, v0}, Ldef/blo;->ar(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->duc:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :goto_0
    return-void

    .line 120
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fB(Ljava/lang/String;)V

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

.method private aCm()V
    .locals 1

    .line 184
    new-instance v0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;-><init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->duc:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->azA()V

    return-void
.end method

.method private azA()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmM:Landroid/widget/EditText;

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

    invoke-static {v0}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 153
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmG:Ldef/blo;

    invoke-interface {v1, v0}, Ldef/blo;->ll(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 150
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_phone:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private azC()V
    .locals 1

    .line 159
    new-instance v0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;-><init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Landroid/widget/Button;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmC:Landroid/widget/Button;

    return-object p0
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->aCl()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->countDown()V

    return-void
.end method

.method private countDown()V
    .locals 7

    .line 231
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 232
    new-instance v0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;-><init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;JJ)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    .line 245
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmJ:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lcom/mimikko/user/beans/UnbindUIInfo;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    return-object p0
.end method

.method public static synthetic lambda$2JYAi2tl3aulb04FjcBoFyW-oNQ(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$V9qe-Mdes1dcDOA6HtcGfHoUg8w(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->ZO()V

    return-void
.end method

.method public static synthetic lambda$W_AmThA5yGxlDE_yVG_c-CkzZd0(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aCi()Lcom/mimikko/user/function/unbind/b;
    .locals 1

    .line 52
    new-instance v0, Lcom/mimikko/user/function/unbind/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/unbind/b;-><init>()V

    return-object v0
.end method

.method public abY()V
    .locals 1

    .line 70
    sget v0, Lcom/mimikko/user/b$i;->et_unbind_phone_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmM:Landroid/widget/EditText;

    .line 71
    sget v0, Lcom/mimikko/user/b$i;->et_unbind_phone_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmB:Landroid/widget/EditText;

    .line 72
    sget v0, Lcom/mimikko/user/b$i;->btn_unbind_phone_send_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmC:Landroid/widget/Button;

    .line 73
    sget v0, Lcom/mimikko/user/b$i;->btn_unbind_phone_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 74
    sget v0, Lcom/mimikko/user/b$i;->iv_unbind_phone_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmN:Landroid/widget/ImageView;

    .line 75
    sget v0, Lcom/mimikko/user/b$i;->iv_unbind_phone_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmF:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 76
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 81
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->type:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->finish()V

    return-void

    .line 87
    :cond_0
    new-instance v0, Lcom/mimikko/user/beans/UnbindUIInfo;

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->type:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/mimikko/user/beans/UnbindUIInfo;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    .line 88
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UnbindUIInfo;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    .line 89
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->finish()V

    return-void

    .line 93
    :cond_1
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object v0

    if-nez v0, :cond_2

    .line 95
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->finish()V

    return-void

    .line 99
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UnbindUIInfo;->getTitleRes()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->setTitle(I)V

    .line 100
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmG:Ldef/blo;

    .line 101
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->azC()V

    .line 102
    invoke-direct {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->aCm()V

    return-void
.end method

.method public acf()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByPhoneActivity$2JYAi2tl3aulb04FjcBoFyW-oNQ;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByPhoneActivity$2JYAi2tl3aulb04FjcBoFyW-oNQ;-><init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)V

    .line 109
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 111
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByPhoneActivity$W_AmThA5yGxlDE_yVG_c-CkzZd0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/unbind/-$$Lambda$UnbindByPhoneActivity$W_AmThA5yGxlDE_yVG_c-CkzZd0;-><init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)V

    .line 112
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->aCi()Lcom/mimikko/user/function/unbind/b;

    move-result-object v0

    return-object v0
.end method

.method public f(Lcom/mimikko/user/beans/models/UserEntity;)Z
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dub:Lcom/mimikko/user/beans/UnbindUIInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UnbindUIInfo;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 261
    :pswitch_0
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getWxOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lD(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 258
    :pswitch_1
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getQqOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lE(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 255
    :pswitch_2
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getEmail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lF(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 252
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

.method public fk(Z)V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmM:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 222
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 223
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 225
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 57
    sget v0, Lcom/mimikko/user/b$l;->activity_unbind_by_phone:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 62
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmN:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 63
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmF:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 64
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 65
    iget-object p2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 274
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 275
    iput-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    .line 277
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_2

    .line 278
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 279
    iput-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 281
    :cond_2
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
