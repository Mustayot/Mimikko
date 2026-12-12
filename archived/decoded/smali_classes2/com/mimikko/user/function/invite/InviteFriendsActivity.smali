.class public Lcom/mimikko/user/function/invite/InviteFriendsActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "InviteFriendsActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/invite/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/invite/b;",
        ">;",
        "Lcom/mimikko/user/function/invite/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/invitefriends"
.end annotation


# instance fields
.field protected cWK:Lio/reactivex/disposables/CompositeDisposable;

.field private dlC:I

.field private dmG:Ldef/blo;

.field private dpA:Landroid/widget/TextView;

.field private dpB:Landroid/widget/TextView;

.field private dpC:Landroid/view/View;

.field private dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

.field private dpE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dpF:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/InviteExchangeItem;",
            ">;"
        }
    .end annotation
.end field

.field private dpG:Z

.field private dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

.field private dpI:Lcom/mimikko/common/network/c;

.field private dpJ:Lcom/mimikko/common/network/c;

.field private dpK:Lcom/mimikko/common/network/c;

.field private dpL:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInvitationExchange;",
            ">;>;"
        }
    .end annotation
.end field

.field private dpx:Landroid/support/v7/widget/RecyclerView;

.field private dpy:I

.field private dpz:I

.field private skinThemeColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dlC:I

    .line 44
    iput v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpy:I

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpE:Ljava/util/List;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpF:Ljava/util/List;

    .line 55
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpG:Z

    .line 178
    new-instance v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpI:Lcom/mimikko/common/network/c;

    .line 235
    new-instance v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpJ:Lcom/mimikko/common/network/c;

    .line 255
    new-instance v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpK:Lcom/mimikko/common/network/c;

    .line 275
    new-instance v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpL:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpE:Ljava/util/List;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->oX(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kJ(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/user/beans/InviteExchangeItem;)Z
    .locals 4

    .line 99
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpE:Ljava/util/List;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$LwOUWFZKDmbNkEzx467n0k0UrSo;

    invoke-direct {v1, p1}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$LwOUWFZKDmbNkEzx467n0k0UrSo;-><init>(Lcom/mimikko/user/beans/InviteExchangeItem;)V

    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    invoke-virtual {p1}, Ldef/ib;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static synthetic a(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/mimikko/user/beans/InviteExchangeItem;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpG:Z

    return p0
.end method

.method private aAC()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setEnabled(Z)V

    .line 155
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 156
    iget v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpz:I

    invoke-static {v0, v1}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method private aAD()V
    .locals 2

    .line 337
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dmG:Ldef/blo;

    const-string v1, "Normal"

    invoke-interface {v0, v1}, Ldef/blo;->lt(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;

    invoke-direct {v1, p0, p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpF:Ljava/util/List;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpF:Ljava/util/List;

    return-object p1
.end method

.method static synthetic b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->oP(I)V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 133
    iget p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpy:I

    if-lez p1, :cond_0

    .line 134
    invoke-direct {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->aAD()V

    goto :goto_0

    .line 136
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->aAC()V

    .line 137
    sget p1, Lcom/mimikko/user/b$q;->invita_code_finish:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpE:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Lcom/mimikko/user/adapter/ExchangeInviteAdapter;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ldef/blo;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dmG:Ldef/blo;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpL:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dlC:I

    return p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Landroid/widget/TextView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpB:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpy:I

    return p0
.end method

.method private kJ(Ljava/lang/String;)V
    .locals 2

    .line 382
    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "clipboard"

    .line 383
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "invitationcode"

    .line 386
    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 385
    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 388
    sget p1, Lcom/mimikko/user/b$q;->copy_success:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$5hEfmTo0U_ELaxkx5McixsR2Ads(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Lcom/mimikko/user/beans/InviteExchangeItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/beans/InviteExchangeItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$LJ7-6S16ocoxFKtHC793AFkSJio(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->p(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$LwOUWFZKDmbNkEzx467n0k0UrSo(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Ts__u4lzV6VyrtgqZ3JXgAu96wA(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method private oP(I)V
    .locals 1

    .line 160
    iput p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dlC:I

    .line 161
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpB:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private oX(I)V
    .locals 1

    .line 165
    iput p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpy:I

    .line 166
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpA:Landroid/widget/TextView;

    iget v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpy:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dlC:I

    if-lez p1, :cond_0

    iget p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->skinThemeColor:I

    if-eqz p1, :cond_0

    .line 169
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    iget v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->skinThemeColor:I

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setPressedBackgroundColor(I)V

    .line 170
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    iget v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->skinThemeColor:I

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setNormalBackgroundColor(I)V

    .line 173
    :cond_0
    iget p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpy:I

    if-gtz p1, :cond_1

    .line 174
    invoke-direct {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->aAC()V

    :cond_1
    return-void
.end method

.method private synthetic p(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 143
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/InviteExchangeItem;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/InviteExchangeItem;->getNeedExchangeCount()I

    move-result p1

    iget p2, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dlC:I

    if-gt p1, p2, :cond_0

    .line 144
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/InviteExchangeItem;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/InviteExchangeItem;->getUserInvitationExchangeId()Ljava/lang/String;

    move-result-object p1

    .line 145
    iget-object p2, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dmG:Ldef/blo;

    invoke-interface {p2, p1}, Ldef/blo;->lv(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpI:Lcom/mimikko/common/network/c;

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 147
    :cond_0
    sget p1, Lcom/mimikko/user/b$q;->invita_friend_again:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected aAB()Lcom/mimikko/user/function/invite/b;
    .locals 1

    .line 62
    new-instance v0, Lcom/mimikko/user/function/invite/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/invite/b;-><init>()V

    return-object v0
.end method

.method public abY()V
    .locals 2

    const/4 v0, 0x1

    .line 83
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->eP(Z)V

    .line 84
    sget v0, Lcom/mimikko/user/b$i;->reward_header:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->tv_header_label:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/mimikko/user/b$q;->reward:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 85
    sget v0, Lcom/mimikko/user/b$i;->reward_header:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->tv_header_right:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 86
    sget v0, Lcom/mimikko/user/b$i;->invite_success_count:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpB:Landroid/widget/TextView;

    .line 87
    sget v0, Lcom/mimikko/user/b$i;->invitation_code_count:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpA:Landroid/widget/TextView;

    .line 88
    sget v0, Lcom/mimikko/user/b$i;->reward_header:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->iv_header_line:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpC:Landroid/view/View;

    .line 89
    sget v0, Lcom/mimikko/user/b$i;->invite_award_recyclerview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpx:Landroid/support/v7/widget/RecyclerView;

    .line 90
    sget v0, Lcom/mimikko/user/b$i;->creat_invite_code:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    return-void
.end method

.method public aca()V
    .locals 5

    .line 96
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dmG:Ldef/blo;

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpF:Ljava/util/List;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$5hEfmTo0U_ELaxkx5McixsR2Ads;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$5hEfmTo0U_ELaxkx5McixsR2Ads;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)V

    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    .line 102
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpF:Ljava/util/List;

    .line 103
    invoke-interface {v1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 104
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 106
    new-instance v0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    sget v2, Lcom/mimikko/user/b$l;->item_invite_exchange:I

    iget v3, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dlC:I

    invoke-direct {v0, p0, v2, v1, v3}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;-><init>(Landroid/content/Context;ILjava/util/List;I)V

    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpx:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 113
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 114
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/LinearLayoutManager;->setOrientation(I)V

    .line 116
    new-instance v2, Ldef/bly;

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/mimikko/user/b$h;->ui_divider:I

    invoke-direct {v2, v3, v1, v4}, Ldef/bly;-><init>(Landroid/content/Context;II)V

    .line 120
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpx:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 122
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpx:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 124
    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$f;->bg_disable:I

    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/v4/content/res/ResourcesCompat;->getColor(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpz:I

    .line 126
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dmG:Ldef/blo;

    const/4 v1, 0x0

    const/16 v2, 0x3e8

    invoke-interface {v0, v1, v2}, Ldef/blo;->cf(II)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpK:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    .line 127
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dmG:Ldef/blo;

    const-string v1, "Normal"

    invoke-interface {v0, v1}, Ldef/blo;->ls(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpJ:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$Ts__u4lzV6VyrtgqZ3JXgAu96wA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$Ts__u4lzV6VyrtgqZ3JXgAu96wA;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 141
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpH:Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$LJ7-6S16ocoxFKtHC793AFkSJio;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$LJ7-6S16ocoxFKtHC793AFkSJio;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->aAB()Lcom/mimikko/user/function/invite/b;

    move-result-object v0

    return-object v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 67
    sget v0, Lcom/mimikko/user/b$l;->activity_invite_friends:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 72
    iput p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->skinThemeColor:I

    .line 73
    iget-object p3, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpA:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 74
    iget-object p3, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpB:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 75
    iget-object p3, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpC:Landroid/view/View;

    invoke-virtual {p3, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 77
    iget-object p3, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setNormalBackgroundColor(I)V

    .line 78
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->dpD:Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setPressedBackgroundColor(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    .line 395
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    const/4 v0, 0x0

    .line 396
    iput-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 398
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
