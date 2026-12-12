.class public Lcom/mimikko/user/function/bind/BindPhoneActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "BindPhoneActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/bind/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/bind/b;",
        ">;",
        "Lcom/mimikko/user/function/bind/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/bind/phone"
.end annotation


# instance fields
.field private cWK:Lio/reactivex/disposables/CompositeDisposable;

.field dmB:Landroid/widget/EditText;

.field private dmC:Landroid/widget/Button;

.field private dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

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

.field dmM:Landroid/widget/EditText;

.field private dmN:Landroid/widget/ImageView;

.field dmO:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->handler:Landroid/os/Handler;

    .line 37
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 172
    new-instance v0, Lcom/mimikko/user/function/bind/-$$Lambda$BindPhoneActivity$Z1oUMioq3Y-ZSp_QStbix8kmg3w;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/bind/-$$Lambda$BindPhoneActivity$Z1oUMioq3Y-ZSp_QStbix8kmg3w;-><init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic ZO()V
    .locals 1

    const/4 v0, 0x1

    .line 172
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->fk(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/bind/BindPhoneActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->azA()V

    return-void
.end method

.method private azA()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmM:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmG:Ldef/blo;

    invoke-interface {v1, v0}, Ldef/blo;->ll(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 90
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_phone:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private azB()V
    .locals 3

    .line 97
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmM:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 98
    iget-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 100
    invoke-static {v0}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v1}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    invoke-static {v0}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 105
    invoke-virtual {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_phone:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 109
    :cond_1
    iget-object v2, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmG:Ldef/blo;

    invoke-interface {v2, v0, v1}, Ldef/blo;->ap(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmO:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 101
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private azC()V
    .locals 1

    .line 115
    new-instance v0, Lcom/mimikko/user/function/bind/BindPhoneActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity$1;-><init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private azE()V
    .locals 1

    .line 141
    new-instance v0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;-><init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmO:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/bind/BindPhoneActivity;)Landroid/widget/Button;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmC:Landroid/widget/Button;

    return-object p0
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->azB()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/bind/BindPhoneActivity;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->countDown()V

    return-void
.end method

.method private countDown()V
    .locals 7

    .line 203
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 204
    new-instance v0, Lcom/mimikko/user/function/bind/BindPhoneActivity$3;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/bind/BindPhoneActivity$3;-><init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;JJ)V

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    .line 217
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/bind/BindPhoneActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    return-object p0
.end method

.method public static synthetic lambda$7oXm6wL8N5-_RRDc1rxfb4sdDFA(Lcom/mimikko/user/function/bind/BindPhoneActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$Z1oUMioq3Y-ZSp_QStbix8kmg3w(Lcom/mimikko/user/function/bind/BindPhoneActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->ZO()V

    return-void
.end method

.method public static synthetic lambda$byAqNhliG3MrAHj43FqDvYm-Pw0(Lcom/mimikko/user/function/bind/BindPhoneActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 59
    sget v0, Lcom/mimikko/user/b$i;->et_bind_phone_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmM:Landroid/widget/EditText;

    .line 60
    sget v0, Lcom/mimikko/user/b$i;->et_bind_phone_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmB:Landroid/widget/EditText;

    .line 61
    sget v0, Lcom/mimikko/user/b$i;->et_bind_phone_send_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmC:Landroid/widget/Button;

    .line 62
    sget v0, Lcom/mimikko/user/b$i;->btn_bind_phone_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 63
    sget v0, Lcom/mimikko/user/b$i;->iv_bind_phone_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmF:Landroid/widget/ImageView;

    .line 64
    sget v0, Lcom/mimikko/user/b$i;->iv_bind_phone_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmN:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 65
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 70
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmG:Ldef/blo;

    .line 72
    invoke-direct {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->azC()V

    .line 74
    invoke-direct {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->azE()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/bind/-$$Lambda$BindPhoneActivity$byAqNhliG3MrAHj43FqDvYm-Pw0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/bind/-$$Lambda$BindPhoneActivity$byAqNhliG3MrAHj43FqDvYm-Pw0;-><init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;)V

    .line 80
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/bind/-$$Lambda$BindPhoneActivity$7oXm6wL8N5-_RRDc1rxfb4sdDFA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/bind/-$$Lambda$BindPhoneActivity$7oXm6wL8N5-_RRDc1rxfb4sdDFA;-><init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;)V

    .line 83
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->azz()Lcom/mimikko/user/function/bind/b;

    move-result-object v0

    return-object v0
.end method

.method protected azz()Lcom/mimikko/user/function/bind/b;
    .locals 1

    .line 41
    new-instance v0, Lcom/mimikko/user/function/bind/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/bind/b;-><init>()V

    return-object v0
.end method

.method public fk(Z)V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmM:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 176
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 177
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 178
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 180
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 46
    sget v0, Lcom/mimikko/user/b$l;->activity_bind_phone:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 51
    iget-object p2, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmN:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 52
    iget-object p2, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmF:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 53
    iget-object p2, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmC:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 54
    iget-object p2, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 189
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 190
    iput-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmK:Landroid/os/CountDownTimer;

    .line 192
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_2

    .line 193
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 194
    iput-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 196
    :cond_2
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
