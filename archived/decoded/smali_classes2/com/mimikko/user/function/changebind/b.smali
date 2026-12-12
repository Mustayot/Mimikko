.class public Lcom/mimikko/user/function/changebind/b;
.super Ldef/big;
.source "ChangeBindPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/changebind/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/changebind/a$b;",
        ">;",
        "Lcom/mimikko/user/function/changebind/a$a;"
    }
.end annotation


# instance fields
.field dmG:Ldef/blo;

.field private dmH:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private dmZ:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ldef/big;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/changebind/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/changebind/b;Ljava/lang/String;Lcom/mimikko/user/beans/models/UserEntity;)Z
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/changebind/b;->a(Ljava/lang/String;Lcom/mimikko/user/beans/models/UserEntity;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/String;Lcom/mimikko/user/beans/models/UserEntity;)Z
    .locals 1

    .line 154
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p2}, Lcom/mimikko/user/beans/models/UserEntity;->getPhonenum()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bma;->lG(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 156
    :cond_0
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 157
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p2}, Lcom/mimikko/user/beans/models/UserEntity;->getEmail()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bma;->lF(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private acl()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/b;->dmG:Ldef/blo;

    .line 82
    invoke-direct {p0}, Lcom/mimikko/user/function/changebind/b;->azL()V

    .line 84
    invoke-direct {p0}, Lcom/mimikko/user/function/changebind/b;->azK()V

    return-void
.end method

.method private azK()V
    .locals 2

    .line 90
    new-instance v0, Lcom/mimikko/user/function/changebind/b$1;

    iget-object v1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/changebind/b$1;-><init>(Lcom/mimikko/user/function/changebind/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/b;->dmZ:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private azL()V
    .locals 2

    .line 127
    new-instance v0, Lcom/mimikko/user/function/changebind/b$2;

    iget-object v1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/changebind/b$2;-><init>(Lcom/mimikko/user/function/changebind/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/changebind/b;->dmH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/changebind/b;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->type:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic k(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic l(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic m(Lcom/mimikko/user/function/changebind/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic n(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic o(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic p(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic q(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic r(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic s(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic t(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic u(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    return-object p0
.end method


# virtual methods
.method public c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 61
    invoke-static {p2}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p3}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p4}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 67
    :cond_0
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->dmG:Ldef/blo;

    invoke-interface {p1, p3, p2, p4}, Ldef/blo;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->dmZ:Lcom/mimikko/common/network/c;

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_0

    .line 72
    :cond_1
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 75
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->dmG:Ldef/blo;

    invoke-interface {p1, p3, p2, p4}, Ldef/blo;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->dmZ:Lcom/mimikko/common/network/c;

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :cond_2
    :goto_0
    return-void

    .line 62
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {p2, p3}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 33
    invoke-static {p2}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {p3}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 37
    :cond_0
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 38
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_info_same:I

    invoke-static {p2, p3}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 41
    :cond_1
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 43
    invoke-static {p2}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {p3}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 47
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->dmG:Ldef/blo;

    invoke-interface {p1, p3}, Ldef/blo;->ln(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_2

    .line 44
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_phone:I

    invoke-static {p2, p3}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 49
    :cond_4
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 51
    invoke-static {p2}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {p3}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 55
    :cond_5
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->dmG:Ldef/blo;

    invoke-interface {p1, p3}, Ldef/blo;->lr(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    goto :goto_2

    .line 52
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {p2, p3}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    return-void

    :cond_7
    :goto_2
    return-void

    .line 34
    :cond_8
    :goto_3
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/changebind/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {p2, p3}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public kp(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/mimikko/user/function/changebind/b;->type:Ljava/lang/String;

    .line 27
    invoke-direct {p0}, Lcom/mimikko/user/function/changebind/b;->acl()V

    return-void
.end method
