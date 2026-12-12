.class public Lcom/android/launcher3/at;
.super Ljava/lang/Object;
.source "PaletteUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 5

    .line 99
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int v0, v0, v1

    if-le v0, p1, :cond_0

    int-to-double v1, p1

    int-to-double v3, v0

    .line 101
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    :goto_0
    const-wide/16 v2, 0x0

    cmpg-double p1, v0, v2

    if-gtz p1, :cond_1

    return-object p0

    .line 110
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p1, v2

    .line 111
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v1, 0x0

    .line 109
    invoke-static {p0, p1, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static aa(Landroid/content/Context;)Lcom/android/launcher3/bg;
    .locals 7

    const-string v0, "getWallpaperPartMode"

    .line 22
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 23
    invoke-static {p0}, Ldef/bhw;->gv(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 24
    invoke-static {v0}, Ldef/bhw;->E(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    .line 26
    invoke-static {}, Lcom/android/launcher3/bg;->mA()Lcom/android/launcher3/bg;

    move-result-object p0

    return-object p0

    .line 28
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$g;->status_bar_height:I

    .line 29
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 30
    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 32
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v3, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 33
    invoke-static {v2}, Lcom/android/launcher3/at;->g(Landroid/graphics/Bitmap;)Z

    move-result v4

    .line 34
    invoke-static {v2}, Ldef/bgq;->F(Landroid/graphics/Bitmap;)V

    const-string v2, "PaletteUtils"

    .line 35
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getWallpaperPartMode statusMode is darkMode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v2, Lcom/android/launcher3/ba$g;->workspace_top_menu_size:I

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p0

    add-int v2, v1, p0

    .line 38
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-gt v2, v5, :cond_2

    .line 39
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v0, v3, v1, v2, p0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 40
    invoke-static {p0}, Lcom/android/launcher3/at;->g(Landroid/graphics/Bitmap;)Z

    move-result v3

    .line 41
    invoke-static {p0}, Ldef/bgq;->F(Landroid/graphics/Bitmap;)V

    const-string p0, "PaletteUtils"

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getWallpaperPartMode topMode is darkMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_2
    invoke-static {v0}, Ldef/bgq;->F(Landroid/graphics/Bitmap;)V

    const-string p0, "getWallpaperPartMode"

    .line 45
    invoke-static {p0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 46
    new-instance p0, Lcom/android/launcher3/bg;

    invoke-direct {p0, v4, v3}, Lcom/android/launcher3/bg;-><init>(ZZ)V

    return-object p0
.end method

.method private static f(Landroid/graphics/Bitmap;)I
    .locals 19
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x0L
        to = 0x1L
    .end annotation

    const v0, 0x9c40

    move-object/from16 v1, p0

    .line 54
    invoke-static {v1, v0}, Lcom/android/launcher3/at;->a(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    return v2

    .line 59
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 60
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    mul-int v5, v4, v3

    .line 61
    div-int/lit8 v5, v5, 0x5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_0
    if-ge v7, v4, :cond_4

    move v10, v9

    move v9, v8

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v3, :cond_3

    .line 68
    invoke-virtual {v0, v7, v8}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v11

    .line 69
    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v12

    int-to-double v12, v12

    const-wide v14, 0x3fd3333333333333L    # 0.3

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v12, v12, v14

    .line 70
    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v14

    int-to-double v14, v14

    const-wide v16, 0x3fe2e147ae147ae1L    # 0.59

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v14, v14, v16

    .line 71
    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v11

    move/from16 v18, v3

    int-to-double v2, v11

    const-wide v16, 0x3fbc28f5c28f5c29L    # 0.11

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v16

    add-double/2addr v12, v14

    add-double/2addr v12, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    cmpg-double v11, v12, v2

    if-gez v11, :cond_2

    add-int/lit8 v9, v9, 0x1

    if-le v9, v5, :cond_1

    const/4 v10, 0x1

    :cond_1
    mul-int/lit8 v2, v5, 0x2

    if-le v9, v2, :cond_2

    move v8, v9

    const/4 v9, 0x0

    goto :goto_2

    :cond_2
    add-int/lit8 v8, v8, 0x1

    move/from16 v3, v18

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    move/from16 v18, v3

    move v8, v9

    move v9, v10

    :goto_2
    add-int/lit8 v7, v7, 0x1

    move/from16 v3, v18

    const/4 v2, 0x1

    goto :goto_0

    .line 87
    :cond_4
    invoke-static {v0}, Ldef/bgq;->F(Landroid/graphics/Bitmap;)V

    .line 88
    invoke-static/range {p0 .. p0}, Ldef/bgq;->F(Landroid/graphics/Bitmap;)V

    return v9
.end method

.method private static g(Landroid/graphics/Bitmap;)Z
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/android/launcher3/at;->f(Landroid/graphics/Bitmap;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
