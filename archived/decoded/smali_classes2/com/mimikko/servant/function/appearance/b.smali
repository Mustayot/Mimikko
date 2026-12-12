.class public Lcom/mimikko/servant/function/appearance/b;
.super Ldef/big;
.source "AppearanceListPresenter.java"

# interfaces
.implements Lcom/mimikko/servant/function/appearance/a$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/appearance/b$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/servant/function/appearance/a$b;",
        ">;",
        "Lcom/mimikko/servant/function/appearance/a$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppearanceListPresenter"

.field public static final dfQ:Ljava/lang/String; = "args_key_appearance_list"

.field public static final dfR:Ljava/lang/String; = "args_key_appearance_"


# instance fields
.field private dfS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantAppearanceData;",
            ">;"
        }
    .end annotation
.end field

.field private dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

.field private dfU:Lcom/mimikko/servant/function/appearance/b$a;

.field private dfV:Ldef/bky;

.field private dfW:Lcom/mimikko/servant/utils/f;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Ldef/big;-><init>()V

    .line 46
    new-instance v0, Lcom/mimikko/servant/function/appearance/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/servant/function/appearance/b$a;-><init>(Lcom/mimikko/servant/function/appearance/b;Lcom/mimikko/servant/function/appearance/b$1;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfU:Lcom/mimikko/servant/function/appearance/b$a;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/appearance/b;Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearanceData;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/appearance/b;->jh(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/appearance/b;Lcom/mimikko/servant/beans/ServantAppearanceData;)Z
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/appearance/b;->c(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private c(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z
    .locals 4

    .line 143
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfW:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->toConvertServantAppearance()Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v1

    .line 143
    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result v0

    .line 145
    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_0

    const-string v0, "AppearanceListPresenter"

    .line 147
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verifyAppearance do not exist data "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 148
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setStatus(I)Z

    move-result p1

    return p1

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 152
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getHash()Ljava/lang/String;

    move-result-object v3

    .line 151
    invoke-static {v0, v2, v3}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x4

    .line 153
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setStatus(I)Z

    .line 155
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 156
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setStatus(I)Z

    move-result p1

    return p1

    :cond_2
    const/4 v0, 0x2

    .line 158
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setStatus(I)Z

    move-result p1

    return p1
.end method

.method static synthetic d(Lcom/mimikko/servant/function/appearance/b;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private jh(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearanceData;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 165
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic lambda$SUWJJpNg-6Gnt3QqMT84DMnV5XA(Lcom/mimikko/servant/function/appearance/b;Lcom/mimikko/servant/beans/ServantAppearanceData;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/appearance/b;->c(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/function/appearance/a$b;)V
    .locals 1

    .line 54
    invoke-super {p0, p1}, Ldef/big;->a(Ldef/bij;)V

    .line 55
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {p1}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bky;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bky;

    iput-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->dfV:Ldef/bky;

    .line 56
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->dfU:Lcom/mimikko/servant/function/appearance/b$a;

    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/function/appearance/b$a;->register(Landroid/content/Context;)V

    .line 57
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->dfW:Lcom/mimikko/servant/utils/f;

    return-void
.end method

.method public bridge synthetic a(Ldef/bij;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/appearance/b;->a(Lcom/mimikko/servant/function/appearance/a$b;)V

    return-void
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/appearance/b;->a(Lcom/mimikko/servant/function/appearance/a$b;)V

    return-void
.end method

.method public axu()V
    .locals 6

    .line 130
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b;->dfW:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getAppearanceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->onFinish()V

    return-void

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->toConvertServantAppearance()Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azi()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 136
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dressup"

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    .line 139
    :cond_1
    # PATCH v5: 保存时把选中的外观/颜色写回本地配置（服务器已死，原逻辑只发统计不保存）
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/servant/function/appearance/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/mimikko/servant/utils/f;->setAppearanceId(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/mimikko/servant/utils/f;->setAppearanceName(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_skip_color

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_skip_color

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/servant/beans/ServantColor;

    invoke-virtual {v4}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/mimikko/servant/utils/f;->setColorId(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/mimikko/servant/beans/ServantColor;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/mimikko/servant/utils/f;->setColorName(Ljava/lang/String;)V

    :cond_skip_color
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->onFinish()V

    return-void
.end method

.method public b(Lcom/mimikko/servant/beans/ServantAppearanceData;)V
    .locals 3

    # PATCH T5-A: model json missing -> bail out before Live2D rebuild
    invoke-static {p1}, Lcom/mimikko/servant/function/appearance/b;->ayB(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z

    move-result v0

    if-eqz v0, :t5_continue

    return-void

    :t5_continue
    .line 103
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/appearance/a$b;->ach()V

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfV:Ldef/bky;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bky;->jF(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/appearance/b$1;

    iget-object v2, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/appearance/a$b;

    .line 107
    invoke-interface {v2}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/mimikko/servant/function/appearance/b$1;-><init>(Lcom/mimikko/servant/function/appearance/b;Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearanceData;)V

    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    .line 125
    invoke-interface {p1}, Lcom/mimikko/servant/function/appearance/a$b;->agL()Ldef/bnu;

    move-result-object p1

    .line 106
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public m(Ljava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantAppearanceData;",
            ">;I)V"
        }
    .end annotation

    .line 83
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/servant/beans/ServantAppearanceData;

    if-nez p2, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->needDownload()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 88
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {p1, p2}, Lcom/mimikko/servant/function/appearance/a$b;->a(Lcom/mimikko/servant/beans/ServantAppearanceData;)V

    return-void

    .line 91
    :cond_1
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->isProcessing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getStatus()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 94
    :cond_2
    iput-object p2, p0, Lcom/mimikko/servant/function/appearance/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 95
    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object p2, Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;->INSTANCE:Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;

    .line 96
    invoke-virtual {p1, p2}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/function/appearance/-$$Lambda$b$SUWJJpNg-6Gnt3QqMT84DMnV5XA;

    invoke-direct {p2, p0}, Lcom/mimikko/servant/function/appearance/-$$Lambda$b$SUWJJpNg-6Gnt3QqMT84DMnV5XA;-><init>(Lcom/mimikko/servant/function/appearance/b;)V

    .line 97
    invoke-virtual {p1, p2}, Ldef/ib;->f(Ldef/ij;)V

    .line 98
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    iget-object p2, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    invoke-interface {p1, p2}, Lcom/mimikko/servant/function/appearance/a$b;->bn(Ljava/util/List;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfU:Lcom/mimikko/servant/function/appearance/b$a;

    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/function/appearance/b$a;->unregister(Landroid/content/Context;)V

    .line 63
    invoke-super {p0}, Ldef/big;->onDestroy()V

    return-void
.end method

.method public q(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "args_key_appearance_list"

    .line 69
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    const-string v0, "args_key_appearance_"

    .line 70
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/ServantAppearanceData;

    iput-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 71
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    if-nez p1, :cond_0

    const-string p1, "AppearanceListPresenter"

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onInitView none mAppearanceDataList= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 75
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;->INSTANCE:Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;

    .line 76
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/appearance/-$$Lambda$b$SUWJJpNg-6Gnt3QqMT84DMnV5XA;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/appearance/-$$Lambda$b$SUWJJpNg-6Gnt3QqMT84DMnV5XA;-><init>(Lcom/mimikko/servant/function/appearance/b;)V

    .line 77
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    .line 78
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b;->dfS:Ljava/util/List;

    invoke-interface {p1, v0}, Lcom/mimikko/servant/function/appearance/a$b;->bn(Ljava/util/List;)V

    return-void
.end method


.method private ayB(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z
    .locals 6

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :t5_no_color

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :t5_no_color

    const/4 v4, 0x0

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/beans/ServantColor;

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v2}, Lcom/mimikko/servant/utils/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :t5_check

    :t5_no_color
    invoke-static {v1, v3, v3}, Lcom/mimikko/servant/utils/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :t5_check
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
