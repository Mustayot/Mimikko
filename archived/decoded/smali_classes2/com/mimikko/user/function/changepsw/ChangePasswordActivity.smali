.class public Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ChangePasswordActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/user/changepassword"
.end annotation


# instance fields
.field private cWK:Lio/reactivex/disposables/CompositeDisposable;

.field dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private dmG:Ldef/blo;

.field dmJ:Ljava/lang/Runnable;

.field private dnb:Landroid/widget/ImageView;

.field private dnc:Landroid/widget/ImageView;

.field private dnd:Landroid/widget/ImageView;

.field private dne:Landroid/widget/TextView;

.field dnf:Landroid/widget/EditText;

.field dng:Landroid/widget/EditText;

.field dnh:Landroid/widget/EditText;

.field dni:Lcom/mimikko/common/network/c;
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

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->handler:Landroid/os/Handler;

    .line 44
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 138
    new-instance v0, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$WdOdUqnO365h5ClKuR6QjnBBdeM;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$WdOdUqnO365h5ClKuR6QjnBBdeM;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic ZO()V
    .locals 1

    const/4 v0, 0x1

    .line 138
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->fk(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private azM()V
    .locals 3

    .line 91
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnf:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 92
    iget-object v1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dng:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 93
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v0, "\u9601\u4e0b,\u65b0\u5bc6\u7801\u548c\u539f\u5bc6\u7801\u4e0d\u53ef\u4ee5\u76f8\u540c\u54e6~"

    .line 99
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 102
    :cond_1
    invoke-static {v0}, Lcom/mimikko/common/utils/f;->eE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 103
    iget-object v2, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmG:Ldef/blo;

    invoke-interface {v2, v0, v1}, Ldef/blo;->ao(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dni:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 94
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private azN()V
    .locals 1

    .line 109
    new-instance v0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dni:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private azO()V
    .locals 4

    .line 163
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 164
    sget v1, Lcom/mimikko/user/b$q;->user_forget_password:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Integer;

    sget v2, Lcom/mimikko/user/b$q;->find_password_by_phone:I

    .line 165
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget v2, Lcom/mimikko/user/b$q;->find_password_by_email:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v1}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/changepsw/-$$Lambda$lkgkOpqtgsIGB1GZXPfUrjW91to;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/changepsw/-$$Lambda$lkgkOpqtgsIGB1GZXPfUrjW91to;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V

    invoke-virtual {v1, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v1

    invoke-virtual {v1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$C_FE6OBt2gzFu0hyrNdZxTKUCvY;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$C_FE6OBt2gzFu0hyrNdZxTKUCvY;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v3, v2}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v2, 0x0

    .line 180
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->azO()V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->azM()V

    return-void
.end method

.method public static synthetic lambda$C_FE6OBt2gzFu0hyrNdZxTKUCvY(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->p(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$U3O54F1-gsLuDpbAgEQQfOl8Z9U(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$WdOdUqnO365h5ClKuR6QjnBBdeM(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->ZO()V

    return-void
.end method

.method public static synthetic lambda$hg-ujSpHMEK_zgveEQpcxBm_-DY(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic p(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 166
    invoke-virtual {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->finish()V

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 173
    :pswitch_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string v0, "/user/findpassword/email"

    invoke-virtual {p2, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    .line 174
    invoke-virtual {p2, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 169
    :pswitch_1
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string v0, "/user/findpassword/phone"

    invoke-virtual {p2, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    .line 170
    invoke-virtual {p2, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 178
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public abY()V
    .locals 1

    const/4 v0, 0x1

    .line 62
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->eP(Z)V

    .line 63
    sget v0, Lcom/mimikko/user/b$i;->et_change_pswd_old:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnf:Landroid/widget/EditText;

    .line 64
    sget v0, Lcom/mimikko/user/b$i;->et_change_pswd_new:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dng:Landroid/widget/EditText;

    .line 65
    sget v0, Lcom/mimikko/user/b$i;->et_change_pswd_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnh:Landroid/widget/EditText;

    .line 66
    sget v0, Lcom/mimikko/user/b$i;->btn_change_pswd_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 67
    sget v0, Lcom/mimikko/user/b$i;->iv_change_pswd_old:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnb:Landroid/widget/ImageView;

    .line 68
    sget v0, Lcom/mimikko/user/b$i;->iv_change_pswd_new:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnc:Landroid/widget/ImageView;

    .line 69
    sget v0, Lcom/mimikko/user/b$i;->iv_change_pswd_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnd:Landroid/widget/ImageView;

    .line 70
    sget v0, Lcom/mimikko/user/b$i;->tv_change_pswd_forget:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dne:Landroid/widget/TextView;

    return-void
.end method

.method public aca()V
    .locals 2

    .line 76
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmG:Ldef/blo;

    .line 78
    invoke-direct {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->azN()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dne:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$U3O54F1-gsLuDpbAgEQQfOl8Z9U;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$U3O54F1-gsLuDpbAgEQQfOl8Z9U;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$hg-ujSpHMEK_zgveEQpcxBm_-DY;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$hg-ujSpHMEK_zgveEQpcxBm_-DY;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public fk(Z)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnf:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 142
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dng:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnh:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 144
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 146
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 48
    sget v0, Lcom/mimikko/user/b$l;->activity_change_password:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 53
    iget-object p2, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnb:Landroid/widget/ImageView;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p4, p3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 54
    iget-object p2, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnc:Landroid/widget/ImageView;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p4, p3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 55
    iget-object p2, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dnd:Landroid/widget/ImageView;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p4, p3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 56
    iget-object p2, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dne:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 57
    iget-object p2, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_1

    .line 156
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    const/4 v0, 0x0

    .line 157
    iput-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dni:Lcom/mimikko/common/network/c;

    .line 159
    :cond_1
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    return-void
.end method
