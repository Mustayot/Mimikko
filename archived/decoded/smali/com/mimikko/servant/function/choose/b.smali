.class public Lcom/mimikko/servant/function/choose/b;
.super Ldef/big;
.source "ServantChoosePresenter.java"

# interfaces
.implements Lcom/mimikko/servant/function/choose/a$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/choose/b$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/servant/function/choose/a$a;",
        ">;",
        "Lcom/mimikko/servant/function/choose/a$b;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantChoosePresenter"

.field private static final dgc:Z = true

.field public static final dgd:I = 0x0

.field public static final dge:I = 0x1

.field public static final dgf:I = 0x3

.field public static final dgg:I = 0x4

.field public static final dgh:I = 0x5

.field public static final dgi:I = 0x6

.field public static final dgj:I = 0x7

.field public static final dgk:I = 0x8

.field public static final dgl:I = 0x9

.field public static final dgm:I = 0xa


# instance fields
.field private dfV:Ldef/bky;

.field private dgn:Lcom/mimikko/servant/function/choose/b$a;

.field private dgo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;"
        }
    .end annotation
.end field

.field private dgp:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/function/choose/a$a;)V
    .locals 2

    .line 81
    invoke-direct {p0, p1}, Ldef/big;-><init>(Ldef/bij;)V

    .line 71
    new-instance v0, Lcom/mimikko/servant/function/choose/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/servant/function/choose/b$a;-><init>(Lcom/mimikko/servant/function/choose/b;Lcom/mimikko/servant/function/choose/b$1;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgn:Lcom/mimikko/servant/function/choose/b$a;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    .line 82
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgn:Lcom/mimikko/servant/function/choose/b$a;

    invoke-interface {p1}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/function/choose/b$a;->register(Landroid/content/Context;)V

    .line 83
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 84
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {p1}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bky;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bky;

    iput-object p1, p0, Lcom/mimikko/servant/function/choose/b;->dfV:Ldef/bky;

    .line 85
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->requestPermission()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/choose/b;Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->jk(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/choose/b;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->bo(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/choose/b;Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->f(Lcom/mimikko/servant/beans/ServantItemModel;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/choose/b;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/function/choose/b;->ag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private ag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 181
    invoke-direct {p0, p2}, Lcom/mimikko/servant/function/choose/b;->jk(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    .line 183
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 185
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    .line 186
    invoke-direct {p0, p2}, Lcom/mimikko/servant/function/choose/b;->ji(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p2

    .line 187
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-static {v0, p1, v1, p2}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method private akl()V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->oo()V

    :cond_0
    return-void
.end method

.method private synthetic axz()V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    if-nez v0, :cond_0

    return-void

    .line 244
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/mimikko/common/utils/e;->k(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/servant/function/choose/b;)Ljava/util/List;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    return-object p0
.end method

.method private bo(Ljava/util/List;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;"
        }
    .end annotation

    .line 294
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->aze()Ljava/util/List;

    move-result-object v0

    .line 295
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v1

    .line 296
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/beans/ServantItemModel;

    .line 297
    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v4

    .line 298
    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result v4

    const-string v5, "ServantChoosePresenter"

    .line 299
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " appearanceExists"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    .line 301
    invoke-virtual {v3, v4}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_0

    .line 302
    :cond_0
    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-eqz v4, :cond_1

    const/4 v4, 0x0

    .line 303
    invoke-virtual {v3, v4}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_0

    :cond_1
    const/4 v4, 0x3

    .line 305
    invoke-virtual {v3, v4}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_0

    :cond_2
    return-object p1
.end method

.method static synthetic c(Lcom/mimikko/servant/function/choose/b;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private f(Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 3

    .line 211
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azs()V

    .line 216
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v1

    .line 217
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mimikko/servant/utils/g;->kj(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;

    move-result-object v2

    .line 216
    invoke-static {v0, v1, v2}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Ljava/lang/String;Lcom/mimikko/servant/beans/ServantLocalInfo;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 218
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u52a9\u624b\u66f4\u6362\u5931\u8d25..."

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v0, 0x3

    .line 219
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 220
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    return-void

    .line 224
    :cond_1
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->g(Lcom/mimikko/servant/beans/ServantItemModel;)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic g(Lcom/mimikko/servant/function/choose/b;)Ljava/lang/String;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->dgp:Ljava/lang/String;

    return-object p0
.end method

.method private g(Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 4

    .line 272
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/ServantItemModel;

    .line 273
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result v3

    if-ne v3, v2, :cond_0

    const/4 v2, 0x0

    .line 274
    invoke-virtual {v1, v2}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_0

    .line 277
    :cond_1
    invoke-virtual {p1, v2}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 278
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    return-void
.end method

.method static synthetic h(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private ji(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 192
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantFileAction;-><init>()V

    .line 193
    invoke-virtual {v0, p1}, Lcom/mimikko/servant/beans/ServantFileAction;->setServantId(Ljava/lang/String;)V

    const-string p1, "servant"

    .line 194
    invoke-virtual {v0, p1}, Lcom/mimikko/servant/beans/ServantFileAction;->setHandler(Ljava/lang/String;)V

    return-object v0
.end method

.method private jj(Ljava/lang/String;)V
    .locals 2

    .line 249
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/b;->dgp:Ljava/lang/String;

    .line 250
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dfV:Ldef/bky;

    invoke-interface {v0, p1}, Ldef/bky;->jC(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/choose/b$3;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/choose/b$3;-><init>(Lcom/mimikko/servant/function/choose/b;)V

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/choose/a$a;

    .line 267
    invoke-interface {v1}, Lcom/mimikko/servant/function/choose/a$a;->agL()Ldef/bnu;

    move-result-object v1

    .line 250
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private jk(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;
    .locals 4

    .line 282
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/beans/ServantItemModel;

    .line 286
    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_2
    return-object v1

    :cond_3
    :goto_0
    return-object v1
.end method

.method public static synthetic lambda$YojFjrbB94llbFU7tu8YMDBihQY(Lcom/mimikko/servant/function/choose/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->axz()V

    return-void
.end method

.method private requestPermission()V
    .locals 1

    .line 240
    new-instance v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$YojFjrbB94llbFU7tu8YMDBihQY;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/choose/-$$Lambda$b$YojFjrbB94llbFU7tu8YMDBihQY;-><init>(Lcom/mimikko/servant/function/choose/b;)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public axv()V
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dfV:Ldef/bky;

    invoke-interface {v0}, Ldef/bky;->ayp()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/choose/b$1;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/choose/b$1;-><init>(Lcom/mimikko/servant/function/choose/b;)V

    iget-object v2, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/choose/a$a;

    .line 111
    invoke-interface {v2}, Lcom/mimikko/servant/function/choose/a$a;->agL()Ldef/bnu;

    move-result-object v2

    .line 90
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    .line 112
    invoke-static {}, Lcom/mimikko/servant/utils/e;->ayU()Lcom/mimikko/servant/utils/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/e;->ayW()V

    return-void
.end method

.method public axy()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;"
        }
    .end annotation

    .line 229
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgo:Ljava/util/List;

    return-object v0
.end method

.method public c(Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 4

    .line 158
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->kj(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;

    move-result-object v1

    .line 160
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getAppearanceId()Ljava/lang/String;

    move-result-object v2

    .line 161
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getColorId()Ljava/lang/String;

    move-result-object v1

    .line 162
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v0, v2, v1}, Lcom/mimikko/servant/utils/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 164
    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 165
    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    const-string v1, "\u5207\u6362\u5931\u8d25, \u9ed8\u8ba4\u52a9\u624b\u670d\u88c5\u6587\u4ef6\u4e0d\u5b58\u5728..."

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/choose/a$a;->fB(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 167
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 168
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    return-void

    .line 172
    :cond_1
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->showDialog()V

    .line 174
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->jj(Ljava/lang/String;)V

    return-void
.end method

.method public d(Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0}, Lcom/mimikko/servant/function/choose/a$a;->showDialog()V

    .line 132
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgp:Ljava/lang/String;

    .line 133
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dfV:Ldef/bky;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bky;->jD(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/choose/b$2;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/choose/b$2;-><init>(Lcom/mimikko/servant/function/choose/b;Lcom/mimikko/servant/beans/ServantItemModel;)V

    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/choose/a$a;

    .line 152
    invoke-interface {p1}, Lcom/mimikko/servant/function/choose/a$a;->agL()Ldef/bnu;

    move-result-object p1

    .line 133
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public e(Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 4

    .line 117
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getResource()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->jI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ServantChoosePresenter"

    .line 118
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " unzipServant zipPath : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 125
    iget-object v2, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v2}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    .line 126
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->ji(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p1

    .line 125
    invoke-static {v2, v0, v1, v3, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void

    .line 120
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/choose/b;->d(Lcom/mimikko/servant/beans/ServantItemModel;)V

    return-void
.end method

.method public jl(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30024
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 313
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->jk(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 315
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 316
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    :cond_0
    return-void
.end method

.method public jm(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30025
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 322
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->jk(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p1

    if-eqz p1, :cond_0

    const/16 v0, 0x9

    .line 324
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 325
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    :cond_0
    return-void
.end method

.method public jn(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30026
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 331
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b;->jk(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p1

    if-eqz p1, :cond_0

    const/16 v0, 0xa

    .line 333
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 334
    invoke-direct {p0}, Lcom/mimikko/servant/function/choose/b;->akl()V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 234
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 235
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b;->dgn:Lcom/mimikko/servant/function/choose/b$a;

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v1}, Lcom/mimikko/servant/function/choose/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/function/choose/b$a;->unregister(Landroid/content/Context;)V

    .line 236
    invoke-super {p0}, Ldef/big;->onDestroy()V

    return-void
.end method
