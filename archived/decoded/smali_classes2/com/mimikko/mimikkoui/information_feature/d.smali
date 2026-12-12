.class public final Lcom/mimikko/mimikkoui/information_feature/d;
.super Ljava/lang/Object;
.source "Util.kt"


# annotations
.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008J\u0010\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u0004H\u0002J\u0016\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008J\u0012\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u0004H\u0002J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000f\u001a\u00020\u00042\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013J&\u0010\u0014\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0004J\"\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0019\u001a\u00020\u000e2\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0002J\u0016\u0010\u001a\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u001c\u001a\u00020\u00112\u0006\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u0013R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/Util;",
        "",
        "()V",
        "TAG",
        "",
        "buildAmwayDetailUrl",
        "amwayId",
        "shared",
        "",
        "buildGamesDetailUrl",
        "id",
        "buildNewsDetailUrl",
        "newsId",
        "fromShareInfoJson",
        "Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;",
        "jsonShareInfo",
        "shareAmwayDetail",
        "",
        "context",
        "Landroid/content/Context;",
        "shareDailyShareDetail",
        "url",
        "title",
        "coverImage",
        "shareDetailPage",
        "remoteShareInfo",
        "shareGamesDetail",
        "shareInfo",
        "shareNewsDetail",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "InformationUtils"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final chQ:Lcom/mimikko/mimikkoui/information_feature/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/d;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/information_feature/d;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Ljava/lang/String;Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;Landroid/content/Context;)V
    .locals 2

    .line 58
    new-instance v0, Lcom/mimikko/common/bean/ShareInfo;

    invoke-direct {v0}, Lcom/mimikko/common/bean/ShareInfo;-><init>()V

    .line 59
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/bean/ShareInfo;->setTitle(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/bean/ShareInfo;->setDescription(Ljava/lang/String;)V

    .line 61
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getPictureUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/mimikko/common/bean/ShareInfo;->ev(Ljava/lang/String;)V

    .line 62
    invoke-virtual {v0, p1}, Lcom/mimikko/common/bean/ShareInfo;->ew(Ljava/lang/String;)V

    const-string p1, "InformationUtils"

    .line 64
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shareDetailPage:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/share/main"

    .line 66
    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string p2, "shareInfo"

    .line 67
    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {p1, p2, v0}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p3}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private final ge(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;
    .locals 4

    .line 23
    :try_start_0
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    const-class v1, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "InformationUtils"

    .line 25
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fromShareInfoJson failure,  jsonShareInfo="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private final gf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJt:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "game/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public final c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p3, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverImage"

    invoke-static {p4, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    new-instance v0, Lcom/mimikko/common/bean/ShareInfo;

    invoke-direct {v0}, Lcom/mimikko/common/bean/ShareInfo;-><init>()V

    const-string v1, "   "

    .line 84
    invoke-virtual {v0, v1}, Lcom/mimikko/common/bean/ShareInfo;->setDescription(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v0, p2}, Lcom/mimikko/common/bean/ShareInfo;->ew(Ljava/lang/String;)V

    .line 86
    invoke-virtual {v0, p4}, Lcom/mimikko/common/bean/ShareInfo;->ev(Ljava/lang/String;)V

    .line 87
    invoke-virtual {v0, p3}, Lcom/mimikko/common/bean/ShareInfo;->setTitle(Ljava/lang/String;)V

    .line 88
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/share/main"

    .line 89
    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "shareInfo"

    .line 90
    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {p2, p3, v0}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public final c(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const-string v0, "jsonShareInfo"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/d;->ge(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 35
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getId()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/information_feature/d;->i(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-direct {p0, v0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/d;->a(Ljava/lang/String;Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;Landroid/content/Context;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "InformationUtils"

    const-string p2, "shareAmwayDetail jsonShareInfo is null"

    .line 36
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final d(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "jsonShareInfo"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/d;->ge(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 49
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getId()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/information_feature/d;->j(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 54
    invoke-direct {p0, v0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/d;->a(Ljava/lang/String;Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;Landroid/content/Context;)V

    return-void

    :cond_2
    :goto_0
    const-string p2, "InformationUtils"

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shareNewsDetail share failure remoteShareInfo is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final e(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "shareInfo"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/d;->ge(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 74
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getId()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->getId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/d;->gf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-direct {p0, v0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/d;->a(Ljava/lang/String;Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;Landroid/content/Context;)V

    return-void

    :cond_2
    :goto_0
    const-string p2, "InformationUtils"

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shareGamesDetail share failure remoteShareInfo is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final i(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "amwayId"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?dayRecommendId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&isShare="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final j(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "newsId"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?newsId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&isShare="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
