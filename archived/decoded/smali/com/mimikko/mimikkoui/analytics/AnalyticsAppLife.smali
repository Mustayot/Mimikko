.class public Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "AnalyticsAppLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AnalyticsAppLife"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private ZA()V
    .locals 6

    const-string v0, "AnalyticsAppLife"

    const-string v1, "in init initUM."

    .line 55
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "wxaf465403f0d6fd72"

    const-string v1, "88b135558cbf4757eb650d8b4f18f13d"

    .line 56
    invoke-static {v0, v1}, Lcom/umeng/socialize/PlatformConfig;->setWeixin(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "1105785185"

    const-string v1, "mwCPDRItiUncxJnm"

    .line 57
    invoke-static {v0, v1}, Lcom/umeng/socialize/PlatformConfig;->setQQZone(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "1654536889"

    const-string v1, "8f191c922fc756ea4fc64070ff7eb004"

    const-string v2, "http://sns.whalecloud.com"

    .line 58
    invoke-static {v0, v1, v2}, Lcom/umeng/socialize/PlatformConfig;->setSinaWeibo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    sget-object v1, Lcom/umeng/analytics/MobclickAgent$EScenarioType;->E_UM_NORMAL:Lcom/umeng/analytics/MobclickAgent$EScenarioType;

    invoke-static {v0, v1}, Lcom/umeng/analytics/MobclickAgent;->setScenarioType(Landroid/content/Context;Lcom/umeng/analytics/MobclickAgent$EScenarioType;)V

    const/4 v0, 0x0

    .line 62
    invoke-static {v0}, Lcom/umeng/commonsdk/UMConfigure;->setLogEnabled(Z)V

    .line 64
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    invoke-static {v1}, Ldef/ami;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 65
    iget-object v2, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkeyByXML(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "AnalyticsAppLife"

    .line 66
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initUM channel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", appKey="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v3, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    const-string v4, "dd445136c817ea1689ec683e0ac16919"

    const/4 v5, 0x1

    invoke-static {v3, v2, v1, v5, v4}, Lcom/umeng/commonsdk/UMConfigure;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 69
    sput-boolean v0, Lcom/umeng/socialize/common/QueuedWork;->isUseThreadPool:Z

    .line 70
    new-instance v1, Lcom/umeng/socialize/UMShareConfig;

    invoke-direct {v1}, Lcom/umeng/socialize/UMShareConfig;-><init>()V

    .line 71
    invoke-virtual {v1, v5}, Lcom/umeng/socialize/UMShareConfig;->isNeedAuthOnGetUserInfo(Z)Lcom/umeng/socialize/UMShareConfig;

    .line 72
    invoke-virtual {v1, v0}, Lcom/umeng/socialize/UMShareConfig;->isOpenShareEditActivity(Z)Lcom/umeng/socialize/UMShareConfig;

    .line 74
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/umeng/socialize/UMShareAPI;->setShareConfig(Lcom/umeng/socialize/UMShareConfig;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 76
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private ZB()V
    .locals 3

    const-string v0, "AnalyticsAppLife"

    const-string v1, "in init initUMDebug."

    .line 84
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "wxaf465403f0d6fd72"

    const-string v1, "88b135558cbf4757eb650d8b4f18f13d"

    .line 85
    invoke-static {v0, v1}, Lcom/umeng/socialize/PlatformConfig;->setWeixin(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "1105785185"

    const-string v1, "mwCPDRItiUncxJnm"

    .line 86
    invoke-static {v0, v1}, Lcom/umeng/socialize/PlatformConfig;->setQQZone(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "1654536889"

    const-string v1, "8f191c922fc756ea4fc64070ff7eb004"

    const-string v2, "http://sns.whalecloud.com"

    .line 87
    invoke-static {v0, v1, v2}, Lcom/umeng/socialize/PlatformConfig;->setSinaWeibo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    sget-object v1, Lcom/umeng/analytics/MobclickAgent$EScenarioType;->E_UM_NORMAL:Lcom/umeng/analytics/MobclickAgent$EScenarioType;

    invoke-static {v0, v1}, Lcom/umeng/analytics/MobclickAgent;->setScenarioType(Landroid/content/Context;Lcom/umeng/analytics/MobclickAgent$EScenarioType;)V

    const/4 v0, 0x1

    .line 91
    invoke-static {v0}, Lcom/umeng/commonsdk/UMConfigure;->setLogEnabled(Z)V

    .line 92
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    const-string v2, "dd445136c817ea1689ec683e0ac16919"

    invoke-static {v1, v0, v2}, Lcom/umeng/commonsdk/UMConfigure;->init(Landroid/content/Context;ILjava/lang/String;)V

    const/4 v1, 0x0

    .line 93
    sput-boolean v1, Lcom/umeng/socialize/common/QueuedWork;->isUseThreadPool:Z

    .line 94
    new-instance v2, Lcom/umeng/socialize/UMShareConfig;

    invoke-direct {v2}, Lcom/umeng/socialize/UMShareConfig;-><init>()V

    .line 95
    invoke-virtual {v2, v0}, Lcom/umeng/socialize/UMShareConfig;->isNeedAuthOnGetUserInfo(Z)Lcom/umeng/socialize/UMShareConfig;

    .line 96
    invoke-virtual {v2, v1}, Lcom/umeng/socialize/UMShareConfig;->isOpenShareEditActivity(Z)Lcom/umeng/socialize/UMShareConfig;

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/umeng/socialize/UMShareAPI;->setShareConfig(Lcom/umeng/socialize/UMShareConfig;)V

    return-void
.end method

.method private Zz()V
    .locals 4

    const-string v0, "AnalyticsAppLife"

    const-string v1, "in init initBugly."

    .line 42
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfq;->isDebug()Z

    move-result v0

    if-nez v0, :cond_0

    .line 46
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    invoke-virtual {v0, v1}, Ldef/bfq;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 48
    :goto_0
    invoke-static {}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZC()Lcom/mimikko/mimikkoui/analytics/bugly/a;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->aX:Landroid/app/Application;

    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bfq;->isDebug()Z

    move-result v3

    invoke-virtual {v1, v2, v0, v3}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->d(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 27
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    .line 31
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/analytics/a;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/analytics/a;-><init>()V

    invoke-virtual {v0, v1}, Ldef/bfq;->a(Ldef/bfs;)V

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->Zz()V

    .line 34
    sget-boolean v0, Ldef/bgp;->cSU:Z

    if-eqz v0, :cond_0

    .line 35
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->ZB()V

    goto :goto_0

    .line 37
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/AnalyticsAppLife;->ZA()V

    :goto_0
    return-void
.end method
