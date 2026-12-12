.class public Lcom/mimikko/common/AppBaseLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "AppBaseLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppBaseLife"

.field public static final bHu:Ljava/lang/String; = "MimikkoAnalytics"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private WZ()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    const-string v1, "applicationId"

    invoke-static {v0, v1}, Ldef/bgp;->V(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    .line 76
    sget-object v0, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    .line 79
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xe()V

    .line 80
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xf()V

    .line 81
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xd()V

    .line 82
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xc()V

    .line 83
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    sget-boolean v1, Ldef/bgp;->cSU:Z

    if-nez v1, :cond_2

    const-string v1, "MimikkoAnalytics"

    .line 84
    invoke-static {v1}, Ldef/bgl;->aB(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 83
    :goto_1
    invoke-virtual {v0, v1}, Ldef/bfq;->setDebug(Z)V

    .line 85
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Lcom/mimikko/common/network/a;->ck(Landroid/content/Context;)V

    .line 86
    sget-object v0, Lcom/mimikko/common/-$$Lambda$AppBaseLife$gHrSsfvL5BM6vlyIDbDBraG4rR8;->INSTANCE:Lcom/mimikko/common/-$$Lambda$AppBaseLife$gHrSsfvL5BM6vlyIDbDBraG4rR8;

    invoke-static {v0}, Lcom/mimikko/common/network/a;->a(Lcom/mimikko/common/network/b;)V

    return-void
.end method

.method private Xb()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "start init Mimikko Progress."

    .line 100
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private Xc()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "in init initSkin."

    .line 105
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    invoke-virtual {v0, v1}, Ldef/bja;->b(Landroid/app/Application;)V

    .line 107
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    sget-object v1, Lcom/mimikko/common/-$$Lambda$AppBaseLife$AULEmjmiIKMzmGCPIiKrVysy_aM;->INSTANCE:Lcom/mimikko/common/-$$Lambda$AppBaseLife$AULEmjmiIKMzmGCPIiKrVysy_aM;

    invoke-virtual {v0, v1}, Ldef/bja;->a(Ldef/bjg;)V

    return-void
.end method

.method private Xd()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "in init initLocalResolver."

    .line 116
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    sget-object v1, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mimikko/common/b;->init(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private Xe()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "in init initVectorCompat."

    .line 121
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 125
    invoke-static {v0}, Landroid/support/v7/app/AppCompatDelegate;->setCompatVectorFromResourcesEnabled(Z)V

    return-void
.end method

.method private Xf()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "in init initArouter."

    .line 129
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/atr;->b(Landroid/app/Application;)V

    return-void
.end method

.method private Xg()V
    .locals 6

    const-string v0, "AppBaseLife"

    const-string v1, "in init initNotificationChannel."

    .line 139
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    const-string v1, "notification"

    .line 144
    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_1

    const-string v1, "mimikkoui"

    .line 146
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->deleteNotificationChannel(Ljava/lang/String;)V

    .line 148
    iget-object v1, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    sget v2, Lcom/mimikko/common/c$m;->channel_name:I

    invoke-virtual {v1, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 150
    iget-object v2, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    sget v3, Lcom/mimikko/common/c$m;->channel_description:I

    invoke-virtual {v2, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    .line 153
    new-instance v4, Landroid/app/NotificationChannel;

    const-string v5, "mimikkoui"

    invoke-direct {v4, v5, v1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 155
    invoke-virtual {v4, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/high16 v1, -0x10000

    .line 156
    invoke-virtual {v4, v1}, Landroid/app/NotificationChannel;->setLightColor(I)V

    const/4 v1, 0x0

    .line 157
    invoke-virtual {v4, v1, v1}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 158
    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_1
    return-void
.end method

.method private Xh()V
    .locals 1

    .line 164
    invoke-static {}, Ldef/bjm;->avn()Z

    move-result v0

    invoke-static {v0}, Ldef/bhr;->setDebug(Z)V

    .line 165
    new-instance v0, Lcom/mimikko/common/AppBaseLife$1;

    invoke-direct {v0, p0}, Lcom/mimikko/common/AppBaseLife$1;-><init>(Lcom/mimikko/common/AppBaseLife;)V

    invoke-static {v0}, Ldef/bgl;->a(Ldef/bgk;)V

    return-void
.end method

.method private static synthetic Xi()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "enter the addSkinChangeListener"

    .line 108
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-static {}, Ldef/bgc;->atT()Ldef/bgc;

    move-result-object v0

    .line 110
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bgc;->init(I)V

    return-void
.end method

.method private static synthetic Xj()V
    .locals 3

    const-string v0, "AppBaseLife"

    const-string v1, " setAuthInvalidCallback "

    .line 87
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const v2, 0x30002

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$AULEmjmiIKMzmGCPIiKrVysy_aM()V
    .locals 0

    invoke-static {}, Lcom/mimikko/common/AppBaseLife;->Xi()V

    return-void
.end method

.method public static synthetic lambda$gHrSsfvL5BM6vlyIDbDBraG4rR8()V
    .locals 0

    invoke-static {}, Lcom/mimikko/common/AppBaseLife;->Xj()V

    return-void
.end method


# virtual methods
.method protected Xa()V
    .locals 2

    const-string v0, "AppBaseLife"

    const-string v1, "start init Main Progress."

    .line 94
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xg()V

    return-void
.end method

.method public e(Landroid/app/Application;)V
    .locals 2

    const-string v0, "beta"

    const-string v1, "release"

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "MimikkoUI"

    .line 52
    invoke-static {v0}, Ldef/bgl;->aB(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    sput-boolean v0, Ldef/bgp;->cST:Z

    .line 53
    sget-boolean v0, Ldef/bgp;->cST:Z

    invoke-static {v0}, Ldef/bjm;->setDebug(Z)V

    .line 54
    sput-boolean v1, Ldef/bgp;->cSU:Z

    .line 55
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->e(Landroid/app/Application;)V

    .line 56
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xh()V

    return-void
.end method

.method public eU()I
    .locals 1

    const/16 v0, 0x2710

    return v0
.end method

.method public onCreate()V
    .locals 3

    .line 61
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    const-string v0, "AppBaseLife"

    .line 62
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate process="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    invoke-static {v2}, Ldef/bhh;->fu(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bjl;->clearAll()V

    .line 65
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->WZ()V

    .line 66
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    const-string v1, ""

    invoke-static {v0, v1}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/mimikko/common/AppBaseLife;->Xa()V

    goto :goto_0

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/mimikko/common/AppBaseLife;->aX:Landroid/app/Application;

    const-string v1, ":mimikko"

    invoke-static {v0, v1}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;->Xb()V

    :cond_1
    :goto_0
    return-void
.end method
