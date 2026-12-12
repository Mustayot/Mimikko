.class public Lcom/mimikko/mimikkoui/analytics/bugly/a;
.super Ljava/lang/Object;
.source "BuglyUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BuglyUtil"

.field public static final bRg:Z = false

.field public static final bRh:J = 0x36ee80L

.field public static final bRi:Ljava/lang/String; = "application/vnd.android.package-archive"

.field public static bRj:Z = false

.field private static bRk:Lcom/mimikko/mimikkoui/analytics/bugly/a;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field

.field public static final bRr:Ljava/util/concurrent/Executor;


# instance fields
.field private bRl:Ldef/bft;

.field private bRm:Ljava/lang/String;

.field private bRn:Z

.field private bRo:Z

.field private bRp:Z

.field private bRq:J

.field private mCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bfr;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    new-instance v0, Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRk:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    .line 79
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRr:Ljava/util/concurrent/Executor;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 66
    iput v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mType:I

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRm:Ljava/lang/String;

    const/4 v0, 0x0

    .line 71
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRn:Z

    .line 72
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRo:Z

    return-void
.end method

.method public static ZC()Lcom/mimikko/mimikkoui/analytics/bugly/a;
    .locals 1

    .line 85
    sget-object v0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRk:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    return-object v0
.end method

.method private ZD()V
    .locals 3

    .line 355
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 356
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 357
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 358
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private ZF()V
    .locals 7

    .line 406
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZH()Ljava/lang/String;

    move-result-object v0

    .line 407
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 408
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZE()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "checkupdate"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 410
    :cond_0
    invoke-static {v0}, Ldef/bgs;->ia(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRq:J

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/32 v4, 0x36ee80

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    const/4 v0, 0x1

    :cond_1
    const-string v1, "BuglyUtil"

    .line 417
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "autoCheckUpgrade needToCheckUpgrade="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 418
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhc;->bf(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 419
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRq:J

    .line 420
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->checkUpgrade()V

    :cond_2
    return-void
.end method

.method private ZH()Ljava/lang/String;
    .locals 1

    .line 445
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRm:Ljava/lang/String;

    return-object v0
.end method

.method private synthetic ZI()V
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRl:Ldef/bft;

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRl:Ldef/bft;

    invoke-interface {v0}, Ldef/bft;->afF()V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ljava/util/List;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    return-object p0
.end method

.method private synthetic a(ILcom/tencent/bugly/beta/UpgradeInfo;ZZ)V
    .locals 0

    const-string p1, "BuglyUtil"

    .line 304
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "onUpgrade upgradeInfo="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", Beta.upgradeInfo="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getUpgradeInfo()Lcom/tencent/bugly/beta/UpgradeInfo;

    move-result-object p4

    invoke-virtual {p0, p4}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRo:Z

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 306
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZD()V

    :cond_0
    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/tencent/bugly/beta/download/DownloadTask;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 458
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getSaveFile()Ljava/io/File;

    move-result-object v0

    .line 459
    invoke-static {v0}, Ldef/bgw;->X(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string p1, "\u4e0b\u8f7d\u5931\u8d25\uff0c\u6587\u4ef6\u4e0d\u5b58\u5728"

    .line 460
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    .line 463
    :cond_0
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Landroid/content/Context;Ljava/io/File;)V

    .line 464
    invoke-static {v0}, Ldef/bhb;->ab(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "BuglyUtil"

    .line 465
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "installBuglyApk task.md5="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getMD5()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", file.md5="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", isEquals="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getMD5()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 465
    invoke-static {v2, v3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getMD5()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 468
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6587\u4ef6\u6821\u9a8c\u9519\u8bef\uff0c\u82e5\u5b89\u88c5\u5931\u8d25\uff0c\u8bf7\u53bb"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5c06\u6587\u4ef6\u5220\u9664\uff01"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 468
    invoke-static {p0, p1}, Ldef/bht;->c(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/io/File;)V
    .locals 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/io/File;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 479
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 480
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    .line 481
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bfq;->atA()Ljava/lang/String;

    move-result-object v1

    .line 482
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 484
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".fileProvider"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, p1}, Landroid/support/v4/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "BuglyUtil"

    .line 487
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "installApk apkUri="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 488
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v2, "application/vnd.android.package-archive"

    .line 489
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    const/high16 v1, 0x10000000

    .line 491
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 492
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 495
    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, "BuglyUtil"

    const-string v1, "installApk file"

    .line 497
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b89\u88c5\u5931\u8d25\uff0c\u8bf7\u53bb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u624b\u52a8\u5b89\u88c5\uff01"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->c(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/analytics/bugly/a;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->eX(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRl:Ldef/bft;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Landroid/content/Context;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private checkUpgrade()V
    .locals 1

    const/4 v0, 0x1

    .line 426
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRo:Z

    .line 427
    invoke-static {v0, v0}, Lcom/tencent/bugly/beta/Beta;->checkUpgrade(ZZ)V

    return-void
.end method

.method private eX(Ljava/lang/String;)V
    .locals 0

    .line 441
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRm:Ljava/lang/String;

    return-void
.end method

.method private synthetic jM(I)V
    .locals 1

    .line 373
    iput p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mType:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 375
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZF()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 377
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getUpgradeInfo()Lcom/tencent/bugly/beta/UpgradeInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p1, "BuglyUtil"

    const-string v0, "checkUpgrade UPGRADE_TYPE_TIP has upgrade info"

    .line 378
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZD()V

    .line 380
    new-instance p1, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$a$hbTXIyl644Go24413UrENsVkzlE;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$a$hbTXIyl644Go24413UrENsVkzlE;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 386
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->checkUpgrade()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 389
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZG()V

    :cond_3
    :goto_0
    return-void
.end method

.method public static synthetic lambda$hbTXIyl644Go24413UrENsVkzlE(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZI()V

    return-void
.end method

.method public static synthetic lambda$m2a3ZHTNr2KF1TwJhk6Xe9Rfivg(Lcom/mimikko/mimikkoui/analytics/bugly/a;ILcom/tencent/bugly/beta/UpgradeInfo;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(ILcom/tencent/bugly/beta/UpgradeInfo;ZZ)V

    return-void
.end method

.method public static synthetic lambda$tQ9IWSrmOh11Ca7uqY_E-HmG53M(Lcom/mimikko/mimikkoui/analytics/bugly/a;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->jM(I)V

    return-void
.end method


# virtual methods
.method public ZE()Landroid/content/SharedPreferences;
    .locals 3

    .line 362
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mContext:Landroid/content/Context;

    const-string v1, "mimikko_sp"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public ZG()V
    .locals 1

    const/4 v0, 0x0

    .line 436
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRo:Z

    const/4 v0, 0x1

    .line 437
    invoke-static {v0, v0}, Lcom/tencent/bugly/beta/Beta;->checkUpgrade(ZZ)V

    return-void
.end method

.method public a(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 335
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UpgradeInfo{title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", versionName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", versionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->versionCode:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/bft;)V
    .locals 0

    .line 453
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRl:Ldef/bft;

    return-void
.end method

.method public c(Ldef/bfr;)V
    .locals 1
    .param p1    # Ldef/bfr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 340
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    if-nez v0, :cond_0

    .line 341
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 344
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public d(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 3

    .line 90
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mContext:Landroid/content/Context;

    .line 91
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRp:Z

    const/4 p3, 0x0

    .line 104
    sput-boolean p3, Lcom/tencent/bugly/beta/Beta;->autoCheckUpgrade:Z

    .line 106
    sget-boolean v0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRj:Z

    sput-boolean v0, Lcom/tencent/bugly/beta/Beta;->autoInstallApk:Z

    .line 135
    new-instance v0, Ljava/io/File;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/tencent/bugly/beta/Beta;->storageDir:Ljava/io/File;

    .line 168
    new-instance v0, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V

    sput-object v0, Lcom/tencent/bugly/beta/Beta;->upgradeDialogLifecycleListener:Lcom/tencent/bugly/beta/ui/UILifecycleListener;

    .line 206
    new-instance v0, Lcom/tencent/bugly/BuglyStrategy;

    invoke-direct {v0}, Lcom/tencent/bugly/BuglyStrategy;-><init>()V

    .line 207
    new-instance v1, Lcom/mimikko/mimikkoui/analytics/bugly/a$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/a$2;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V

    invoke-virtual {v0, v1}, Lcom/tencent/bugly/BuglyStrategy;->setCrashHandleCallback(Lcom/tencent/bugly/BuglyStrategy$a;)Lcom/tencent/bugly/BuglyStrategy;

    .line 234
    new-instance v1, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;Landroid/content/Context;)V

    sput-object v1, Lcom/tencent/bugly/beta/Beta;->upgradeStateListener:Lcom/tencent/bugly/beta/upgrade/UpgradeStateListener;

    .line 303
    new-instance v1, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$a$m2a3ZHTNr2KF1TwJhk6Xe9Rfivg;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$a$m2a3ZHTNr2KF1TwJhk6Xe9Rfivg;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V

    sput-object v1, Lcom/tencent/bugly/beta/Beta;->upgradeListener:Lcom/tencent/bugly/beta/upgrade/UpgradeListener;

    .line 310
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 311
    invoke-static {p1, p2}, Lcom/tencent/bugly/Bugly;->setAppChannel(Landroid/content/Context;Ljava/lang/String;)V

    .line 317
    :cond_0
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRp:Z

    if-nez p2, :cond_1

    const-string p2, "414f6d5593"

    .line 318
    invoke-static {p1, p2, p3, v0}, Lcom/tencent/bugly/Bugly;->init(Landroid/content/Context;Ljava/lang/String;ZLcom/tencent/bugly/BuglyStrategy;)V

    goto :goto_0

    :cond_1
    const-string p2, "a4c384a51f"

    const/4 p3, 0x1

    .line 320
    invoke-static {p1, p2, p3}, Lcom/tencent/bugly/Bugly;->init(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 324
    :goto_0
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRp:Z

    if-eqz p1, :cond_2

    .line 325
    invoke-static {}, Lcom/tencent/bugly/crashreport/CrashReport;->closeCrashReport()V

    .line 326
    invoke-static {}, Lcom/tencent/bugly/crashreport/CrashReport;->closeNativeReport()V

    :cond_2
    return-void
.end method

.method public d(Ldef/bfr;)V
    .locals 1
    .param p1    # Ldef/bfr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 349
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 350
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mCallbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public getType()I
    .locals 1

    .line 449
    iget v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->mType:I

    return v0
.end method

.method public jL(I)V
    .locals 3

    const-string v0, "BuglyUtil"

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " checkUpgrade type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    sget-object v0, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRr:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$a$tQ9IWSrmOh11Ca7uqY_E-HmG53M;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$a$tQ9IWSrmOh11Ca7uqY_E-HmG53M;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
