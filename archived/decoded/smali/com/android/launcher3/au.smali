.class public Lcom/android/launcher3/au;
.super Ljava/lang/Object;
.source "Partner.java"


# static fields
.field private static final Ha:Ljava/lang/String; = "com.android.launcher3.action.PARTNER_CUSTOMIZATION"

.field public static final Hb:Ljava/lang/String; = "partner_folder"

.field public static final Hc:Ljava/lang/String; = "partner_wallpapers"

.field public static final Hd:Ljava/lang/String; = "partner_default_layout"

.field public static final He:Ljava/lang/String; = "default_wallpapper_hidden"

.field public static final Hf:Ljava/lang/String; = "system_wallpaper_directory"

.field public static final Hg:Ljava/lang/String; = "requires_first_run_flow"

.field public static final Hh:Ljava/lang/String; = "grid_num_rows"

.field public static final Hi:Ljava/lang/String; = "grid_num_columns"

.field public static final Hj:Ljava/lang/String; = "grid_icon_size_dp"

.field private static Hk:Z = false

.field private static Hl:Lcom/android/launcher3/au; = null

.field static final TAG:Ljava/lang/String; = "Launcher.Partner"


# instance fields
.field private final mPackageName:Ljava/lang/String;

.field private final mResources:Landroid/content/res/Resources;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Landroid/content/res/Resources;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/android/launcher3/au;->mPackageName:Ljava/lang/String;

    .line 76
    iput-object p2, p0, Lcom/android/launcher3/au;->mResources:Landroid/content/res/Resources;

    return-void
.end method

.method public static declared-synchronized b(Landroid/content/pm/PackageManager;)Lcom/android/launcher3/au;
    .locals 3

    const-class v0, Lcom/android/launcher3/au;

    monitor-enter v0

    .line 61
    :try_start_0
    sget-boolean v1, Lcom/android/launcher3/au;->Hk:Z

    if-nez v1, :cond_1

    const-string v1, "com.android.launcher3.action.PARTNER_CUSTOMIZATION"

    .line 62
    invoke-static {v1, p0}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Landroid/content/pm/PackageManager;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 64
    new-instance v1, Lcom/android/launcher3/au;

    iget-object v2, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Landroid/content/res/Resources;

    invoke-direct {v1, v2, p0}, Lcom/android/launcher3/au;-><init>(Ljava/lang/String;Landroid/content/res/Resources;)V

    sput-object v1, Lcom/android/launcher3/au;->Hl:Lcom/android/launcher3/au;

    :cond_0
    const/4 p0, 0x1

    .line 66
    sput-boolean p0, Lcom/android/launcher3/au;->Hk:Z

    .line 68
    :cond_1
    sget-object p0, Lcom/android/launcher3/au;->Hl:Lcom/android/launcher3/au;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 60
    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/y;Landroid/util/DisplayMetrics;)V
    .locals 6

    .line 123
    :try_start_0
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "grid_num_rows"

    const-string v2, "integer"

    .line 124
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 123
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-lez v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 129
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "grid_num_columns"

    const-string v4, "integer"

    .line 130
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 129
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    .line 132
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 135
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "grid_icon_size_dp"

    const-string v4, "dimen"

    .line 136
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 135
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_2

    .line 138
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 139
    invoke-static {v2, p2}, Lcom/android/launcher3/bf;->a(ILandroid/util/DisplayMetrics;)F

    move-result p2
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_2
    const/high16 p2, -0x40800000    # -1.0f

    :goto_1
    if-lez v0, :cond_3

    if-lez v1, :cond_3

    .line 147
    iput v0, p1, Lcom/android/launcher3/y;->numRows:I

    .line 148
    iput v1, p1, Lcom/android/launcher3/y;->numColumns:I

    :cond_3
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_4

    .line 152
    iput p2, p1, Lcom/android/launcher3/y;->yO:F

    :cond_4
    return-void

    :catch_0
    move-exception p1

    const-string p2, "Launcher.Partner"

    const-string v0, "Invalid Partner grid resource!"

    .line 142
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/au;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/android/launcher3/au;->mResources:Landroid/content/res/Resources;

    return-object v0
.end method

.method public md()Z
    .locals 4

    .line 88
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "partner_default_layout"

    const-string v2, "xml"

    .line 89
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 88
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public me()Z
    .locals 4

    .line 94
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "partner_folder"

    const-string v2, "xml"

    .line 95
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 94
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mf()Z
    .locals 4

    .line 100
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "default_wallpapper_hidden"

    const-string v2, "bool"

    .line 101
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 100
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mg()Ljava/io/File;
    .locals 4

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "system_wallpaper_directory"

    const-string v2, "string"

    .line 107
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 106
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public mh()Z
    .locals 4

    .line 112
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "requires_first_run_flow"

    const-string v2, "bool"

    .line 113
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 112
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {p0}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
