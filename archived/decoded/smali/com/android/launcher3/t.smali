.class public Lcom/android/launcher3/t;
.super Ljava/lang/Object;
.source "IconCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/t$e;,
        Lcom/android/launcher3/t$a;,
        Lcom/android/launcher3/t$c;,
        Lcom/android/launcher3/t$f;,
        Lcom/android/launcher3/t$d;,
        Lcom/android/launcher3/t$b;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "Launcher.IconCache"

.field private static final xf:I = 0x32

.field public static final xg:Ljava/lang/String; = "."

.field private static final xh:Z = false

.field private static final xi:I = 0x5

.field static final xj:Ljava/lang/Object;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final qW:Landroid/content/pm/PackageManager;

.field private final xk:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/UserHandle;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final xl:Lcom/android/launcher3/ap;

.field private final xm:Lcom/android/launcher3/v;

.field final xn:Lcom/android/launcher3/compat/s;

.field private final xo:Lcom/android/launcher3/compat/i;

.field private final xp:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/android/launcher3/util/b;",
            "Lcom/android/launcher3/t$b;",
            ">;"
        }
    .end annotation
.end field

.field private final xq:Lcom/android/launcher3/util/j;

.field private final xr:I

.field final xs:Lcom/android/launcher3/t$c;

.field xt:I

.field final xu:Landroid/os/Handler;

.field private final xv:Landroid/graphics/BitmapFactory$Options;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 84
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/t;->xj:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/y;)V
    .locals 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/t;->xk:Ljava/util/HashMap;

    .line 94
    new-instance v0, Lcom/android/launcher3/ap;

    invoke-direct {v0}, Lcom/android/launcher3/ap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/t;->xl:Lcom/android/launcher3/ap;

    .line 101
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    .line 113
    iput-object p1, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    const-string v0, "Launcher.IconCache"

    const-string v1, "in IconCache"

    .line 114
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/t;->qW:Landroid/content/pm/PackageManager;

    .line 116
    iget-object v0, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    .line 117
    iget-object v0, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/t;->xo:Lcom/android/launcher3/compat/i;

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/util/j;->aP(Landroid/content/Context;)Lcom/android/launcher3/util/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/t;->xq:Lcom/android/launcher3/util/j;

    .line 119
    iget v0, p2, Lcom/android/launcher3/y;->yR:I

    iput v0, p0, Lcom/android/launcher3/t;->xr:I

    .line 120
    new-instance v0, Lcom/android/launcher3/t$c;

    iget v1, p2, Lcom/android/launcher3/y;->yQ:I

    invoke-direct {v0, p1, v1}, Lcom/android/launcher3/t$c;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    .line 121
    iget p2, p2, Lcom/android/launcher3/y;->yQ:I

    iput p2, p0, Lcom/android/launcher3/t;->xt:I

    .line 123
    const-class p2, Lcom/android/launcher3/v;

    sget v0, Lcom/android/launcher3/ba$q;->icon_provider_class:I

    invoke-static {p2, p1, v0}, Lcom/android/launcher3/bf;->a(Ljava/lang/Class;Landroid/content/Context;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/v;

    iput-object p1, p0, Lcom/android/launcher3/t;->xm:Lcom/android/launcher3/v;

    .line 125
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/launcher3/t;->xu:Landroid/os/Handler;

    .line 127
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/t;->xv:Landroid/graphics/BitmapFactory$Options;

    .line 130
    iget-object p1, p0, Lcom/android/launcher3/t;->xv:Landroid/graphics/BitmapFactory$Options;

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p2, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    const-string p1, "Launcher.IconCache"

    const-string p2, "end IconCache"

    .line 131
    invoke-static {p1, p2}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 2

    .line 861
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "icon"

    .line 862
    invoke-static {p1}, Lcom/android/launcher3/bf;->i(Landroid/graphics/Bitmap;)[B

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string p1, "icon_low_res"

    .line 863
    invoke-static {p2}, Lcom/android/launcher3/bf;->i(Landroid/graphics/Bitmap;)[B

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string p1, "label"

    .line 865
    invoke-virtual {v0, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "system_state"

    .line 866
    iget-object p2, p0, Lcom/android/launcher3/t;->xm:Lcom/android/launcher3/v;

    invoke-virtual {p2, p4}, Lcom/android/launcher3/v;->ax(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic a(Lcom/android/launcher3/t;)Landroid/content/Context;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private static a(Landroid/database/Cursor;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 1

    .line 881
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object p0

    const/4 p1, 0x0

    .line 883
    :try_start_0
    array-length v0, p0

    invoke-static {p0, p1, v0, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private a(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 142
    :try_start_0
    iget v0, p0, Lcom/android/launcher3/t;->xr:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_0

    goto :goto_1

    .line 147
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/t;->iA()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method private a(Ljava/lang/String;Landroid/os/UserHandle;Z)Lcom/android/launcher3/t$b;
    .locals 12

    .line 661
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 662
    invoke-static {p1, p2}, Lcom/android/launcher3/t;->e(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/launcher3/util/b;

    move-result-object v0

    .line 663
    iget-object v1, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/t$b;

    if-eqz v1, :cond_0

    .line 665
    iget-boolean v2, v1, Lcom/android/launcher3/t$b;->xD:Z

    if-eqz v2, :cond_6

    if-nez p3, :cond_6

    .line 666
    :cond_0
    new-instance v1, Lcom/android/launcher3/t$b;

    invoke-direct {v1}, Lcom/android/launcher3/t$b;-><init>()V

    const/4 v2, 0x1

    .line 670
    invoke-direct {p0, v0, v1, p3}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/util/b;Lcom/android/launcher3/t$b;Z)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_5

    .line 672
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    const/16 v3, 0x2000

    .line 674
    :goto_0
    iget-object v5, p0, Lcom/android/launcher3/t;->qW:Landroid/content/pm/PackageManager;

    invoke-virtual {v5, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v9

    .line 675
    iget-object v3, v9, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_4

    .line 682
    iget-object v5, p0, Lcom/android/launcher3/t;->xm:Lcom/android/launcher3/v;

    iget-object v6, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    .line 683
    invoke-virtual {v5, v6, v3}, Lcom/android/launcher3/v;->a(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget-object v6, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    iget v7, v3, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 682
    invoke-static {v5, p2, v6, v7}, Lcom/android/launcher3/graphics/LauncherIcons;->createBadgedIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 685
    iget-object v6, p0, Lcom/android/launcher3/t;->xq:Lcom/android/launcher3/util/j;

    invoke-virtual {v6, v3}, Lcom/android/launcher3/util/j;->b(Landroid/content/pm/ApplicationInfo;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 686
    iget-object v6, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    sget v7, Lcom/android/launcher3/ba$h;->ic_instant_app_badge:I

    .line 687
    invoke-virtual {v6, v7}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iget-object v7, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    .line 686
    invoke-static {v5, v6, v7}, Lcom/android/launcher3/graphics/LauncherIcons;->badgeWithDrawable(Landroid/graphics/Bitmap;Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 689
    :cond_2
    invoke-direct {p0, v5}, Lcom/android/launcher3/t;->e(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 690
    iget-object v7, p0, Lcom/android/launcher3/t;->qW:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v7}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    .line 691
    iget-object v3, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    iget-object v7, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    invoke-virtual {v3, v7, p2}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, v1, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    if-eqz p3, :cond_3

    move-object v3, v6

    goto :goto_1

    :cond_3
    move-object v3, v5

    .line 692
    :goto_1
    iput-object v3, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    .line 693
    iput-boolean p3, v1, Lcom/android/launcher3/t$b;->xD:Z

    .line 697
    iget-object p3, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    .line 698
    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, v5, v6, p3, p1}, Lcom/android/launcher3/t;->a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v7

    .line 699
    iget-object v8, v0, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    iget-object p1, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    .line 700
    invoke-virtual {p1, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v10

    move-object v6, p0

    .line 699
    invoke-direct/range {v6 .. v11}, Lcom/android/launcher3/t;->a(Landroid/content/ContentValues;Landroid/content/ComponentName;Landroid/content/pm/PackageInfo;J)V

    goto :goto_2

    .line 677
    :cond_4
    new-instance p1, Landroid/content/pm/PackageManager$NameNotFoundException;

    const-string p2, "ApplicationInfo is null"

    invoke-direct {p1, p2}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v2, 0x0

    :cond_5
    :goto_2
    if-eqz v2, :cond_6

    .line 710
    iget-object p1, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    return-object v1
.end method

.method private a(Landroid/content/ContentValues;Landroid/content/ComponentName;Landroid/content/pm/PackageInfo;J)V
    .locals 1

    const-string v0, "componentName"

    .line 407
    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "profileId"

    .line 408
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p2, "lastUpdated"

    .line 409
    iget-wide p4, p3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p2, "version"

    .line 410
    iget p3, p3, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 411
    iget-object p2, p0, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/t$c;->e(Landroid/content/ContentValues;)V

    return-void
.end method

.method private a(Landroid/os/UserHandle;Ljava/util/List;Ljava/util/Set;)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/compat/f;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    .line 286
    iget-object v1, v8, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v3

    .line 287
    iget-object v1, v8, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 288
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const/16 v2, 0x2000

    .line 289
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 290
    iget-object v6, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 293
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 294
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/compat/f;

    .line 295
    invoke-virtual {v6}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v1, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 298
    :cond_1
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 299
    new-instance v7, Ljava/util/Stack;

    invoke-direct {v7}, Ljava/util/Stack;-><init>()V

    .line 303
    :try_start_0
    iget-object v9, v8, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    const-string v10, "rowid"

    const-string v11, "componentName"

    const-string v12, "lastUpdated"

    const-string v13, "version"

    const-string v14, "system_state"

    filled-new-array {v10, v11, v12, v13, v14}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "profileId = ? "

    const/4 v12, 0x1

    new-array v12, v12, [Ljava/lang/String;

    const/4 v13, 0x0

    .line 308
    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 303
    invoke-virtual {v9, v10, v11, v12}, Lcom/android/launcher3/t$c;->a([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v10, "componentName"

    .line 310
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    const-string v11, "lastUpdated"

    .line 311
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    const-string v12, "version"

    .line 312
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    const-string v13, "rowid"

    .line 313
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    const-string v14, "system_state"

    .line 314
    invoke-interface {v9, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 316
    :goto_2
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_8

    .line 317
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 318
    invoke-static {v15}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v15

    .line 319
    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/PackageInfo;

    if-nez v6, :cond_3

    .line 321
    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    move/from16 v16, v10

    move-object/from16 v10, p3

    invoke-interface {v10, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 322
    invoke-virtual {v8, v15, v0}, Lcom/android/launcher3/t;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 323
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_3
    move/from16 v10, v16

    goto :goto_2

    :cond_3
    move/from16 v16, v10

    .line 327
    iget-object v10, v6, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v10, v10, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v17, 0x1000000

    and-int v10, v10, v17

    if-eqz v10, :cond_4

    goto :goto_3

    .line 332
    :cond_4
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    .line 333
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    .line 334
    invoke-virtual {v1, v15}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v19

    move/from16 v20, v11

    move-object/from16 v11, v19

    check-cast v11, Lcom/android/launcher3/compat/f;

    move/from16 v21, v12

    .line 335
    iget v12, v6, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v10, v12, :cond_5

    move-wide/from16 v22, v3

    :try_start_2
    iget-wide v3, v6, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v10, v17, v3

    if-nez v10, :cond_6

    .line 336
    invoke-interface {v9, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v8, Lcom/android/launcher3/t;->xm:Lcom/android/launcher3/v;

    iget-object v6, v6, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 337
    invoke-virtual {v4, v6}, Lcom/android/launcher3/v;->ax(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 336
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_5

    :cond_5
    move-wide/from16 v22, v3

    :cond_6
    if-nez v11, :cond_7

    .line 341
    invoke-virtual {v8, v15, v0}, Lcom/android/launcher3/t;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 342
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 344
    :cond_7
    invoke-virtual {v7, v11}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_4
    move/from16 v10, v16

    move/from16 v11, v20

    move/from16 v12, v21

    move-wide/from16 v3, v22

    goto/16 :goto_2

    :cond_8
    move-wide/from16 v22, v3

    if-eqz v9, :cond_9

    .line 352
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    move-wide/from16 v22, v3

    :goto_5
    move-object v6, v9

    goto :goto_6

    :catchall_1
    move-exception v0

    const/4 v9, 0x0

    goto :goto_8

    :catch_2
    move-exception v0

    move-wide/from16 v22, v3

    const/4 v6, 0x0

    :goto_6
    :try_start_3
    const-string v3, "Launcher.IconCache"

    const-string v4, "Error reading icon cache"

    .line 348
    invoke-static {v3, v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v6, :cond_9

    .line 352
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 355
    :cond_9
    :goto_7
    invoke-virtual {v2}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 356
    iget-object v0, v8, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    const-string v3, "rowid"

    .line 357
    invoke-static {v3, v2}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 356
    invoke-virtual {v0, v2, v3}, Lcom/android/launcher3/t$c;->a(Ljava/lang/String;[Ljava/lang/String;)V

    .line 361
    :cond_a
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v7}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 362
    :cond_b
    new-instance v6, Ljava/util/Stack;

    invoke-direct {v6}, Ljava/util/Stack;-><init>()V

    .line 363
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/Stack;->addAll(Ljava/util/Collection;)Z

    .line 364
    new-instance v0, Lcom/android/launcher3/t$f;

    move-object v1, v0

    move-object/from16 v2, p0

    move-wide/from16 v3, v22

    invoke-direct/range {v1 .. v7}, Lcom/android/launcher3/t$f;-><init>(Lcom/android/launcher3/t;JLjava/util/HashMap;Ljava/util/Stack;Ljava/util/Stack;)V

    .line 365
    invoke-virtual {v0}, Lcom/android/launcher3/t$f;->iD()V

    :cond_c
    return-void

    :catchall_2
    move-exception v0

    move-object v9, v6

    :goto_8
    if-eqz v9, :cond_d

    .line 352
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 354
    :cond_d
    throw v0
.end method

.method private declared-synchronized a(Lcom/android/launcher3/ab;Lcom/android/launcher3/util/w;ZZ)V
    .locals 6
    .param p1    # Lcom/android/launcher3/ab;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/util/w;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/ab;",
            "Lcom/android/launcher3/util/w<",
            "Lcom/android/launcher3/compat/f;",
            ">;ZZ)V"
        }
    .end annotation

    monitor-enter p0

    .line 491
    :try_start_0
    invoke-virtual {p1}, Lcom/android/launcher3/ab;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    iget-object v3, p1, Lcom/android/launcher3/ab;->yl:Landroid/os/UserHandle;

    move-object v0, p0

    move-object v2, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/t;->a(Landroid/content/ComponentName;Lcom/android/launcher3/util/w;Landroid/os/UserHandle;ZZ)Lcom/android/launcher3/t$b;

    move-result-object p2

    .line 493
    invoke-direct {p0, p2, p1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t$b;Lcom/android/launcher3/ab;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 494
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 490
    monitor-exit p0

    throw p1
.end method

.method private a(Lcom/android/launcher3/t$b;Lcom/android/launcher3/ab;)V
    .locals 1

    .line 507
    iget-object v0, p1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/android/launcher3/ab;->title:Ljava/lang/CharSequence;

    .line 508
    iget-object v0, p1, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    iput-object v0, p2, Lcom/android/launcher3/ab;->xC:Ljava/lang/CharSequence;

    .line 509
    iget-object v0, p1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object v0, p2, Lcom/android/launcher3/ab;->yl:Landroid/os/UserHandle;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    :goto_0
    iput-object v0, p2, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    .line 510
    iget-boolean p1, p1, Lcom/android/launcher3/t$b;->xD:Z

    iput-boolean p1, p2, Lcom/android/launcher3/ab;->zj:Z

    .line 512
    instance-of p1, p2, Lcom/android/launcher3/e;

    if-eqz p1, :cond_1

    .line 513
    move-object p1, p2

    check-cast p1, Lcom/android/launcher3/e;

    iget-object p2, p2, Lcom/android/launcher3/ab;->title:Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/e;->aw(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private a(Lcom/android/launcher3/util/b;Lcom/android/launcher3/t$b;Z)Z
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 719
    :try_start_0
    iget-object v2, p0, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    if-eqz p3, :cond_0

    const-string v5, "icon_low_res"

    goto :goto_0

    :cond_0
    const-string v5, "icon"

    :goto_0
    aput-object v5, v4, v1

    const-string v5, "label"

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "componentName = ? AND profileId = ?"

    new-array v3, v3, [Ljava/lang/String;

    iget-object v7, p1, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    .line 723
    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v1

    iget-object v7, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    iget-object v8, p1, Lcom/android/launcher3/util/b;->yl:Landroid/os/UserHandle;

    .line 724
    invoke-virtual {v7, v8}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v6

    .line 719
    invoke-virtual {v2, v4, v5, v3}, Lcom/android/launcher3/t$c;->a([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 725
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_4

    if-eqz p3, :cond_1

    .line 726
    iget-object v0, p0, Lcom/android/launcher3/t;->xv:Landroid/graphics/BitmapFactory$Options;

    :cond_1
    invoke-static {v2, v1, v0}, Lcom/android/launcher3/t;->a(Landroid/database/Cursor;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p2, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    .line 727
    iput-boolean p3, p2, Lcom/android/launcher3/t$b;->xD:Z

    .line 728
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    .line 729
    iget-object p3, p2, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    if-nez p3, :cond_2

    const-string p1, ""

    .line 730
    iput-object p1, p2, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    const-string p1, ""

    .line 731
    iput-object p1, p2, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    goto :goto_1

    .line 733
    :cond_2
    iget-object p3, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    iget-object v0, p2, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    iget-object p1, p1, Lcom/android/launcher3/util/b;->yl:Landroid/os/UserHandle;

    invoke-virtual {p3, v0, p1}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p2, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v2, :cond_3

    .line 742
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_3
    return v6

    :cond_4
    if-eqz v2, :cond_5

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_3

    :catchall_0
    move-exception p1

    move-object v0, v2

    goto :goto_4

    :catch_0
    move-exception p1

    move-object v0, v2

    goto :goto_2

    :catchall_1
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    :goto_2
    :try_start_2
    const-string p2, "Launcher.IconCache"

    const-string p3, "Error reading icon cache"

    .line 739
    invoke-static {p2, p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_5

    .line 742
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_5
    :goto_3
    return v1

    :goto_4
    if-eqz v0, :cond_6

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 744
    :cond_6
    throw p1
.end method

.method static synthetic b(Lcom/android/launcher3/t;)Lcom/android/launcher3/compat/i;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/launcher3/t;->xo:Lcom/android/launcher3/compat/i;

    return-object p0
.end method

.method private b(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 4

    .line 218
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 219
    iget-object v1, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/util/b;

    .line 220
    iget-object v3, v2, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/android/launcher3/util/b;->yl:Landroid/os/UserHandle;

    .line 221
    invoke-virtual {v3, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 222
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 225
    :cond_1
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/util/b;

    .line 226
    iget-object v0, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    return-void
.end method

.method private e(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 3

    .line 876
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x5

    .line 877
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x5

    const/4 v2, 0x1

    .line 875
    invoke-static {p1, v0, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private static e(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/launcher3/util/b;
    .locals 3

    .line 651
    new-instance v0, Landroid/content/ComponentName;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    new-instance p0, Lcom/android/launcher3/util/b;

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    return-object p0
.end method

.method private iA()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 135
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    sget-boolean v1, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v1, :cond_0

    const v1, 0x1080093

    goto :goto_0

    :cond_0
    const/high16 v1, 0x10d0000

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/t;->a(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/graphics/Bitmap;
    .locals 6

    .line 197
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    .line 199
    invoke-virtual {p0, p2}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/t;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object p1

    .line 202
    invoke-static {p1}, Lcom/android/launcher3/util/w;->of(Ljava/lang/Object;)Lcom/android/launcher3/util/w;

    move-result-object v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/t;->a(Landroid/content/ComponentName;Lcom/android/launcher3/util/w;Landroid/os/UserHandle;ZZ)Lcom/android/launcher3/t$b;

    move-result-object p1

    .line 204
    iget-object p1, p1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method protected a(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;
    .locals 3

    .line 192
    invoke-direct {p0}, Lcom/android/launcher3/t;->iA()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 193
    iget-object v1, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    const/16 v2, 0x1a

    invoke-static {v0, p1, v1, v2}, Lcom/android/launcher3/graphics/LauncherIcons;->createBadgedIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 168
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/t;->qW:Landroid/content/pm/PackageManager;

    iget-object v1, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {p1}, Landroid/content/pm/ActivityInfo;->getIconResource()I

    move-result p1

    if-eqz p1, :cond_0

    .line 176
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/t;->a(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 180
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/t;->iA()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/android/launcher3/compat/f;Z)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 188
    iget-object v0, p0, Lcom/android/launcher3/t;->xm:Lcom/android/launcher3/v;

    iget-object v1, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/android/launcher3/t;->xr:I

    invoke-virtual {v0, v1, p1, v2, p2}, Lcom/android/launcher3/v;->a(Landroid/content/Context;Lcom/android/launcher3/compat/f;IZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method protected a(Landroid/content/ComponentName;Lcom/android/launcher3/util/w;Landroid/os/UserHandle;ZZ)Lcom/android/launcher3/t$b;
    .locals 4
    .param p1    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/util/w;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ComponentName;",
            "Lcom/android/launcher3/util/w<",
            "Lcom/android/launcher3/compat/f;",
            ">;",
            "Landroid/os/UserHandle;",
            "ZZ)",
            "Lcom/android/launcher3/t$b;"
        }
    .end annotation

    .line 557
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 558
    new-instance v0, Lcom/android/launcher3/util/b;

    invoke-direct {v0, p1, p3}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 559
    iget-object v1, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/t$b;

    if-eqz v1, :cond_0

    .line 560
    iget-boolean v2, v1, Lcom/android/launcher3/t$b;->xD:Z

    if-eqz v2, :cond_6

    if-nez p5, :cond_6

    .line 561
    :cond_0
    new-instance v1, Lcom/android/launcher3/t$b;

    invoke-direct {v1}, Lcom/android/launcher3/t$b;-><init>()V

    .line 562
    iget-object v2, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    .line 569
    invoke-direct {p0, v0, v1, p5}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/util/b;Lcom/android/launcher3/t$b;Z)Z

    move-result p5

    const/4 v0, 0x0

    if-eqz p5, :cond_1

    const/4 p5, 0x0

    goto :goto_0

    .line 570
    :cond_1
    invoke-virtual {p2}, Lcom/android/launcher3/util/w;->get()Ljava/lang/Object;

    move-result-object p5

    move-object v2, p5

    check-cast v2, Lcom/android/launcher3/compat/f;

    const/4 p5, 0x1

    if-eqz v2, :cond_2

    .line 575
    invoke-virtual {p0, v2}, Lcom/android/launcher3/t;->b(Lcom/android/launcher3/compat/f;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v2}, Lcom/android/launcher3/compat/f;->oL()Lcom/android/launcher3/compat/r;

    move-result-object p4

    invoke-virtual {p4}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object p4

    iget-object v0, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    .line 576
    invoke-virtual {p2}, Lcom/android/launcher3/util/w;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/compat/f;

    invoke-virtual {v3}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 574
    invoke-static {p1, p4, v0, v3}, Lcom/android/launcher3/graphics/LauncherIcons;->createBadgedIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_2
    if-eqz p4, :cond_3

    .line 580
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 579
    invoke-direct {p0, p1, p3, v0}, Lcom/android/launcher3/t;->a(Ljava/lang/String;Landroid/os/UserHandle;Z)Lcom/android/launcher3/t$b;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 584
    iget-object p4, p1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    iput-object p4, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    .line 585
    iget-object p4, p1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    iput-object p4, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    .line 586
    iget-object p1, p1, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    iput-object p1, v1, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    .line 589
    :cond_3
    iget-object p1, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    if-nez p1, :cond_4

    .line 592
    invoke-virtual {p0, p3}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    .line 597
    :cond_4
    :goto_0
    iget-object p1, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    if-nez v2, :cond_5

    if-nez p5, :cond_5

    .line 599
    invoke-virtual {p2}, Lcom/android/launcher3/util/w;->get()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/android/launcher3/compat/f;

    :cond_5
    if-eqz v2, :cond_6

    .line 603
    invoke-virtual {v2}, Lcom/android/launcher3/compat/f;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    .line 604
    iget-object p1, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    iget-object p2, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1, p2, p3}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v1, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    :cond_6
    return-object v1
.end method

.method public a(Lcom/android/launcher3/t$e;Lcom/android/launcher3/ab;)Lcom/android/launcher3/t$d;
    .locals 1

    .line 420
    new-instance v0, Lcom/android/launcher3/t$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/launcher3/t$1;-><init>(Lcom/android/launcher3/t;Lcom/android/launcher3/ab;Lcom/android/launcher3/t$e;)V

    .line 438
    iget-object p1, p0, Lcom/android/launcher3/t;->xu:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 439
    new-instance p1, Lcom/android/launcher3/t$d;

    iget-object p2, p0, Lcom/android/launcher3/t;->xu:Landroid/os/Handler;

    invoke-direct {p1, v0, p2}, Lcom/android/launcher3/t$d;-><init>(Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-object p1
.end method

.method public declared-synchronized a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V
    .locals 1

    monitor-enter p0

    .line 463
    :try_start_0
    invoke-static {p2}, Lcom/android/launcher3/util/w;->of(Ljava/lang/Object;)Lcom/android/launcher3/util/w;

    move-result-object p2

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/util/w;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 464
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 462
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Lcom/android/launcher3/ab;Z)V
    .locals 3

    monitor-enter p0

    .line 473
    :try_start_0
    invoke-virtual {p1}, Lcom/android/launcher3/ab;->iQ()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    .line 474
    iget-object p2, p1, Lcom/android/launcher3/ab;->yl:Landroid/os/UserHandle;

    invoke-virtual {p0, p2}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p1, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    const-string p2, ""

    .line 475
    iput-object p2, p1, Lcom/android/launcher3/ab;->title:Ljava/lang/CharSequence;

    const-string p2, ""

    .line 476
    iput-object p2, p1, Lcom/android/launcher3/ab;->xC:Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 477
    iput-boolean p2, p1, Lcom/android/launcher3/ab;->zj:Z

    goto :goto_0

    .line 479
    :cond_0
    new-instance v0, Lcom/android/launcher3/t$a;

    invoke-virtual {p1}, Lcom/android/launcher3/ab;->getIntent()Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p1, Lcom/android/launcher3/ab;->yl:Landroid/os/UserHandle;

    invoke-direct {v0, p0, v1, v2}, Lcom/android/launcher3/t$a;-><init>(Lcom/android/launcher3/t;Landroid/content/Intent;Landroid/os/UserHandle;)V

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/util/w;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 482
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 472
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized a(Lcom/android/launcher3/compat/f;Landroid/content/pm/PackageInfo;JZ)V
    .locals 9

    monitor-enter p0

    .line 377
    :try_start_0
    new-instance v0, Lcom/android/launcher3/util/b;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->oL()Lcom/android/launcher3/compat/r;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    const/4 v1, 0x0

    if-nez p5, :cond_1

    .line 380
    iget-object p5, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/android/launcher3/t$b;

    if-eqz p5, :cond_1

    .line 382
    iget-boolean v2, p5, Lcom/android/launcher3/t$b;->xD:Z

    if-nez v2, :cond_1

    iget-object v2, p5, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p5

    :cond_1
    :goto_0
    if-nez v1, :cond_2

    .line 387
    new-instance v1, Lcom/android/launcher3/t$b;

    invoke-direct {v1}, Lcom/android/launcher3/t$b;-><init>()V

    .line 388
    invoke-virtual {p0, p1}, Lcom/android/launcher3/t;->b(Lcom/android/launcher3/compat/f;)Landroid/graphics/drawable/Drawable;

    move-result-object p5

    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->oL()Lcom/android/launcher3/compat/r;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    .line 389
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 388
    invoke-static {p5, v2, v3, v4}, Lcom/android/launcher3/graphics/LauncherIcons;->createBadgedIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p5

    iput-object p5, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    .line 391
    :cond_2
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getLabel()Ljava/lang/CharSequence;

    move-result-object p5

    iput-object p5, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    .line 392
    iget-object p5, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    iget-object v2, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->oL()Lcom/android/launcher3/compat/r;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {p5, v2, v3}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p5

    iput-object p5, v1, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    .line 393
    iget-object p5, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {p5, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    iget-object p5, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    invoke-direct {p0, p5}, Lcom/android/launcher3/t;->e(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p5

    .line 396
    iget-object v0, v1, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    iget-object v1, v1, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 397
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 396
    invoke-direct {p0, v0, p5, v1, v2}, Lcom/android/launcher3/t;->a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v4

    .line 398
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    move-object v3, p0

    move-object v6, p2

    move-wide v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/android/launcher3/t;->a(Landroid/content/ContentValues;Landroid/content/ComponentName;Landroid/content/pm/PackageInfo;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 399
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 376
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Lcom/android/launcher3/model/l;Z)V
    .locals 2

    monitor-enter p0

    .line 501
    :try_start_0
    iget-object v0, p1, Lcom/android/launcher3/model/l;->packageName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    invoke-direct {p0, v0, v1, p2}, Lcom/android/launcher3/t;->a(Ljava/lang/String;Landroid/os/UserHandle;Z)Lcom/android/launcher3/t$b;

    move-result-object p2

    .line 503
    invoke-direct {p0, p2, p1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t$b;Lcom/android/launcher3/ab;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 504
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 500
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/os/UserHandle;Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V
    .locals 1

    monitor-enter p0

    .line 630
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/t;->b(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 632
    invoke-static {p1, p2}, Lcom/android/launcher3/t;->e(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/launcher3/util/b;

    move-result-object p1

    .line 633
    iget-object p2, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/t$b;

    if-nez p2, :cond_0

    .line 637
    new-instance p2, Lcom/android/launcher3/t$b;

    invoke-direct {p2}, Lcom/android/launcher3/t$b;-><init>()V

    .line 639
    :cond_0
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 640
    iput-object p4, p2, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    :cond_1
    if-eqz p3, :cond_2

    .line 643
    iget-object v0, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    invoke-static {p3, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p3

    iput-object p3, p2, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    .line 645
    :cond_2
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    iget-object p3, p2, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_3

    .line 646
    iget-object p3, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {p3, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 648
    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 629
    monitor-exit p0

    throw p1
.end method

.method public a(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Z
    .locals 1

    .line 525
    iget-object v0, p0, Lcom/android/launcher3/t;->xk:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public declared-synchronized b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;
    .locals 2

    monitor-enter p0

    .line 518
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/t;->xk:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 519
    iget-object v0, p0, Lcom/android/launcher3/t;->xk:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/t;->a(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/t;->xk:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 517
    monitor-exit p0

    throw p1
.end method

.method public b(Lcom/android/launcher3/compat/f;)Landroid/graphics/drawable/Drawable;
    .locals 1

    const/4 v0, 0x1

    .line 184
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/compat/f;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized b(Landroid/content/ComponentName;Landroid/os/UserHandle;)V
    .locals 2

    monitor-enter p0

    .line 211
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    new-instance v1, Lcom/android/launcher3/util/b;

    invoke-direct {v1, p1, p2}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 210
    monitor-exit p0

    throw p1
.end method

.method public b(Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lcom/android/launcher3/t;->xu:Landroid/os/Handler;

    sget-object v1, Lcom/android/launcher3/t;->xj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 262
    iget-object v0, p0, Lcom/android/launcher3/t;->xm:Lcom/android/launcher3/v;

    invoke-virtual {v0}, Lcom/android/launcher3/v;->iE()V

    .line 263
    iget-object v0, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 265
    iget-object v2, p0, Lcom/android/launcher3/t;->xo:Lcom/android/launcher3/compat/i;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 268
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    .line 274
    :cond_0
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, p1

    goto :goto_1

    .line 275
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    .line 274
    :goto_1
    invoke-direct {p0, v1, v2, v3}, Lcom/android/launcher3/t;->a(Landroid/os/UserHandle;Ljava/util/List;Ljava/util/Set;)V

    goto :goto_0

    :cond_2
    :goto_2
    return-void

    :cond_3
    return-void
.end method

.method public c(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 529
    iget v5, p0, Lcom/android/launcher3/t;->xt:I

    .line 530
    invoke-static {}, Ldef/bfl;->aty()Ldef/bfl;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    move-object v3, p1

    move v4, v5

    invoke-virtual/range {v0 .. v5}, Ldef/bfl;->a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 532
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 533
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1

    :cond_0
    return-object p1
.end method

.method public declared-synchronized c(Lcom/android/launcher3/e;)V
    .locals 6

    monitor-enter p0

    .line 449
    :try_start_0
    iget-object v1, p1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    const/4 v0, 0x0

    .line 450
    invoke-static {v0}, Lcom/android/launcher3/util/w;->of(Ljava/lang/Object;)Lcom/android/launcher3/util/w;

    move-result-object v2

    iget-object v3, p1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    const/4 v4, 0x0

    iget-boolean v5, p1, Lcom/android/launcher3/e;->zj:Z

    move-object v0, p0

    .line 449
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/t;->a(Landroid/content/ComponentName;Lcom/android/launcher3/util/w;Landroid/os/UserHandle;ZZ)Lcom/android/launcher3/t$b;

    move-result-object v0

    .line 452
    iget-object v1, v0, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/android/launcher3/t$b;->xB:Landroid/graphics/Bitmap;

    iget-object v2, p1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/t;->a(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 453
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t$b;Lcom/android/launcher3/ab;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 448
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized c(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 10

    monitor-enter p0

    .line 234
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/t;->d(Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    :try_start_1
    iget-object v0, p0, Lcom/android/launcher3/t;->qW:Landroid/content/pm/PackageManager;

    const/16 v1, 0x2000

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 238
    iget-object v1, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v1, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v8

    .line 239
    iget-object v1, p0, Lcom/android/launcher3/t;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {v1, p1, p2}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Lcom/android/launcher3/compat/f;

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, v0

    move-wide v5, v8

    .line 240
    invoke-virtual/range {v2 .. v7}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/compat/f;Landroid/content/pm/PackageInfo;JZ)V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    const-string p2, "Launcher.IconCache"

    const-string v0, "Package not found"

    .line 243
    invoke-static {p2, v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 245
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 233
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized clear()V
    .locals 1

    monitor-enter p0

    .line 612
    :try_start_0
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 613
    iget-object v0, p0, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    invoke-virtual {v0}, Lcom/android/launcher3/t$c;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 614
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 611
    monitor-exit p0

    throw v0
.end method

.method public d(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    .line 540
    iget v5, p0, Lcom/android/launcher3/t;->xt:I

    .line 541
    invoke-static {}, Ldef/bfl;->aty()Ldef/bfl;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/t;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    move-object v3, p1

    move v4, v5

    invoke-virtual/range {v0 .. v5}, Ldef/bfl;->a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 542
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    return-object p1
.end method

.method public declared-synchronized d(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 6

    monitor-enter p0

    .line 251
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/t;->b(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 252
    iget-object v0, p0, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    .line 253
    iget-object p2, p0, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    const-string v2, "componentName LIKE ? AND profileId = ?"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/%"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    const/4 p1, 0x1

    .line 255
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, p1

    .line 253
    invoke-virtual {p2, v2, v3}, Lcom/android/launcher3/t$c;->a(Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 256
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 250
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized iB()V
    .locals 1

    monitor-enter p0

    .line 617
    :try_start_0
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 618
    iget-object v0, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    .line 619
    iget-object v0, p0, Lcom/android/launcher3/t;->xp:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 621
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/t;->xs:Lcom/android/launcher3/t$c;

    invoke-virtual {v0}, Lcom/android/launcher3/t$c;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 622
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 616
    monitor-exit p0

    throw v0
.end method

.method public k(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/t;->qW:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 159
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/t;->a(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 162
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/t;->iA()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method
