.class public Lcom/mimikko/user/function/changebind/ChangeBindActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "ChangeBindActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/changebind/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/changebind/b;",
        ">;",
        "Lcom/mimikko/user/function/changebind/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/changebind"
.end annotation


# instance fields
.field private dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private dmK:Landroid/os/CountDownTimer;

.field private dmQ:Landroid/support/v7/widget/AppCompatImageView;

.field private dmR:Landroid/support/v7/widget/AppCompatImageView;

.field private dmS:Landroid/support/v7/widget/AppCompatImageView;

.field private dmT:Landroid/widget/EditText;

.field private dmU:Landroid/widget/EditText;

.field private dmV:Landroid/widget/EditText;

.field private dmW:Landroid/widget/Button;

.field private dmX:Landroid/widget/TextView;

.field type:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/changebind/ChangeBindActivity;)Landroid/widget/Button;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmW:Landroid/widget/Button;

    return-object p0
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->azG()V

    return-void
.end method

.method private azF()V
    .locals 5

    .line 99
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmT:Landroid/widget/EditText;

    invoke-static {v0}, Ldef/bhl;->o(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v0

    .line 100
    iget-object v1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmU:Landroid/widget/EditText;

    invoke-static {v1}, Ldef/bhl;->o(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v1

    .line 101
    iget-object v2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmV:Landroid/widget/EditText;

    invoke-static {v2}, Ldef/bhl;->o(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v2

    .line 102
    iget-object v3, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->cYO:Ldef/bih;

    check-cast v3, Lcom/mimikko/user/function/changebind/b;

    iget-object v4, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->type:Ljava/lang/String;

    invoke-virtual {v3, v4, v0, v1, v2}, Lcom/mimikko/user/function/changebind/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private azG()V
    .locals 4

    .line 106
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmT:Landroid/widget/EditText;

    invoke-static {v0}, Ldef/bhl;->o(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v0

    .line 107
    iget-object v1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmU:Landroid/widget/EditText;

    invoke-static {v1}, Ldef/bhl;->o(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v1

    .line 108
    iget-object v2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->cYO:Ldef/bih;

    check-cast v2, Lcom/mimikko/user/function/changebind/b;

    iget-object v3, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->type:Ljava/lang/String;

    invoke-virtual {v2, v3, v0, v1}, Lcom/mimikko/user/function/changebind/b;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->azF()V

    return-void
.end method

.method private ko(Ljava/lang/String;)V
    .locals 2

    .line 72
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmQ:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_line_phone:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 75
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmR:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_line_phone:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 76
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmT:Landroid/widget/EditText;

    sget v0, Lcom/mimikko/user/b$q;->msg_hint_history_phone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 77
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmU:Landroid/widget/EditText;

    sget v0, Lcom/mimikko/user/b$q;->phone_hint:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 78
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmX:Landroid/widget/TextView;

    sget v0, Lcom/mimikko/user/b$q;->verify_notice_phone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    sget p1, Lcom/mimikko/user/b$q;->text_title_change_phone:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 80
    :cond_0
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 82
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmQ:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_line_email:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 83
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmR:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_line_email:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 84
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmT:Landroid/widget/EditText;

    sget v0, Lcom/mimikko/user/b$q;->msg_hint_history_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 85
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmU:Landroid/widget/EditText;

    sget v0, Lcom/mimikko/user/b$q;->email_hint:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 86
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmX:Landroid/widget/TextView;

    sget v0, Lcom/mimikko/user/b$q;->verify_notice_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    sget p1, Lcom/mimikko/user/b$q;->text_title_change_email:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->setTitle(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic lambda$9QRVzg8QYu6EyGR8ittNChcZPuc(Lcom/mimikko/user/function/changebind/ChangeBindActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$C_bzYFs_6DYulX6Cog86x2-igyo(Lcom/mimikko/user/function/changebind/ChangeBindActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 43
    sget v0, Lcom/mimikko/user/b$i;->iv_history_pic:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmQ:Landroid/support/v7/widget/AppCompatImageView;

    .line 44
    sget v0, Lcom/mimikko/user/b$i;->iv_content_pic:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmR:Landroid/support/v7/widget/AppCompatImageView;

    .line 45
    sget v0, Lcom/mimikko/user/b$i;->iv_send_pic:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmS:Landroid/support/v7/widget/AppCompatImageView;

    .line 47
    sget v0, Lcom/mimikko/user/b$i;->et_history_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmT:Landroid/widget/EditText;

    .line 48
    sget v0, Lcom/mimikko/user/b$i;->et_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmU:Landroid/widget/EditText;

    .line 49
    sget v0, Lcom/mimikko/user/b$i;->et_verify_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmV:Landroid/widget/EditText;

    .line 51
    sget v0, Lcom/mimikko/user/b$i;->tv_hint_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmX:Landroid/widget/TextView;

    .line 52
    sget v0, Lcom/mimikko/user/b$i;->btn_send_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmW:Landroid/widget/Button;

    .line 53
    sget v0, Lcom/mimikko/user/b$i;->btn_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/4 v0, 0x1

    .line 55
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 60
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 61
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->type:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->finish()V

    return-void

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/changebind/b;

    iget-object v1, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/changebind/b;->kp(Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->type:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->ko(Ljava/lang/String;)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmW:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/changebind/-$$Lambda$ChangeBindActivity$C_bzYFs_6DYulX6Cog86x2-igyo;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/changebind/-$$Lambda$ChangeBindActivity$C_bzYFs_6DYulX6Cog86x2-igyo;-><init>(Lcom/mimikko/user/function/changebind/ChangeBindActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 95
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/changebind/-$$Lambda$ChangeBindActivity$9QRVzg8QYu6EyGR8ittNChcZPuc;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/changebind/-$$Lambda$ChangeBindActivity$9QRVzg8QYu6EyGR8ittNChcZPuc;-><init>(Lcom/mimikko/user/function/changebind/ChangeBindActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->azH()Lcom/mimikko/user/function/changebind/b;

    move-result-object v0

    return-object v0
.end method

.method protected azH()Lcom/mimikko/user/function/changebind/b;
    .locals 1

    .line 113
    new-instance v0, Lcom/mimikko/user/function/changebind/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/changebind/b;-><init>()V

    return-object v0
.end method

.method public azI()V
    .locals 7

    .line 137
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmK:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 138
    new-instance v0, Lcom/mimikko/user/function/changebind/ChangeBindActivity$1;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/changebind/ChangeBindActivity$1;-><init>(Lcom/mimikko/user/function/changebind/ChangeBindActivity;JJ)V

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmK:Landroid/os/CountDownTimer;

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public azJ()V
    .locals 2

    .line 166
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 167
    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->finish()V

    return-void
.end method

.method public fl(Z)V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmW:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public fm(Z)V
    .locals 2

    .line 156
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 157
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 158
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmT:Landroid/widget/EditText;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 159
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmU:Landroid/widget/EditText;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmV:Landroid/widget/EditText;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 161
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmW:Landroid/widget/Button;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 118
    sget v0, Lcom/mimikko/user/b$l;->activity_change_bind:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 123
    iget-object p2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmQ:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p2, p4}, Landroid/support/v7/widget/AppCompatImageView;->setColorFilter(I)V

    .line 124
    iget-object p2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmR:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p2, p4}, Landroid/support/v7/widget/AppCompatImageView;->setColorFilter(I)V

    .line 125
    iget-object p2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmS:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p2, p4}, Landroid/support/v7/widget/AppCompatImageView;->setColorFilter(I)V

    .line 126
    iget-object p2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmW:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 127
    iget-object p2, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 172
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    .line 173
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmK:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/mimikko/user/function/changebind/ChangeBindActivity;->dmK:Landroid/os/CountDownTimer;

    :cond_0
    return-void
.end method
