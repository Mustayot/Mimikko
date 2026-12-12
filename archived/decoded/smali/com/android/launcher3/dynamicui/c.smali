.class public Lcom/android/launcher3/dynamicui/c;
.super Ljava/lang/Object;
.source "ExtractionUtils.java"


# static fields
.field public static final XF:Ljava/lang/String; = "pref_extractedColors"

.field public static final XG:Ljava/lang/String; = "pref_wallpaperId"

.field private static final XH:F = 2.0f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static I(II)Z
    .locals 3

    const/16 v0, 0xff

    .line 121
    invoke-static {p1, v0}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    .line 122
    invoke-static {p0, p1}, Landroid/support/v4/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide p0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpl-double v2, p0, v0

    if-ltz v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static a(Landroid/app/WallpaperManager;)I
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0x18
    .end annotation

    .line 90
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 91
    invoke-virtual {p0, v0}, Landroid/app/WallpaperManager;->getWallpaperId(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static av(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method public static aw(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method private static ax(Landroid/content/Context;)Z
    .locals 4

    .line 78
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 82
    :cond_0
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 83
    invoke-static {p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p0

    invoke-static {p0}, Lcom/android/launcher3/dynamicui/c;->a(Landroid/app/WallpaperManager;)I

    move-result p0

    const-string v2, "pref_wallpaperId"

    const/4 v3, -0x1

    .line 84
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eq p0, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method static synthetic ay(Landroid/content/Context;)Z
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/android/launcher3/dynamicui/c;->ax(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static b(ILjava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/support/v7/graphics/Palette$Swatch;",
            ">;)Z"
        }
    .end annotation

    .line 109
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/support/v7/graphics/Palette$Swatch;

    .line 110
    invoke-virtual {v3}, Landroid/support/v7/graphics/Palette$Swatch;->getRgb()I

    move-result v4

    invoke-static {p0, v4}, Lcom/android/launcher3/dynamicui/c;->I(II)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 111
    invoke-virtual {v3}, Landroid/support/v7/graphics/Palette$Swatch;->getPopulation()I

    move-result v3

    add-int/2addr v1, v3

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v3}, Landroid/support/v7/graphics/Palette$Swatch;->getPopulation()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    :cond_1
    if-le v1, v2, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static d(Landroid/support/v7/graphics/Palette;)Z
    .locals 1

    .line 95
    invoke-virtual {p0}, Landroid/support/v7/graphics/Palette;->getSwatches()Ljava/util/List;

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {v0, p0}, Lcom/android/launcher3/dynamicui/c;->b(ILjava/util/List;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static e(Landroid/support/v7/graphics/Palette;)Z
    .locals 1

    .line 99
    invoke-virtual {p0}, Landroid/support/v7/graphics/Palette;->getSwatches()Ljava/util/List;

    move-result-object p0

    const/high16 v0, -0x1000000

    invoke-static {v0, p0}, Lcom/android/launcher3/dynamicui/c;->b(ILjava/util/List;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
