.class public Lcom/android/launcher3/compat/WallpaperManagerCompatVL;
.super Lcom/android/launcher3/compat/z;
.source "WallpaperManagerCompatVL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WMCompatVL"

.field private static final Td:Ljava/lang/String; = "1,"

.field private static final Te:Ljava/lang/String; = "wallpaper_parsed_colors"

.field private static final Tf:Ljava/lang/String; = "com.android.launcher3.compat.WallpaperManagerCompatVL.EXTRACTION_COMPLETE"


# instance fields
.field private Tg:Lcom/android/launcher3/compat/y;

.field private final mContext:Landroid/content/Context;

.field private final mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/compat/z$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 70
    invoke-direct {p0}, Lcom/android/launcher3/compat/z;-><init>()V

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mListeners:Ljava/util/ArrayList;

    .line 71
    iput-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mContext:Landroid/content/Context;

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/bf;->af(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "wallpaper_parsed_colors"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1,"

    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 76
    invoke-static {v0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->aI(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v0

    .line 77
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 78
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/launcher3/compat/y;

    iput-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->Tg:Lcom/android/launcher3/compat/y;

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    if-eq v1, v2, :cond_1

    .line 81
    invoke-static {p1}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->ar(Landroid/content/Context;)I

    move-result v0

    if-eq v1, v0, :cond_2

    .line 82
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->pd()V

    .line 84
    :cond_2
    new-instance v0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$1;-><init>(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.WALLPAPER_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x0

    .line 95
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x1000

    .line 95
    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->permissions:[Landroid/content/pm/PermissionInfo;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_4

    aget-object v3, p1, v2

    .line 98
    iget v4, v3, Landroid/content/pm/PermissionInfo;->protectionLevel:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_3

    .line 99
    iget-object v3, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v1, "WMCompatVL"

    const-string v2, "Unable to get permission info"

    .line 104
    invoke-static {v1, v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    :cond_4
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$2;

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$2;-><init>(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.android.launcher3.compat.WallpaperManagerCompatVL.EXTRACTION_COMPLETE"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->pd()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->aH(Ljava/lang/String;)V

    return-void
.end method

.method private aH(Ljava/lang/String;)V
    .locals 3

    .line 136
    iget-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/bf;->af(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wallpaper_parsed_colors"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 137
    invoke-static {p1}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->aI(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/launcher3/compat/y;

    iput-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->Tg:Lcom/android/launcher3/compat/y;

    .line 138
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/compat/z$a;

    .line 139
    iget-object v1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->Tg:Lcom/android/launcher3/compat/y;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/compat/z$a;->a(Lcom/android/launcher3/compat/y;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static aI(Ljava/lang/String;)Landroid/util/Pair;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Lcom/android/launcher3/compat/y;",
            ">;"
        }
    .end annotation

    const-string v0, ","

    .line 154
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    .line 155
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 156
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 p0, 0x0

    .line 158
    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 161
    :cond_0
    array-length v1, p0

    const/4 v3, 0x0

    if-le v1, v2, :cond_1

    aget-object v1, p0, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 162
    :goto_0
    array-length v2, p0

    const/4 v4, 0x3

    if-le v2, v4, :cond_2

    aget-object v2, p0, v4

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 163
    :goto_1
    array-length v4, p0

    const/4 v5, 0x4

    if-le v4, v5, :cond_3

    aget-object p0, p0, v5

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_2

    :cond_3
    const/4 p0, 0x0

    .line 165
    :goto_2
    new-instance v4, Lcom/android/launcher3/compat/y;

    invoke-direct {v4, v1, v2, p0, v3}, Lcom/android/launcher3/compat/y;-><init>(IIII)V

    invoke-static {v0, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static final ar(Landroid/content/Context;)I
    .locals 1

    .line 144
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 147
    :cond_0
    const-class v0, Landroid/app/WallpaperManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/WallpaperManager;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/WallpaperManager;->getWallpaperId(I)I

    move-result p0

    return p0
.end method

.method static synthetic as(Landroid/content/Context;)I
    .locals 0

    .line 56
    invoke-static {p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->ar(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private pd()V
    .locals 4

    .line 126
    new-instance v0, Landroid/app/job/JobInfo$Builder;

    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mContext:Landroid/content/Context;

    const-class v3, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    const-wide/16 v1, 0x0

    .line 128
    invoke-virtual {v0, v1, v2}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v0

    .line 129
    iget-object v1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mContext:Landroid/content/Context;

    const-string v2, "jobscheduler"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/job/JobScheduler;

    if-eqz v1, :cond_0

    .line 131
    invoke-virtual {v1, v0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/compat/z$a;)V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public aX(I)Lcom/android/launcher3/compat/y;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 117
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->Tg:Lcom/android/launcher3/compat/y;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
