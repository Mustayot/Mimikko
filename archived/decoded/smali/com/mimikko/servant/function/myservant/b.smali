.class public Lcom/mimikko/servant/function/myservant/b;
.super Ldef/big;
.source "MyServantPresenter.java"

# interfaces
.implements Lcom/mimikko/servant/function/myservant/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/servant/function/myservant/a$b;",
        ">;",
        "Lcom/mimikko/servant/function/myservant/a$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MyServantPresenter"

.field private static final dhp:Z = true

.field private static final dhq:Z = true


# instance fields
.field private dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

.field private dfV:Ldef/bky;

.field private dhA:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dhB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$NickName;",
            ">;"
        }
    .end annotation
.end field

.field private dhC:Lcom/mimikko/servant/beans/RewardInfo;

.field private dhD:Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;

.field private dhr:Lcom/mimikko/servant/utils/f;

.field private dhs:Lcom/mimikko/servant/models/ServantEntity;

.field private dht:Z

.field private dhu:Z

.field private dhv:I

.field private dhw:Z

.field private dhx:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/servant/beans/ServantAppearanceData;",
            ">;"
        }
    .end annotation
.end field

.field private dhy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/VoicePackageInfo;",
            ">;"
        }
    .end annotation
.end field

.field private dhz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/common/config/enums/Language;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Ldef/big;-><init>()V

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    .line 73
    iput-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhu:Z

    const/4 v1, 0x1

    .line 74
    iput v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    .line 75
    iput-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhw:Z

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    .line 82
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    .line 894
    new-instance v0, Lcom/mimikko/servant/function/myservant/b$8;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/myservant/b$8;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhD:Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;

    .line 88
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/common/config/enums/Language;Lcom/mimikko/common/config/enums/Language;)I
    .locals 0

    .line 697
    invoke-static {p0}, Lcom/mimikko/common/config/enums/Language;->indexOf(Lcom/mimikko/common/config/enums/Language;)I

    move-result p0

    invoke-static {p1}, Lcom/mimikko/common/config/enums/Language;->indexOf(Lcom/mimikko/common/config/enums/Language;)I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private a(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;
    .locals 1
    .param p1    # Lcom/mimikko/servant/beans/ServantAppearance;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_0

    .line 886
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {p1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object p1

    .line 888
    :cond_0
    new-instance v0, Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-direct {v0, p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;-><init>(Lcom/mimikko/servant/beans/ServantAppearance;)V

    return-object v0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/servant/beans/VoicePackageInfo;
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/myservant/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;
    .locals 2

    .line 551
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;

    invoke-direct {v1, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;-><init>(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)V

    invoke-static {v0, v1}, Ldef/bgz;->a(Ljava/lang/Iterable;Ldef/bgz$a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/VoicePackageInfo;

    if-nez v0, :cond_0

    .line 556
    new-instance v0, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-direct {v0, p1, p2, p3}, Lcom/mimikko/servant/beans/VoicePackageInfo;-><init>(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)V

    .line 557
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setLevelDisplayName(Ljava/lang/String;)V

    const-string p1, "\u9ed8\u8ba4\u79f0\u547c"

    .line 558
    invoke-virtual {v0, p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setNickName(Ljava/lang/String;)V

    .line 559
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 562
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevelDisplayName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 563
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setLevelDisplayName(Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method private static synthetic a(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;
    .locals 0

    .line 690
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProductData;->getVoicePackage()Lcom/mimikko/servant/beans/ServantVoicePackage;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantVoicePackage;->getLanguage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/function/myservant/b;->ai(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic a(Lcom/mimikko/common/config/enums/Language;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayh()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/RewardInfo;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->b(Lcom/mimikko/servant/beans/RewardInfo;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->h(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Ljava/util/List;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->bu(Ljava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/myservant/b;Z)Z
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhw:Z

    return p1
.end method

.method private static synthetic a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z
    .locals 0

    .line 552
    invoke-virtual {p4}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 553
    invoke-virtual {p4}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result p0

    if-ne p0, p1, :cond_0

    .line 554
    invoke-virtual {p4}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic a(Ljava/lang/String;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z
    .locals 0

    .line 462
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private static synthetic a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z
    .locals 0

    .line 571
    invoke-virtual {p5}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 572
    invoke-virtual {p5}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickNameId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 573
    invoke-virtual {p5}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 574
    invoke-virtual {p5}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private ai(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 876
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/RewardInfo$NickName;

    .line 877
    iget-object v2, v1, Lcom/mimikko/servant/beans/RewardInfo$NickName;->name:Ljava/lang/String;

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/mimikko/servant/beans/RewardInfo$NickName;->language:Ljava/lang/String;

    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 878
    iget-object p1, v1, Lcom/mimikko/servant/beans/RewardInfo$NickName;->id:Ljava/lang/String;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private ayc()Z
    .locals 4

    .line 471
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhs:Lcom/mimikko/servant/models/ServantEntity;

    .line 472
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhs:Lcom/mimikko/servant/models/ServantEntity;

    .line 473
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->getServantName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/mimikko/servant/function/myservant/a$b;->k(Ljava/lang/String;Z)V

    .line 475
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-static {}, Lcom/mimikko/servant/utils/g;->azq()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mimikko/servant/function/myservant/a$b;->jr(Ljava/lang/String;)V

    .line 476
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 477
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 478
    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->getAppearanceId()Ljava/lang/String;

    move-result-object v2

    .line 477
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 479
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayi()V

    .line 482
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayd()V

    .line 484
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayf()V

    if-eqz v0, :cond_3

    .line 485
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhs:Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private ayd()V
    .locals 5

    .line 504
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getAppearanceName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0, v1, v2}, Lcom/mimikko/servant/function/myservant/a$b;->l(Ljava/lang/String;Z)V

    .line 506
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getColorName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 507
    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 508
    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v4, :cond_1

    const/4 v3, 0x1

    .line 506
    :cond_1
    invoke-interface {v0, v1, v3}, Lcom/mimikko/servant/function/myservant/a$b;->m(Ljava/lang/String;Z)V

    return-void
.end method

.method private aye()V
    .locals 8

    .line 515
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v0

    .line 516
    iget v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 517
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 518
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "MyServantPresenter"

    const-string v4, " refreshServantLevel level description is empty "

    .line 519
    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    :cond_0
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 522
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "MyServantPresenter"

    const-string v5, " refreshServantLevel maxLevel description is empty "

    .line 523
    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    :cond_1
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    if-ne v0, v1, :cond_4

    .line 527
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    if-eqz v4, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Lv "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-object v0, v2

    :goto_1
    invoke-interface {v1, v0}, Lcom/mimikko/servant/function/myservant/a$b;->jt(Ljava/lang/String;)V

    goto :goto_3

    .line 529
    :cond_4
    iget-object v7, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v7, Lcom/mimikko/servant/function/myservant/a$b;

    if-eqz v4, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Lv "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u2014\u2014>>  Lv "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2014\u2014>> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-interface {v7, v0}, Lcom/mimikko/servant/function/myservant/a$b;->jt(Ljava/lang/String;)V

    .line 531
    :goto_3
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v6, :cond_6

    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-boolean v1, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    if-eqz v1, :cond_6

    const/4 v5, 0x1

    :cond_6
    invoke-interface {v0, v2, v5}, Lcom/mimikko/servant/function/myservant/a$b;->p(Ljava/lang/String;Z)V

    return-void
.end method

.method private ayf()V
    .locals 3

    .line 535
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0, v1, v2}, Lcom/mimikko/servant/function/myservant/a$b;->n(Ljava/lang/String;Z)V

    return-void
.end method

.method private ayg()V
    .locals 4

    .line 539
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    .line 540
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 539
    :goto_0
    invoke-interface {v0, v1, v3}, Lcom/mimikko/servant/function/myservant/a$b;->o(Ljava/lang/String;Z)V

    return-void
.end method

.method private ayh()V
    .locals 3

    .line 638
    iget v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 639
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v0

    .line 640
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v1

    if-nez v1, :cond_0

    .line 641
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    goto :goto_0

    .line 643
    :cond_0
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->j(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    :goto_0
    return-void
.end method

.method private ayi()V
    .locals 2

    .line 705
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-static {v0}, Ldef/ib;->d(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$jrLsk_qjIH7qC-rwkhp9GxjNDzs;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$jrLsk_qjIH7qC-rwkhp9GxjNDzs;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    .line 706
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 707
    invoke-virtual {v0}, Ldef/ib;->vc()Ldef/ib;

    move-result-object v0

    .line 708
    invoke-virtual {v0}, Ldef/ib;->vi()Ldef/hv;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$XJ1duV3rVDopPzgxJqc_qQy2rHE;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$XJ1duV3rVDopPzgxJqc_qQy2rHE;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    .line 709
    invoke-virtual {v0, v1}, Ldef/hv;->d(Ldef/ij;)Ldef/hv;

    # PATCH v5: dfT 匹配不到时用第一套兜底，保证颜色/换装入口可用
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    if-nez v0, :cond_patch_no_fallback

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_patch_no_fallback

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ServantAppearanceData;

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    :cond_patch_no_fallback
    .line 710
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayd()V

    return-void
.end method

.method private ayj()V
    .locals 5

    const/4 v0, 0x0

    .line 714
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 717
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 718
    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_2

    const-string v1, "MyServantPresenter"

    const-string v2, " in filterAppearanceList has not default skin, add it"

    .line 724
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 725
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v1, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const-string v1, "file:///android_asset/previews/formula.png"

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setCover(Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayA()V

    return-void
.end method

.method private ayA()V
    .locals 7

    const-string v0, "[{\"ServantAppearanceId\":\"11e7a54f-a7bd-456c-b836-830214fe6284\",\"AppearanceName\":\"梦梦奈-睡衣-默认\",\"AppearanceDisplayName\":\"睡衣\",\"CommodityImageUrl\":\"file:///android_asset/previews/sleep.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"c1e951a4-4078-4f54-acf9-fe46b3bad754\",\"ColourName\":\"梦梦奈-睡衣-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"194006cf-eb2c-47a7-9d62-6510720a7032\",\"AppearanceName\":\"梦梦奈-秋装-默认\",\"AppearanceDisplayName\":\"秋装\",\"CommodityImageUrl\":\"file:///android_asset/previews/autumn.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"0459731a-b915-43b2-b0a8-b62d15a7c0ac\",\"ColourName\":\"梦梦奈-秋装-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"54f5b9c1-f647-455a-b5ec-0d0244e026b5\",\"AppearanceName\":\"梦梦奈-春装-默认\",\"AppearanceDisplayName\":\"春装\",\"CommodityImageUrl\":\"file:///android_asset/previews/spring.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"b1383d24-6c9a-4ee6-9aa6-efe894cf52df\",\"ColourName\":\"梦梦奈-春装-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"62c85328-5a21-4c7c-b1cb-197c05c356bd\",\"AppearanceName\":\"梦梦奈-女仆装-默认\",\"AppearanceDisplayName\":\"女仆装\",\"CommodityImageUrl\":\"file:///android_asset/previews/maid.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"768d0a8c-895a-4c58-8ac7-a2f70fc89c5a\",\"ColourName\":\"梦梦奈-女仆装-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"6314e5a9-acec-4ccd-bf01-18e65bd15047\",\"AppearanceName\":\"梦梦奈-花嫁-默认\",\"AppearanceDisplayName\":\"花嫁\",\"CommodityImageUrl\":\"file:///android_asset/previews/bride.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"f97ae3b6-0eff-48bc-af05-061a16f579c3\",\"ColourName\":\"梦梦奈-花嫁-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"6396a7ca-6d5c-4c33-b2b9-5dba2e53a60b\",\"AppearanceName\":\"梦梦奈-夏装-默认\",\"AppearanceDisplayName\":\"夏装\",\"CommodityImageUrl\":\"file:///android_asset/previews/summer.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"78982d4f-ff5c-4feb-b02b-d4897c31eced\",\"ColourName\":\"梦梦奈-夏装-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"a2568a46-d082-45cc-8d5a-d885e0fb44e4\",\"AppearanceName\":\"梦梦奈-偶像-默认\",\"AppearanceDisplayName\":\"偶像\",\"CommodityImageUrl\":\"file:///android_asset/previews/idol.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"fd66dda7-38b4-4708-8eb7-fa202b62012b\",\"ColourName\":\"梦梦奈-偶像-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]},{\"ServantAppearanceId\":\"e8f7fa69-10c3-4414-9222-efa1aebb96c4\",\"AppearanceName\":\"梦梦奈-冬装-默认\",\"AppearanceDisplayName\":\"冬装\",\"CommodityImageUrl\":\"file:///android_asset/previews/winter.png\",\"ColourList\":[{\"ServantAppearanceColourId\":\"1b6569af-779f-4365-b8a8-06c04bc8c75c\",\"ColourName\":\"梦梦奈-冬装-默认\",\"DisplayName\":\"默认\",\"ColourValue\":\"#ff80aa\"}]}]"

    const-class v1, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-static {v0, v1}, Lcom/mimikko/common/utils/g;->k(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_end

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :loop_start
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_end

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-direct {p0, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object v3

    if-eqz v3, :loop_start

    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :loop_start

    :cond_end
    return-void
.end method

.method private ayk()V
    .locals 3

    .line 738
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bky;->jy(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$4;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/b$4;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    .line 753
    invoke-interface {v2}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 738
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private ayl()V
    .locals 5

    .line 757
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 758
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v3

    const/4 v4, 0x2

    .line 757
    invoke-interface {v0, v1, v2, v3, v4}, Ldef/bky;->b(Ljava/lang/String;Ljava/lang/String;II)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$5;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/b$5;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    .line 787
    invoke-interface {v2}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 757
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;
    .locals 0

    .line 676
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object p1

    return-object p1
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/servant/beans/VoicePackageInfo;
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;

    invoke-direct {v1, p2, p1, p4, p3}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Ldef/bgz;->a(Ljava/lang/Iterable;Ldef/bgz$a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/VoicePackageInfo;

    if-nez v0, :cond_0

    .line 576
    new-instance v0, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-static {p4}, Lcom/mimikko/common/config/enums/Language;->from(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;

    move-result-object p4

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mimikko/servant/beans/VoicePackageInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/common/config/enums/Language;)V

    .line 577
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object v0
.end method

.method static synthetic b(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private b(Lcom/mimikko/servant/beans/RewardInfo;)V
    .locals 3

    .line 489
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhC:Lcom/mimikko/servant/beans/RewardInfo;

    .line 490
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhC:Lcom/mimikko/servant/beans/RewardInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/RewardInfo;->getLevelInfo()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->bs(Ljava/util/List;)V

    .line 491
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhC:Lcom/mimikko/servant/beans/RewardInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/RewardInfo;->getNickNames()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->bt(Ljava/util/List;)V

    .line 492
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v0

    .line 493
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getLevel()I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    .line 494
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getLove()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getMaxlove()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/mimikko/servant/function/myservant/a$b;->bZ(II)V

    .line 495
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getEnergy()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getMaxEnergy()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/mimikko/servant/function/myservant/a$b;->ca(II)V

    .line 496
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->aye()V

    .line 497
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayg()V

    .line 498
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getLevelInfo()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {v0, p1}, Lcom/mimikko/servant/function/myservant/a$b;->fd(Z)V

    .line 499
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-interface {p1, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fe(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/servant/function/myservant/b;Ljava/util/List;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->bv(Ljava/util/List;)V

    return-void
.end method

.method private static synthetic b(Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 689
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProductData;->getVoicePackage()Lcom/mimikko/servant/beans/ServantVoicePackage;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private bs(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$Level;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 651
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 652
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/RewardInfo$Level;

    .line 653
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    iget v2, v0, Lcom/mimikko/servant/beans/RewardInfo$Level;->level:I

    iget-object v0, v0, Lcom/mimikko/servant/beans/RewardInfo$Level;->description:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string p1, "MyServantPresenter"

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " filterLevel mLevels is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private bt(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/RewardInfo$NickName;",
            ">;)V"
        }
    .end annotation

    .line 659
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 660
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    new-instance v1, Lcom/mimikko/servant/beans/RewardInfo$NickName;

    const-string v2, "\u9ed8\u8ba4\u79f0\u547c"

    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 661
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/mimikko/servant/beans/RewardInfo$NickName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p1, :cond_0

    .line 663
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    const-string p1, "MyServantPresenter"

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " filterNicknams mNicknameList is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private bu(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantProductData;",
            ">;)V"
        }
    .end annotation

    .line 670
    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;

    .line 671
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;

    .line 672
    invoke-virtual {p1, v0}, Ldef/ib;->o(Ldef/is;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$6xyJfJ7T5zrgUDfLZhVS5WCIvMg;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$6xyJfJ7T5zrgUDfLZhVS5WCIvMg;

    .line 673
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$UqCxpdn67dbbwE5Grx4d6HLs0yE;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$UqCxpdn67dbbwE5Grx4d6HLs0yE;

    .line 674
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;

    .line 675
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$tZwBjGJjLuERenUhosrWB2My0fw;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$tZwBjGJjLuERenUhosrWB2My0fw;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    .line 676
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    .line 677
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    .line 679
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 680
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 681
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayj()V

    const-string p1, "MyServantPresenter"

    .line 682
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " filterAppearanceList mAppearancesList Size : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mData "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private bv(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantProductData;",
            ">;)V"
        }
    .end annotation

    .line 688
    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$GPN3vkhKCBCN03Ya8CHju6jqd80;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$GPN3vkhKCBCN03Ya8CHju6jqd80;

    .line 689
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$MocQsMMM7SJ1pvjxynIpXgF7Ntw;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$MocQsMMM7SJ1pvjxynIpXgF7Ntw;

    .line 690
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    .line 691
    invoke-virtual {p1}, Ldef/ib;->vc()Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$KE9LIcXh6Fn36WzyTJF-5f9rp3k;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$KE9LIcXh6Fn36WzyTJF-5f9rp3k;

    .line 692
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$fYacLkt7HErYPPq6Te9U8_XkE8U;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$fYacLkt7HErYPPq6Te9U8_XkE8U;

    .line 693
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 694
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    .line 695
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 696
    sget-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 699
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 700
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-string p1, "MyServantPresenter"

    .line 701
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " filterLanguageList ... mLanguages : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private static synthetic c(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;
    .locals 0

    .line 672
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProductData;->getAppearance()Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->l(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method private static synthetic c(Lcom/mimikko/servant/beans/ServantAppearance;)Z
    .locals 1

    .line 675
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic d(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic d(Lcom/mimikko/servant/beans/ServantAppearanceData;)V
    .locals 0

    .line 709
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    return-void
.end method

.method private static synthetic d(Lcom/mimikko/servant/beans/ServantAppearance;)Z
    .locals 0

    .line 674
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantAppearance;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic d(Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    .line 671
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProductData;->getAppearance()Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic e(Lcom/mimikko/servant/function/myservant/b;)Lcom/mimikko/servant/utils/f;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    return-object p0
.end method

.method private synthetic e(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z
    .locals 1

    .line 706
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getAppearanceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method static synthetic f(Lcom/mimikko/servant/function/myservant/b;)Ljava/lang/String;
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->getServantName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private getServantName()Ljava/lang/String;
    .locals 1

    .line 731
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic h(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private h(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 1

    .line 545
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->i(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 546
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->j(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 547
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/servant/function/myservant/a$b;->c(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method static synthetic i(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private i(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 6
    .param p1    # Lcom/mimikko/servant/beans/VoicePackageInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 583
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 584
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {p1, v1}, Lcom/mimikko/servant/function/myservant/a$b;->ju(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "MyServantPresenter"

    .line 587
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " checkNowVoickPackageStatus ... vpk "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 588
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result v0

    .line 589
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    .line 590
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v3

    if-ne v0, v3, :cond_2

    .line 591
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 592
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 594
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v3

    if-eqz v3, :cond_1

    const/4 p1, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x2

    packed-switch v3, :pswitch_data_0

    const-string v1, ""

    goto :goto_0

    .line 607
    :pswitch_0
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v3, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v3}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v5, Lcom/mimikko/servant/b$n;->servant_file_unzipping:I

    new-array v4, v4, [Ljava/lang/Object;

    .line 608
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    aput-object v2, v4, p1

    .line 607
    invoke-virtual {v3, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 604
    :pswitch_1
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v3, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v3}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v5, Lcom/mimikko/servant/b$n;->servant_file_downloading:I

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    aput-object v2, v4, p1

    invoke-virtual {v3, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 600
    :pswitch_2
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v3, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v3}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v5, Lcom/mimikko/servant/b$n;->servant_file_not_complete:I

    new-array v4, v4, [Ljava/lang/Object;

    .line 601
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    aput-object v2, v4, p1

    .line 600
    invoke-virtual {v3, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 611
    :cond_1
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 617
    :goto_0
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {p1, v1}, Lcom/mimikko/servant/function/myservant/a$b;->ju(Ljava/lang/String;)V

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method static synthetic j(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private j(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 3
    .param p1    # Lcom/mimikko/servant/beans/VoicePackageInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 622
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "MyServantPresenter"

    .line 625
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " checkMaxVoicePackageStatus... vpk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result v0

    iget v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    if-ne v0, v1, :cond_2

    .line 627
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 628
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 629
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v0

    iget v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    if-ne v0, v1, :cond_1

    .line 630
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    const/4 v0, -0x1

    invoke-interface {p1, v0}, Lcom/mimikko/servant/function/myservant/a$b;->oJ(I)V

    goto :goto_0

    .line 632
    :cond_1
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/mimikko/servant/function/myservant/a$b;->oJ(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic k(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 5

    const/4 v0, 0x1

    .line 791
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 792
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result v2

    .line 793
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    .line 792
    invoke-interface {v0, v1, v2, v3, v4}, Ldef/bky;->a(Ljava/lang/String;ILjava/lang/String;I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$6;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/myservant/b$6;-><init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    .line 832
    invoke-interface {p1}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object p1

    .line 792
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private l(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 4

    const/4 v0, 0x1

    .line 836
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 837
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickNameId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 838
    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v2

    const/4 v3, 0x2

    .line 837
    invoke-interface {v0, v1, v3, v2}, Ldef/bky;->k(Ljava/lang/String;II)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$7;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/myservant/b$7;-><init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    .line 872
    invoke-interface {p1}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object p1

    .line 837
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method static synthetic l(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayi()V

    return-void
.end method

.method public static synthetic lambda$4CelNnmEEzlqRzMQjCkcOwA98i4(Lcom/mimikko/common/config/enums/Language;Lcom/mimikko/common/config/enums/Language;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/common/config/enums/Language;Lcom/mimikko/common/config/enums/Language;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$BKQg6PKr9y7aNzJHwsed6ghiGHI(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$EKqqqrUSfyhw1MPKWd0R9oj1CjY(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$GPN3vkhKCBCN03Ya8CHju6jqd80(Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/myservant/b;->b(Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$MocQsMMM7SJ1pvjxynIpXgF7Ntw(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$SsXfKTiQIFnLmZpY3seq6mvJMdw(Ljava/lang/String;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$UqCxpdn67dbbwE5Grx4d6HLs0yE(Lcom/mimikko/servant/beans/ServantAppearance;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/myservant/b;->d(Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Wfn5hKBEYKTi3WrLFD9fwIr81vs(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/common/config/enums/Language;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/common/config/enums/Language;)V

    return-void
.end method

.method public static synthetic lambda$XJ1duV3rVDopPzgxJqc_qQy2rHE(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/ServantAppearanceData;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->d(Lcom/mimikko/servant/beans/ServantAppearanceData;)V

    return-void
.end method

.method public static synthetic lambda$iRD652SgvaReFf0Ree0mG0nEDgg(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/myservant/b;->c(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$jrLsk_qjIH7qC-rwkhp9GxjNDzs(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/ServantAppearanceData;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/beans/ServantAppearanceData;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$l2wkyY_iPdS2-Uwn433pxPIEMzo(Lcom/mimikko/servant/beans/ServantAppearance;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/myservant/b;->c(Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$tZwBjGJjLuERenUhosrWB2My0fw(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->b(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$vaalVnNxD8Wl69dbLT62jFwbVaM(Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/myservant/b;->d(Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p0

    return p0
.end method

.method static synthetic m(Lcom/mimikko/servant/function/myservant/b;)Ljava/util/ArrayList;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic n(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 1

    .line 61
    # PATCH v6: 只调 ayj()。ayj() 内部会先补公式服(插到第0位)，末尾再调 ayA() 注入 8 套。
    #           原来这里额外又调了一次 ayA()，导致一次刷新注入两遍 -> 每套显示两次。
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayj()V

    return-void
.end method

.method static synthetic o(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic p(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    return-object p0
.end method


# virtual methods
.method public ZQ()V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fe(Z)V

    .line 116
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fd(Z)V

    return-void
.end method

.method public a(Lcom/mimikko/servant/beans/ServantColor;)V
    .locals 3

    const-string v0, "MyServantPresenter"

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " in onSelectedAppearanceColor color : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->toConvertServantAppearance()Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearance;Lcom/mimikko/servant/beans/ServantColor;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 337
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantColor;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 338
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    .line 339
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 337
    :goto_0
    invoke-interface {v0, p1, v2}, Lcom/mimikko/servant/function/myservant/a$b;->m(Ljava/lang/String;Z)V

    :cond_1
    return-void
.end method

.method public a(Lcom/mimikko/servant/function/myservant/a$b;)V
    .locals 1

    .line 93
    invoke-super {p0, p1}, Ldef/big;->a(Ldef/bij;)V

    .line 94
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {p1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bky;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bky;

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    .line 95
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 96
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhD:Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;->register(Landroid/content/Context;)V

    const-string p1, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    .line 98
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 99
    invoke-static {}, Lcom/mimikko/common/config/enums/Language;->values()[Lcom/mimikko/common/config/enums/Language;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$Wfn5hKBEYKTi3WrLFD9fwIr81vs;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$Wfn5hKBEYKTi3WrLFD9fwIr81vs;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    .line 100
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    goto :goto_0

    .line 102
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public bridge synthetic a(Ldef/bij;)V
    .locals 0

    .line 61
    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/a$b;)V

    return-void
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 61
    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/a$b;)V

    return-void
.end method

.method public axU()V
    .locals 3

    .line 158
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->servant_go_to_login:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhC:Lcom/mimikko/servant/beans/RewardInfo;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhC:Lcom/mimikko/servant/beans/RewardInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/RewardInfo;->getEnergy()I

    move-result v0

    if-gtz v0, :cond_1

    .line 164
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->servant_not_energy_values:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 168
    :cond_1
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bky;->jz(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$1;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/myservant/b$1;-><init>(Lcom/mimikko/servant/function/myservant/b;)V

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    .line 182
    invoke-interface {v2}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 168
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public axV()V
    .locals 3

    .line 187
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 188
    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    .line 187
    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v0

    .line 189
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v1

    if-nez v1, :cond_0

    .line 190
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void

    .line 194
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->isProcessing()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 197
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->needDownload()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 198
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1, v0}, Lcom/mimikko/servant/function/myservant/a$b;->a(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void

    .line 201
    :cond_2
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    iget v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    invoke-virtual {v1, v2}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    .line 202
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->aye()V

    .line 203
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method public axW()V
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 209
    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    .line 208
    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v0

    .line 210
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 213
    :cond_0
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1, v0}, Lcom/mimikko/servant/function/myservant/a$b;->a(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method public axX()V
    .locals 5

    .line 218
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->msg_request_data:I

    invoke-static {v1, v2}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 223
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mimikko/servant/function/appearance/AppearanceListActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "args_key_appearance_list"

    .line 224
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v2, "args_key_appearance_"

    .line 225
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    # PATCH: dfT 为 null 时用列表第一项兜底，防止换装页打开时 NPE 闪退
    if-nez v3, :cond_no_null

    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhx:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/beans/ServantAppearanceData;

    :cond_no_null
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 226
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public axY()V
    .locals 5

    .line 231
    iget-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhw:Z

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->msg_request_data:I

    invoke-static {v1, v2}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 235
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    if-nez v0, :cond_1

    .line 236
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->msg_please_select_appearace:I

    invoke-static {v1, v2}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 241
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceColors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/beans/ServantColor;

    .line 242
    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantColor;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->getColorName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v1, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 248
    :cond_3
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-interface {v0, v2, v1}, Lcom/mimikko/servant/function/myservant/a$b;->a(Lcom/mimikko/servant/beans/ServantAppearanceData;I)V

    return-void
.end method

.method public axZ()V
    .locals 6

    .line 253
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "MyServantPresenter"

    .line 254
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onClickSelectLanguage curretn nickname is not default"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 257
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhw:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    .line 262
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 263
    :goto_0
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 264
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/common/config/enums/Language;

    .line 265
    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 266
    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v5

    invoke-direct {p0, v4, v5, v3}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v4

    .line 267
    invoke-virtual {v4}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v5

    if-nez v5, :cond_2

    .line 268
    invoke-direct {p0, v4}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 270
    :cond_2
    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v0, v2

    .line 273
    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 275
    :cond_4
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    const/4 v3, 0x2

    invoke-interface {v2, v1, v0, v3}, Lcom/mimikko/servant/function/myservant/a$b;->a(Ljava/util/List;II)V

    return-void

    .line 258
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->msg_request_data:I

    invoke-static {v1, v2}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public aya()V
    .locals 6

    .line 280
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "MyServantPresenter"

    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onClickSelectLevel curretn nickname is not default"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 284
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhw:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    .line 289
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 290
    :goto_0
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 291
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhA:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 292
    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 293
    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v5

    invoke-direct {p0, v4, v3, v5}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v4

    .line 294
    invoke-virtual {v4}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v5

    if-nez v5, :cond_2

    .line 295
    invoke-direct {p0, v4}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 297
    :cond_2
    iget-object v5, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v5

    if-ne v3, v5, :cond_3

    move v0, v2

    .line 300
    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 302
    :cond_4
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    const/4 v3, 0x1

    invoke-interface {v2, v1, v0, v3}, Lcom/mimikko/servant/function/myservant/a$b;->a(Ljava/util/List;II)V

    return-void

    .line 285
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->msg_request_data:I

    invoke-static {v1, v2}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public ayb()V
    .locals 8

    .line 307
    iget-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhw:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, -0x1

    .line 312
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 313
    :goto_0
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 314
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhB:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;

    .line 316
    iget-object v4, v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;->name:Ljava/lang/String;

    const-string v5, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 317
    new-instance v4, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-direct {v4}, Lcom/mimikko/servant/beans/VoicePackageInfo;-><init>()V

    .line 318
    iget-object v5, v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setNickName(Ljava/lang/String;)V

    goto :goto_1

    .line 320
    :cond_1
    iget-object v4, v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;->id:Ljava/lang/String;

    iget-object v5, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;->name:Ljava/lang/String;

    iget-object v7, v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;->language:Ljava/lang/String;

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/mimikko/servant/function/myservant/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v4

    .line 321
    invoke-virtual {v4}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v5

    if-nez v5, :cond_2

    .line 322
    invoke-direct {p0, v4}, Lcom/mimikko/servant/function/myservant/b;->l(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 325
    :cond_2
    :goto_1
    iget-object v5, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v5

    iget-object v3, v3, Lcom/mimikko/servant/beans/RewardInfo$NickName;->name:Ljava/lang/String;

    invoke-static {v5, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v0, v2

    .line 328
    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 330
    :cond_4
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    const/4 v3, 0x3

    invoke-interface {v2, v1, v0, v3}, Lcom/mimikko/servant/function/myservant/a$b;->a(Ljava/util/List;II)V

    return-void

    .line 308
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->msg_request_data:I

    invoke-static {v1, v2}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/servant/function/myservant/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public d(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 3

    const-string v0, "MyServantPresenter"

    .line 345
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " in onSelectedVoicePackage vpk : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->isProcessing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 350
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->needDownload()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 351
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/servant/function/myservant/a$b;->a(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void

    .line 354
    :cond_1
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    .line 355
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->b(Lcom/mimikko/common/config/enums/Language;)V

    .line 356
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->aye()V

    .line 357
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayf()V

    .line 360
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    .line 361
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    .line 360
    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v0

    .line 362
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result p1

    if-nez p1, :cond_2

    .line 363
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 365
    :cond_2
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->j(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method public e(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 5

    const-string v0, "MyServantPresenter"

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " in onSelectedNicknameVoicePkg vpk : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 373
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 374
    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    .line 373
    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v0

    .line 375
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setLanguage(Lcom/mimikko/common/config/enums/Language;)V

    .line 376
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v0, 0x0

    .line 377
    :goto_0
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 378
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    .line 379
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/common/config/enums/Language;

    .line 378
    invoke-direct {p0, v2, v3, v4}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v2

    .line 380
    invoke-virtual {v2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getStatus()I

    move-result v2

    if-ne v2, v1, :cond_0

    .line 381
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/config/enums/Language;

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setLanguage(Lcom/mimikko/common/config/enums/Language;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 387
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->isProcessing()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 391
    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->needDownload()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 392
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/servant/function/myservant/a$b;->b(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void

    .line 397
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/utils/f;->jT(Ljava/lang/String;)V

    .line 399
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayg()V

    return-void
.end method

.method public f(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 3

    const-string v0, "MyServantPresenter"

    .line 404
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestDownloadVoicePackage ... vpk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {v0, v1, v2}, Ldef/bky;->F(Ljava/lang/String;I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$2;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/myservant/b$2;-><init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    .line 427
    invoke-interface {p1}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object p1

    .line 405
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public g(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 3

    const-string v0, "MyServantPresenter"

    .line 432
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestNicknameVoicePackage ... vpk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfV:Ldef/bky;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bky;->jB(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/b$3;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/myservant/b$3;-><init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    .line 456
    invoke-interface {p1}, Lcom/mimikko/servant/function/myservant/a$b;->agL()Ldef/bnu;

    move-result-object p1

    .line 433
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public jw(Ljava/lang/String;)V
    .locals 5
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30028
    .end annotation

    .line 461
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$SsXfKTiQIFnLmZpY3seq6mvJMdw;

    invoke-direct {v1, p1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$SsXfKTiQIFnLmZpY3seq6mvJMdw;-><init>(Ljava/lang/String;)V

    .line 462
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 463
    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    .line 464
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhy:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    move-result v1

    const-string v2, "MyServantPresenter"

    .line 465
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " onDeleteServant servantId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " delete result: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " needDeleteVpk "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 108
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 109
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhD:Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;->unregister(Landroid/content/Context;)V

    .line 110
    invoke-super {p0}, Ldef/big;->onDestroy()V

    return-void
.end method

.method public onResume()V
    .locals 5

    .line 121
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v0}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bhc;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    .line 122
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayc()Z

    move-result v0

    .line 123
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 125
    iget-boolean v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhu:Z

    if-ne v3, v1, :cond_0

    if-eqz v0, :cond_2

    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    if-eqz v0, :cond_2

    .line 126
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    const/4 v3, -0x1

    invoke-interface {v0, v3}, Lcom/mimikko/servant/function/myservant/a$b;->oJ(I)V

    .line 128
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayl()V

    .line 130
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->ayk()V

    .line 132
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    .line 133
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v4

    .line 132
    invoke-direct {p0, v0, v3, v4}, Lcom/mimikko/servant/function/myservant/b;->a(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object v0

    .line 134
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->i(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    goto :goto_0

    .line 137
    :cond_1
    invoke-direct {p0, v2}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->dfT:Lcom/mimikko/servant/beans/ServantAppearanceData;

    const/4 v0, 0x1

    .line 138
    iput v0, p0, Lcom/mimikko/servant/function/myservant/b;->dhv:I

    .line 139
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    if-eqz v3, :cond_2

    .line 140
    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/b;->dhr:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v3, v0}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 144
    iget-boolean v0, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    if-nez v0, :cond_4

    .line 145
    :cond_3
    new-instance v0, Lcom/mimikko/servant/beans/RewardInfo;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/RewardInfo;-><init>()V

    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/myservant/b;->b(Lcom/mimikko/servant/beans/RewardInfo;)V

    .line 147
    :cond_4
    invoke-direct {p0}, Lcom/mimikko/servant/function/myservant/b;->aye()V

    .line 148
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/servant/function/myservant/a$b;

    if-eqz v1, :cond_6

    iget-boolean v3, p0, Lcom/mimikko/servant/function/myservant/b;->dht:Z

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v2}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/mimikko/servant/b$n;->servant_no_network:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_6
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/servant/function/myservant/a$b;

    .line 149
    invoke-interface {v2}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/mimikko/servant/b$n;->servant_not_login:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 148
    :goto_1
    invoke-interface {v0, v2}, Lcom/mimikko/servant/function/myservant/a$b;->js(Ljava/lang/String;)V

    .line 150
    iput-boolean v1, p0, Lcom/mimikko/servant/function/myservant/b;->dhu:Z

    return-void
.end method
