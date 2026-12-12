.class public Ldef/clo;
.super Ldef/cmj;
.source "SkinCompatManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/clo$a;,
        Ldef/clo$c;,
        Ldef/clo$b;
    }
.end annotation


# static fields
.field public static final egg:I = -0x1

.field public static final egh:I = 0x0

.field public static final egi:I = 0x1

.field public static final egj:I = 0x2

.field private static volatile egk:Ldef/clo;


# instance fields
.field private egl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lskin/support/app/e;",
            ">;"
        }
    .end annotation
.end field

.field private egm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lskin/support/app/e;",
            ">;"
        }
    .end annotation
.end field

.field private egn:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ldef/clo$c;",
            ">;"
        }
    .end annotation
.end field

.field private ego:Z

.field private egp:Z

.field private egq:Z

.field private final mAppContext:Landroid/content/Context;

.field private mLoading:Z

.field private final mLock:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 165
    invoke-direct {p0}, Ldef/cmj;-><init>()V

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldef/clo;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Ldef/clo;->mLoading:Z

    .line 38
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/clo;->egl:Ljava/util/List;

    .line 39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/clo;->egm:Ljava/util/List;

    .line 40
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    const/4 v1, 0x1

    .line 41
    iput-boolean v1, p0, Ldef/clo;->ego:Z

    .line 42
    iput-boolean v0, p0, Ldef/clo;->egp:Z

    .line 43
    iput-boolean v1, p0, Ldef/clo;->egq:Z

    .line 166
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    .line 167
    invoke-direct {p0}, Ldef/clo;->bbc()V

    return-void
.end method

.method static synthetic a(Ldef/clo;)Ljava/lang/Object;
    .locals 0

    .line 29
    iget-object p0, p0, Ldef/clo;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic a(Ldef/clo;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Ldef/clo;->mLoading:Z

    return p1
.end method

.method static synthetic b(Ldef/clo;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Ldef/clo;->mLoading:Z

    return p0
.end method

.method public static bbb()Ldef/clo;
    .locals 1

    .line 150
    sget-object v0, Ldef/clo;->egk:Ldef/clo;

    return-object v0
.end method

.method private bbc()V
    .locals 3

    .line 171
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    new-instance v1, Ldef/cmg;

    invoke-direct {v1}, Ldef/cmg;-><init>()V

    const/4 v2, -0x1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 172
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    new-instance v1, Ldef/cme;

    invoke-direct {v1}, Ldef/cme;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 173
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    new-instance v1, Ldef/cmf;

    invoke-direct {v1}, Ldef/cmf;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 174
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    new-instance v1, Ldef/cmh;

    invoke-direct {v1}, Ldef/cmh;-><init>()V

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method static synthetic c(Ldef/clo;)Landroid/content/Context;
    .locals 0

    .line 29
    iget-object p0, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    return-object p0
.end method

.method public static g(Landroid/app/Application;)Ldef/clo;
    .locals 0

    .line 160
    invoke-static {p0}, Ldef/clo;->hN(Landroid/content/Context;)Ldef/clo;

    .line 161
    invoke-static {p0}, Lskin/support/app/a;->h(Landroid/app/Application;)Lskin/support/app/a;

    .line 162
    sget-object p0, Ldef/clo;->egk:Ldef/clo;

    return-object p0
.end method

.method public static hN(Landroid/content/Context;)Ldef/clo;
    .locals 2

    .line 138
    sget-object v0, Ldef/clo;->egk:Ldef/clo;

    if-nez v0, :cond_1

    .line 139
    const-class v0, Ldef/clo;

    monitor-enter v0

    .line 140
    :try_start_0
    sget-object v1, Ldef/clo;->egk:Ldef/clo;

    if-nez v1, :cond_0

    .line 141
    new-instance v1, Ldef/clo;

    invoke-direct {v1, p0}, Ldef/clo;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/clo;->egk:Ldef/clo;

    .line 143
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 145
    :cond_1
    :goto_0
    invoke-static {p0}, Ldef/cmp;->init(Landroid/content/Context;)V

    .line 146
    sget-object p0, Ldef/clo;->egk:Ldef/clo;

    return-object p0
.end method


# virtual methods
.method public a(Ldef/clo$b;)Landroid/os/AsyncTask;
    .locals 3

    .line 310
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cmp;->bcn()Ljava/lang/String;

    move-result-object v0

    .line 311
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v1

    invoke-virtual {v1}, Ldef/cmp;->bco()I

    move-result v1

    .line 312
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 315
    :cond_0
    invoke-virtual {p0, v0, p1, v1}, Ldef/clo;->a(Ljava/lang/String;Ldef/clo$b;I)Landroid/os/AsyncTask;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;Ldef/clo$b;)Landroid/os/AsyncTask;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 325
    invoke-virtual {p0, p1, p2, v0}, Ldef/clo;->a(Ljava/lang/String;Ldef/clo$b;I)Landroid/os/AsyncTask;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ldef/clo$b;I)Landroid/os/AsyncTask;
    .locals 2

    .line 348
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/clo$c;

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 352
    :cond_0
    new-instance v0, Ldef/clo$a;

    invoke-direct {v0, p0, p2, p3}, Ldef/clo$a;-><init>(Ldef/clo;Ldef/clo$b;Ldef/clo$c;)V

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, p3, v1

    invoke-virtual {v0, p2, p3}, Ldef/clo$a;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/clo$c;)Ldef/clo;
    .locals 2

    .line 188
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    invoke-interface {p1}, Ldef/clo$c;->getType()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object p0
.end method

.method public a(Lskin/support/app/e;)Ldef/clo;
    .locals 1

    .line 203
    iget-object v0, p0, Ldef/clo;->egl:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public aCc()V
    .locals 2

    const-string v0, ""

    const/4 v1, -0x1

    .line 241
    invoke-virtual {p0, v0, v1}, Ldef/clo;->ag(Ljava/lang/String;I)Landroid/os/AsyncTask;

    return-void
.end method

.method public ag(Ljava/lang/String;I)Landroid/os/AsyncTask;
    .locals 1

    const/4 v0, 0x0

    .line 336
    invoke-virtual {p0, p1, v0, p2}, Ldef/clo;->a(Ljava/lang/String;Ldef/clo$b;I)Landroid/os/AsyncTask;

    move-result-object p1

    return-object p1
.end method

.method public b(Lskin/support/app/e;)Ldef/clo;
    .locals 1

    .line 219
    iget-object v0, p0, Ldef/clo;->egm:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public bbd()Landroid/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Ldef/clo$c;",
            ">;"
        }
    .end annotation

    .line 193
    iget-object v0, p0, Ldef/clo;->egn:Landroid/util/SparseArray;

    return-object v0
.end method

.method public bbe()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lskin/support/app/e;",
            ">;"
        }
    .end annotation

    .line 208
    iget-object v0, p0, Ldef/clo;->egl:Ljava/util/List;

    return-object v0
.end method

.method public bbf()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lskin/support/app/e;",
            ">;"
        }
    .end annotation

    .line 224
    iget-object v0, p0, Ldef/clo;->egm:Ljava/util/List;

    return-object v0
.end method

.method public bbg()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 234
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cmp;->bcn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bbh()Z
    .locals 1

    .line 256
    iget-boolean v0, p0, Ldef/clo;->ego:Z

    return v0
.end method

.method public bbi()Z
    .locals 1

    .line 271
    iget-boolean v0, p0, Ldef/clo;->egp:Z

    return v0
.end method

.method public bbj()Z
    .locals 1

    .line 286
    iget-boolean v0, p0, Ldef/clo;->egq:Z

    return v0
.end method

.method public bbk()Landroid/os/AsyncTask;
    .locals 4

    .line 295
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cmp;->bcn()Ljava/lang/String;

    move-result-object v0

    .line 296
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v1

    invoke-virtual {v1}, Ldef/cmp;->bco()I

    move-result v1

    .line 297
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 300
    :cond_0
    invoke-virtual {p0, v0, v3, v1}, Ldef/clo;->a(Ljava/lang/String;Ldef/clo$b;I)Landroid/os/AsyncTask;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    return-object v3
.end method

.method public gR(Z)Ldef/clo;
    .locals 0

    .line 251
    iput-boolean p1, p0, Ldef/clo;->ego:Z

    return-object p0
.end method

.method public gS(Z)Ldef/clo;
    .locals 0

    .line 266
    iput-boolean p1, p0, Ldef/clo;->egp:Z

    return-object p0
.end method

.method public gT(Z)Ldef/clo;
    .locals 0

    .line 281
    iput-boolean p1, p0, Ldef/clo;->egq:Z

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 178
    iget-object v0, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    return-object v0
.end method

.method public pS(Ljava/lang/String;)Landroid/os/AsyncTask;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 320
    invoke-virtual {p0, p1, v0}, Ldef/clo;->a(Ljava/lang/String;Ldef/clo$b;)Landroid/os/AsyncTask;

    move-result-object p1

    return-object p1
.end method

.method public pT(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 421
    iget-object v0, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x1

    .line 422
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 423
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    return-object p1
.end method

.method public pU(Ljava/lang/String;)Landroid/content/res/Resources;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 435
    :try_start_0
    iget-object v0, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 436
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object p1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 437
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object p1, v1, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    .line 438
    iget-object p1, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object p1

    .line 439
    iget-object v0, p0, Ldef/clo;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 440
    new-instance v1, Landroid/content/res/Resources;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {v1, p1, v2, v0}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 442
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method
