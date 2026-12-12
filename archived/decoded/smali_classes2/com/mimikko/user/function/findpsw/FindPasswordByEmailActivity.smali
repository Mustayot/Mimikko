.class public Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "FindPasswordByEmailActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/findpsw/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/findpsw/b;",
        ">;",
        "Lcom/mimikko/user/function/findpsw/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/findpassword/email"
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

.field dmH:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field dmJ:Ljava/lang/Runnable;

.field private dmK:Landroid/os/CountDownTimer;

.field private dpn:Landroid/widget/ImageView;

.field private dpo:Landroid/widget/ImageView;

.field private dpp:Landroid/widget/Button;

.field private dpq:Landroid/widget/EditText;

.field dpr:Landroid/widget/EditText;

.field dps:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->handler:Landroid/os/Handler;

    .line 44
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 46
    new-instance v0, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$l-7rZezp-k7Z0PEMVL2nATv3Au8;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$l-7rZezp-k7Z0PEMVL2nATv3Au8;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private aAx()V
    .locals 5

    .line 118
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 120
    iget-object v2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpr:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 121
    iget-object v3, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpq:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 123
    invoke-static {v0}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v1}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v3}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 124
    invoke-static {v2}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    invoke-static {v0}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 129
    invoke-virtual {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 133
    :cond_1
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v0, "\u9601\u4e0b,\u4e24\u6b21\u5bc6\u7801\u4e0d\u4e00\u81f4~"

    .line 134
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 138
    :cond_2
    iget-object v3, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmG:Ldef/blo;

    invoke-interface {v3, v0, v1, v2}, Ldef/blo;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dps:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 125
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private aAy()V
    .locals 1

    .line 169
    new-instance v0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dps:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private synthetic afE()V
    .locals 1

    const/4 v0, 0x1

    .line 46
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fk(Z)V

    return-void
.end method

.method private azA()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 110
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmG:Ldef/blo;

    invoke-interface {v1, v0}, Ldef/blo;->lq(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 111
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private azC()V
    .locals 1

    .line 144
    new-instance v0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->countDown()V

    return-void
.end method

.method private synthetic bg(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/findpassword/phone"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 100
    invoke-direct {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aAx()V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->azA()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private countDown()V
    .locals 7

    .line 239
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 240
    new-instance v0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$3;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$3;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;JJ)V

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    .line 253
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Landroid/widget/Button;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmC:Landroid/widget/Button;

    return-object p0
.end method

.method public static synthetic lambda$heN-uKV-6nHa-YZU9EUu3IjvmHA(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$l-7rZezp-k7Z0PEMVL2nATv3Au8(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->afE()V

    return-void
.end method

.method public static synthetic lambda$qOgzmaU9QvQ2-bQDn6XaBZ3GE-E(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$tsyExA8A3mCA7_CZYhoQTzFnln4(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->bg(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aAw()Lcom/mimikko/user/function/findpsw/b;
    .locals 1

    .line 50
    new-instance v0, Lcom/mimikko/user/function/findpsw/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/findpsw/b;-><init>()V

    return-object v0
.end method

.method public abY()V
    .locals 1

    const/4 v0, 0x1

    .line 72
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->eP(Z)V

    .line 73
    sget v0, Lcom/mimikko/user/b$i;->et_find_pswd_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmA:Landroid/widget/EditText;

    .line 74
    sget v0, Lcom/mimikko/user/b$i;->et_find_pswd_email_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmB:Landroid/widget/EditText;

    .line 75
    sget v0, Lcom/mimikko/user/b$i;->et_find_pswd_email_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpr:Landroid/widget/EditText;

    .line 76
    sget v0, Lcom/mimikko/user/b$i;->et_find_pswd_email_confirm_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpq:Landroid/widget/EditText;

    .line 77
    sget v0, Lcom/mimikko/user/b$i;->btn_find_pswd_email_send_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmC:Landroid/widget/Button;

    .line 78
    sget v0, Lcom/mimikko/user/b$i;->btn_find_pswd_email_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 79
    sget v0, Lcom/mimikko/user/b$i;->btn_find_pwd_via_phone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpp:Landroid/widget/Button;

    .line 80
    sget v0, Lcom/mimikko/user/b$i;->iv_find_pswd_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmE:Landroid/widget/ImageView;

    .line 81
    sget v0, Lcom/mimikko/user/b$i;->iv_find_pswd_email_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmF:Landroid/widget/ImageView;

    .line 82
    sget v0, Lcom/mimikko/user/b$i;->iv_find_pswd_email_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpn:Landroid/widget/ImageView;

    .line 83
    sget v0, Lcom/mimikko/user/b$i;->iv_find_pswd_email_confirm_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpo:Landroid/widget/ImageView;

    return-void
.end method

.method public aca()V
    .locals 2

    .line 88
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmG:Ldef/blo;

    .line 90
    invoke-direct {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->azC()V

    .line 92
    invoke-direct {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aAy()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$qOgzmaU9QvQ2-bQDn6XaBZ3GE-E;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$qOgzmaU9QvQ2-bQDn6XaBZ3GE-E;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 100
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$heN-uKV-6nHa-YZU9EUu3IjvmHA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$heN-uKV-6nHa-YZU9EUu3IjvmHA;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 102
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpp:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$tsyExA8A3mCA7_CZYhoQTzFnln4;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$tsyExA8A3mCA7_CZYhoQTzFnln4;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V

    .line 103
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aAw()Lcom/mimikko/user/function/findpsw/b;

    move-result-object v0

    return-object v0
.end method

.method public fk(Z)V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 210
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpr:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpq:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 213
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 214
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 216
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    return-void
.end method

.method public fl(Z)V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 55
    sget v0, Lcom/mimikko/user/b$l;->activity_find_password_by_email:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 60
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmE:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 61
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmF:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpn:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 63
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpo:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 64
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 65
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 66
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpp:Landroid/widget/Button;

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 67
    iget-object p2, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dpp:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 225
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 226
    iput-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmK:Landroid/os/CountDownTimer;

    .line 228
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_2

    .line 229
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 230
    iput-object v1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 233
    :cond_2
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
