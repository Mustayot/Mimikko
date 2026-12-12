.class public Lcom/android/launcher3/graphics/IconPalette;
.super Ljava/lang/Object;
.source "IconPalette.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final MIN_PRELOAD_COLOR_LIGHTNESS:F = 0.6f

.field private static final MIN_PRELOAD_COLOR_SATURATION:F = 0.2f

.field private static final TAG:Ljava/lang/String; = "IconPalette"

.field private static sBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

.field private static sFolderBadgePalette:Lcom/android/launcher3/graphics/IconPalette;


# instance fields
.field public final backgroundColor:I

.field public final backgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

.field public final dominantColor:I

.field public final saturatedBackgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

.field public final secondaryColor:I

.field public final textColor:I


# direct methods
.method private constructor <init>(IZ)V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/android/launcher3/graphics/IconPalette;->dominantColor:I

    if-eqz p2, :cond_0

    .line 56
    iget p1, p0, Lcom/android/launcher3/graphics/IconPalette;->dominantColor:I

    const v0, 0x3f5eb852    # 0.87f

    invoke-static {p1, v0}, Lcom/android/launcher3/graphics/IconPalette;->getMutedColor(IF)I

    move-result p1

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/android/launcher3/graphics/IconPalette;->dominantColor:I

    :goto_0
    iput p1, p0, Lcom/android/launcher3/graphics/IconPalette;->backgroundColor:I

    .line 57
    new-instance p1, Landroid/graphics/ColorMatrix;

    invoke-direct {p1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 58
    iget v0, p0, Lcom/android/launcher3/graphics/IconPalette;->backgroundColor:I

    invoke-static {v0, p1}, Lcom/android/launcher3/util/ac;->a(ILandroid/graphics/ColorMatrix;)V

    .line 59
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconPalette;->backgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

    if-nez p2, :cond_1

    .line 61
    iget-object p1, p0, Lcom/android/launcher3/graphics/IconPalette;->backgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

    iput-object p1, p0, Lcom/android/launcher3/graphics/IconPalette;->saturatedBackgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

    goto :goto_1

    .line 64
    :cond_1
    iget p2, p0, Lcom/android/launcher3/graphics/IconPalette;->dominantColor:I

    const v0, 0x3f0a3d71    # 0.54f

    invoke-static {p2, v0}, Lcom/android/launcher3/graphics/IconPalette;->getMutedColor(IF)I

    move-result p2

    invoke-static {p2, p1}, Lcom/android/launcher3/util/ac;->a(ILandroid/graphics/ColorMatrix;)V

    .line 65
    new-instance p2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {p2, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object p2, p0, Lcom/android/launcher3/graphics/IconPalette;->saturatedBackgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

    .line 67
    :goto_1
    iget p1, p0, Lcom/android/launcher3/graphics/IconPalette;->backgroundColor:I

    invoke-static {p1}, Lcom/android/launcher3/graphics/IconPalette;->getTextColorForBackground(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/graphics/IconPalette;->textColor:I

    .line 68
    iget p1, p0, Lcom/android/launcher3/graphics/IconPalette;->backgroundColor:I

    invoke-static {p1}, Lcom/android/launcher3/graphics/IconPalette;->getLowContrastColor(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/graphics/IconPalette;->secondaryColor:I

    return-void
.end method

.method private static contrastChange(III)Ljava/lang/String;
    .locals 4

    const-string v0, "from %.2f:1 to %.2f:1"

    const/4 v1, 0x2

    .line 160
    new-array v1, v1, [Ljava/lang/Object;

    .line 161
    invoke-static {p0, p2}, Landroid/support/v4/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    .line 162
    invoke-static {p1, p2}, Landroid/support/v4/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v1, p1

    .line 160
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ensureTextContrast(II)I
    .locals 2

    const-wide/high16 v0, 0x4012000000000000L    # 4.5

    .line 172
    invoke-static {p0, p1, v0, v1}, Lcom/android/launcher3/graphics/IconPalette;->findContrastColor(IID)I

    move-result p0

    return p0
.end method

.method private static findContrastColor(IID)I
    .locals 22

    move/from16 v0, p0

    move/from16 v1, p1

    .line 186
    invoke-static/range {p0 .. p1}, Landroid/support/v4/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide v2

    cmpl-double v4, v2, p2

    if-ltz v4, :cond_0

    return v0

    :cond_0
    const/4 v2, 0x3

    .line 190
    new-array v2, v2, [D

    .line 191
    invoke-static {v1, v2}, Landroid/support/v4/graphics/ColorUtils;->colorToLAB(I[D)V

    const/4 v3, 0x0

    .line 192
    aget-wide v4, v2, v3

    .line 193
    invoke-static {v0, v2}, Landroid/support/v4/graphics/ColorUtils;->colorToLAB(I[D)V

    .line 194
    aget-wide v6, v2, v3

    const-wide/high16 v8, 0x4049000000000000L    # 50.0

    const/4 v0, 0x1

    cmpg-double v10, v4, v8

    if-gez v10, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_2

    move-wide v8, v6

    goto :goto_1

    :cond_2
    const-wide/16 v8, 0x0

    :goto_1
    if-eqz v4, :cond_3

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    .line 198
    :cond_3
    aget-wide v16, v2, v0

    const/4 v0, 0x2

    aget-wide v18, v2, v0

    :goto_2
    const/16 v0, 0xf

    if-ge v3, v0, :cond_7

    sub-double v10, v6, v8

    const-wide v12, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double v0, v10, v12

    if-lez v0, :cond_7

    add-double v10, v8, v6

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    div-double v20, v10, v12

    move-wide/from16 v10, v20

    move-wide/from16 v12, v16

    move-wide/from16 v14, v18

    .line 201
    invoke-static/range {v10 .. v15}, Landroid/support/v4/graphics/ColorUtils;->LABToColor(DDD)I

    move-result v0

    .line 202
    invoke-static {v0, v1}, Landroid/support/v4/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide v10

    cmpl-double v0, v10, p2

    if-lez v0, :cond_4

    if-eqz v4, :cond_5

    goto :goto_3

    :cond_4
    if-eqz v4, :cond_6

    :cond_5
    move-wide/from16 v8, v20

    goto :goto_4

    :cond_6
    :goto_3
    move-wide/from16 v6, v20

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_7
    move-wide v10, v8

    move-wide/from16 v12, v16

    move-wide/from16 v14, v18

    .line 208
    invoke-static/range {v10 .. v15}, Landroid/support/v4/graphics/ColorUtils;->LABToColor(DDD)I

    move-result v0

    return v0
.end method

.method public static fromDominantColor(IZ)Lcom/android/launcher3/graphics/IconPalette;
    .locals 1

    .line 90
    new-instance v0, Lcom/android/launcher3/graphics/IconPalette;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/graphics/IconPalette;-><init>(IZ)V

    return-object v0
.end method

.method public static getBadgePalette(Landroid/content/res/Resources;)Lcom/android/launcher3/graphics/IconPalette;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 98
    sget v0, Lcom/android/launcher3/ba$f;->badge_color:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 103
    :cond_0
    sget-object v0, Lcom/android/launcher3/graphics/IconPalette;->sBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 104
    invoke-static {p0, v0}, Lcom/android/launcher3/graphics/IconPalette;->fromDominantColor(IZ)Lcom/android/launcher3/graphics/IconPalette;

    move-result-object p0

    sput-object p0, Lcom/android/launcher3/graphics/IconPalette;->sBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

    .line 106
    :cond_1
    sget-object p0, Lcom/android/launcher3/graphics/IconPalette;->sBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

    return-object p0
.end method

.method public static getFolderBadgePalette(Landroid/content/res/Resources;)Lcom/android/launcher3/graphics/IconPalette;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 113
    sget-object v0, Lcom/android/launcher3/graphics/IconPalette;->sFolderBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

    if-nez v0, :cond_0

    .line 114
    sget v0, Lcom/android/launcher3/ba$f;->folder_badge_color:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    const/4 v0, 0x0

    .line 115
    invoke-static {p0, v0}, Lcom/android/launcher3/graphics/IconPalette;->fromDominantColor(IZ)Lcom/android/launcher3/graphics/IconPalette;

    move-result-object p0

    sput-object p0, Lcom/android/launcher3/graphics/IconPalette;->sFolderBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

    .line 117
    :cond_0
    sget-object p0, Lcom/android/launcher3/graphics/IconPalette;->sFolderBadgePalette:Lcom/android/launcher3/graphics/IconPalette;

    return-object p0
.end method

.method private static getLighterOrDarkerVersionOfColor(IF)I
    .locals 3

    const/4 v0, -0x1

    .line 225
    invoke-static {v0, p0, p1}, Landroid/support/v4/graphics/ColorUtils;->calculateMinimumAlpha(IIF)I

    move-result v1

    const/high16 v2, -0x1000000

    .line 226
    invoke-static {v2, p0, p1}, Landroid/support/v4/graphics/ColorUtils;->calculateMinimumAlpha(IIF)I

    move-result p1

    if-ltz v1, :cond_0

    .line 229
    invoke-static {v0, v1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    goto :goto_0

    :cond_0
    if-ltz p1, :cond_1

    .line 231
    invoke-static {v2, p1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    .line 235
    :cond_1
    :goto_0
    invoke-static {v0, p0}, Landroid/support/v4/graphics/ColorUtils;->compositeColors(II)I

    move-result p0

    return p0
.end method

.method private static getLowContrastColor(I)I
    .locals 1

    const/high16 v0, 0x3fc00000    # 1.5f

    .line 221
    invoke-static {p0, v0}, Lcom/android/launcher3/graphics/IconPalette;->getLighterOrDarkerVersionOfColor(IF)I

    move-result p0

    return p0
.end method

.method private static getMutedColor(IF)I
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    const/4 v0, -0x1

    .line 212
    invoke-static {v0, p1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    .line 213
    invoke-static {p1, p0}, Landroid/support/v4/graphics/ColorUtils;->compositeColors(II)I

    move-result p0

    return p0
.end method

.method private static getTextColorForBackground(I)I
    .locals 1

    const/high16 v0, 0x40900000    # 4.5f

    .line 217
    invoke-static {p0, v0}, Lcom/android/launcher3/graphics/IconPalette;->getLighterOrDarkerVersionOfColor(IF)I

    move-result p0

    return p0
.end method

.method private static resolveColor(Landroid/content/Context;I)I
    .locals 0

    if-nez p1, :cond_0

    .line 153
    sget p1, Lcom/android/launcher3/ba$f;->notification_icon_default_color:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public static resolveContrastColor(Landroid/content/Context;II)I
    .locals 0

    .line 129
    invoke-static {p0, p1}, Lcom/android/launcher3/graphics/IconPalette;->resolveColor(Landroid/content/Context;I)I

    move-result p0

    .line 131
    invoke-static {p0, p2}, Lcom/android/launcher3/graphics/IconPalette;->ensureTextContrast(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public getPreloadProgressColor(Landroid/content/Context;)I
    .locals 3

    .line 75
    iget v0, p0, Lcom/android/launcher3/graphics/IconPalette;->dominantColor:I

    const/4 v1, 0x3

    .line 78
    new-array v1, v1, [F

    .line 79
    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v0, 0x1

    .line 80
    aget v0, v1, v0

    const v2, 0x3e4ccccd    # 0.2f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    .line 81
    invoke-static {p1}, Lcom/android/launcher3/util/ac;->aT(Landroid/content/Context;)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0x3f19999a    # 0.6f

    const/4 v0, 0x2

    .line 83
    aget v2, v1, v0

    invoke-static {p1, v2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    aput p1, v1, v0

    .line 84
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    :goto_0
    return p1
.end method
