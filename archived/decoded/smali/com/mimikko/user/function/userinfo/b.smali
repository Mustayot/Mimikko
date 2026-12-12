.class public Lcom/mimikko/user/function/userinfo/b;
.super Ldef/big;
.source "UserInfoPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/userinfo/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/userinfo/a$a;",
        ">;",
        "Lcom/mimikko/user/function/userinfo/a$b;"
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private dmn:Ldef/blo;

.field private duA:Ljava/lang/String;

.field private duB:Ljava/lang/String;

.field private duC:Ljava/lang/String;

.field private duD:Lcom/mimikko/user/beans/UserInformation;

.field private duE:Z

.field private duF:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;>;"
        }
    .end annotation
.end field

.field private duG:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ldef/big;-><init>()V

    const-string v0, "UserInfoPresenter"

    .line 38
    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/mimikko/user/function/userinfo/b;->duE:Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/userinfo/b;Lcom/mimikko/user/beans/UserInformation;)Lcom/mimikko/user/beans/UserInformation;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/user/function/userinfo/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/userinfo/b;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/mimikko/user/function/userinfo/b;->duE:Z

    return p1
.end method

.method private aAM()V
    .locals 2

    .line 184
    new-instance v0, Lcom/mimikko/user/function/userinfo/b$1;

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/userinfo/b$1;-><init>(Lcom/mimikko/user/function/userinfo/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duF:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private aCw()V
    .locals 2

    .line 218
    new-instance v0, Lcom/mimikko/user/function/userinfo/b$2;

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/userinfo/b$2;-><init>(Lcom/mimikko/user/function/userinfo/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duG:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private acl()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->dmn:Ldef/blo;

    .line 89
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/b;->aAM()V

    .line 90
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/b;->aCw()V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/userinfo/b;Lcom/mimikko/user/beans/UserInformation;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/b;->d(Lcom/mimikko/user/beans/UserInformation;)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/userinfo/b;)Lcom/mimikko/user/beans/UserInformation;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    return-object p0
.end method

.method private c(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 1

    .line 241
    new-instance v0, Lcom/mimikko/common/network/a$b;

    invoke-direct {v0, p1}, Lcom/mimikko/common/network/a$b;-><init>(Lcom/mimikko/common/network/d;)V

    .line 242
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->dmn:Ldef/blo;

    invoke-virtual {v0}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/blo;->g(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duG:Lcom/mimikko/common/network/c;

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/userinfo/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private d(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getSex()I

    move-result v1

    invoke-static {v0, v1}, Ldef/blw;->R(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duA:Ljava/lang/String;

    .line 247
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getIdentity()I

    move-result v1

    invoke-static {v0, v1}, Ldef/blw;->S(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duB:Ljava/lang/String;

    .line 248
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/userinfo/b;->lj(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duC:Ljava/lang/String;

    .line 250
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getUIName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->fC(Ljava/lang/String;)V

    .line 251
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->duB:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->lf(Ljava/lang/String;)V

    .line 252
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->duC:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->setBirthDay(Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getCreationTime()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimikko/user/function/userinfo/b;->lj(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->ld(Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getTitleList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->bG(Ljava/util/List;)V

    .line 256
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->duA:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->le(Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->setLocation(Ljava/lang/String;)V

    .line 258
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getSignature()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/userinfo/a$a;->lg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic e(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private lj(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 264
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    .line 265
    invoke-static {p1, v0}, Ldef/bgs;->ac(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p1

    .line 269
    :cond_0
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    const-string v0, "yyyy-MM-dd"

    invoke-static {p1, v0}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method


# virtual methods
.method public a(Lcom/mimikko/user/function/userinfo/a$a;)V
    .locals 0

    .line 54
    invoke-super {p0, p1}, Ldef/big;->a(Ldef/bij;)V

    .line 55
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic a(Ldef/bij;)V
    .locals 0

    .line 36
    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/userinfo/b;->a(Lcom/mimikko/user/function/userinfo/a$a;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 132
    invoke-virtual/range {p0 .. p6}, Lcom/mimikko/user/function/userinfo/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "UserInfoPresenter"

    .line 133
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " user info is modify "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    .line 135
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/userinfo/a$a;->onFinish()V

    return-void

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/userinfo/a$a;->ach()V

    .line 139
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    if-eqz v0, :cond_1

    .line 140
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/UserInformation;->setUIName(Ljava/lang/String;)V

    .line 141
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Ldef/blw;->aq(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/user/beans/UserInformation;->setSex(I)V

    .line 142
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/beans/UserInformation;->setRegion(Ljava/lang/String;)V

    .line 143
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {p2}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p4}, Ldef/blw;->ar(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/user/beans/UserInformation;->setIdentity(I)V

    .line 144
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {p1, p5}, Lcom/mimikko/user/beans/UserInformation;->setBirthday(Ljava/lang/String;)V

    .line 145
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {p1, p6}, Lcom/mimikko/user/beans/UserInformation;->setSignature(Ljava/lang/String;)V

    .line 146
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/b;->c(Lcom/mimikko/user/beans/UserInformation;)V

    :cond_1
    return-void
.end method

.method public aCt()V
    .locals 3

    .line 66
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/b;->acl()V

    .line 68
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bma;->hn(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    .line 70
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->getUserName()Ljava/lang/String;

    move-result-object v0

    .line 74
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/userinfo/a$a;->onFinish()V

    return-void

    .line 78
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v1, v0}, Lcom/mimikko/user/beans/UserInformation;->setUserId(Ljava/lang/String;)V

    .line 82
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/userinfo/b;->d(Lcom/mimikko/user/beans/UserInformation;)V

    const-string v0, "UserInfoPresenter"

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestInitData mUserInformation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UserInformation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->dmn:Ldef/blo;

    invoke-interface {v0}, Ldef/blo;->aCD()Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->duF:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public aCu()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duA:Ljava/lang/String;

    return-object v0
.end method

.method public aCv()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duB:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/userinfo/b;->a(Lcom/mimikko/user/function/userinfo/a$a;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->getUIName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    .line 170
    invoke-interface {p1}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Ldef/blw;->aq(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserInformation;->getSex()I

    move-result p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    .line 171
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getRegion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    .line 172
    invoke-interface {p1}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p4}, Ldef/blw;->ar(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserInformation;->getIdentity()I

    move-result p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    .line 173
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/b;->lj(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duD:Lcom/mimikko/user/beans/UserInformation;

    .line 174
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getSignature()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/mimikko/user/function/userinfo/b;->duE:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public ef(Z)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30006
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 100
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 101
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getExtraInfo()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getExtraInfo()Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    .line 103
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getTitleList()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/userinfo/a$a;->bG(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public g(Ljava/util/Date;)V
    .locals 1

    const-string v0, "yyyy-MM-dd"

    .line 126
    invoke-static {p1, v0}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duC:Ljava/lang/String;

    .line 127
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duC:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/userinfo/a$a;->setBirthDay(Ljava/lang/String;)V

    return-void
.end method

.method public getBirthday()Ljava/lang/String;
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duC:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/util/Map$Entry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Lcom/mimikko/common/bean/e;",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 109
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/userinfo/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/common/bean/e;

    invoke-virtual {v2}, Lcom/mimikko/common/bean/e;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public lh(Ljava/lang/String;)V
    .locals 1

    .line 114
    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duA:Ljava/lang/String;

    .line 115
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duA:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/userinfo/a$a;->le(Ljava/lang/String;)V

    return-void
.end method

.method public li(Ljava/lang/String;)V
    .locals 1

    .line 120
    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->duB:Ljava/lang/String;

    .line 121
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b;->duB:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/userinfo/a$a;->lf(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 60
    invoke-super {p0}, Ldef/big;->onDestroy()V

    .line 61
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method
