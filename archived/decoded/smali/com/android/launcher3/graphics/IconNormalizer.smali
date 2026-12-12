.class public Lcom/android/launcher3/graphics/IconNormalizer;
.super Ljava/lang/Object;
.source "IconNormalizer.java"


# static fields
.field private static final BOUND_RATIO_MARGIN:F = 0.05f

.field private static final CIRCLE_AREA_BY_RECT:F = 0.7853982f

.field private static final DEBUG:Z = false

.field private static final LINEAR_SCALE_SLOPE:F = 0.040449437f

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_CIRCLE_AREA_FACTOR:F = 0.6597222f

.field private static final MAX_SQUARE_AREA_FACTOR:F = 0.6510417f

.field private static final MIN_VISIBLE_ALPHA:I = 0x28

.field private static final PIXEL_DIFF_PERCENTAGE_THRESHOLD:F = 0.005f

.field private static final SCALE_NOT_INITIALIZED:F = 0.0f

.field private static final TAG:Ljava/lang/String; = "IconNormalizer"

.field private static sIconNormalizer:Lcom/android/launcher3/graphics/IconNormalizer;


# instance fields
.field private final mAdaptiveIconBounds:Landroid/graphics/Rect;

.field private mAdaptiveIconScale:F

.field private final mBitmap:Landroid/graphics/Bitmap;

.field private final mBitmapARGB:Landroid/graphics/Bitmap;

.field private final mBounds:Landroid/graphics/Rect;

.field private final mCanvas:Landroid/graphics/Canvas;

.field private final mCanvasARGB:Landroid/graphics/Canvas;

.field private final mDir:Ljava/io/File;

.field private mFileId:I

.field private final mLeftBorder:[F

.field private final mMatrix:Landroid/graphics/Matrix;

.field private final mMaxSize:I

.field private final mPaintIcon:Landroid/graphics/Paint;

.field private final mPaintMaskShape:Landroid/graphics/Paint;

.field private final mPaintMaskShapeOutline:Landroid/graphics/Paint;

.field private final mPixels:[B

.field private final mPixelsARGB:[I

.field private final mRandom:Ljava/util/Random;

.field private final mRightBorder:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/graphics/IconNormalizer;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/y;->yQ:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    .line 95
    iget v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    iget v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmap:Landroid/graphics/Bitmap;

    .line 96
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mCanvas:Landroid/graphics/Canvas;

    .line 97
    iget v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    iget v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    mul-int v0, v0, v1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPixels:[B

    .line 98
    iget v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    iget v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    mul-int v0, v0, v1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPixelsARGB:[I

    .line 99
    iget v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mLeftBorder:[F

    .line 100
    iget v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mRightBorder:[F

    .line 101
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    .line 102
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconBounds:Landroid/graphics/Rect;

    .line 105
    iget v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    iget v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmapARGB:Landroid/graphics/Bitmap;

    .line 106
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmapARGB:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mCanvasARGB:Landroid/graphics/Canvas;

    .line 108
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintIcon:Landroid/graphics/Paint;

    .line 109
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintIcon:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShape:Landroid/graphics/Paint;

    .line 112
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShape:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 113
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShape:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 114
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShape:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->XOR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 116
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShapeOutline:Landroid/graphics/Paint;

    .line 117
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShapeOutline:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShapeOutline:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 119
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShapeOutline:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShapeOutline:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 122
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMatrix:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    .line 123
    iput v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconScale:F

    const/4 v0, 0x0

    .line 125
    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mDir:Ljava/io/File;

    .line 126
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mRandom:Ljava/util/Random;

    return-void
.end method

.method private static convertToConvexArray([FIII)V
    .locals 8

    .line 368
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    .line 370
    new-array v0, v0, [F

    add-int/lit8 v1, p2, 0x1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v3, -0x1

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v4, -0x1

    :goto_0
    if-gt v1, p3, :cond_5

    .line 378
    aget v5, p0, v1

    const/high16 v6, -0x40800000    # -1.0f

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_0

    goto :goto_3

    :cond_0
    cmpl-float v5, v3, v2

    if-nez v5, :cond_1

    move v4, p2

    goto :goto_1

    .line 386
    :cond_1
    aget v5, p0, v1

    aget v6, p0, v4

    sub-float/2addr v5, v6

    sub-int v6, v1, v4

    int-to-float v6, v6

    div-float/2addr v5, v6

    sub-float/2addr v5, v3

    int-to-float v3, p1

    mul-float v5, v5, v3

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-gez v5, :cond_3

    :cond_2
    if-le v4, p2, :cond_3

    add-int/lit8 v4, v4, -0x1

    .line 393
    aget v5, p0, v1

    aget v7, p0, v4

    sub-float/2addr v5, v7

    sub-int v7, v1, v4

    int-to-float v7, v7

    div-float/2addr v5, v7

    .line 394
    aget v7, v0, v4

    sub-float/2addr v5, v7

    mul-float v5, v5, v3

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_2

    .line 402
    :cond_3
    :goto_1
    aget v3, p0, v1

    aget v5, p0, v4

    sub-float/2addr v3, v5

    sub-int v5, v1, v4

    int-to-float v5, v5

    div-float/2addr v3, v5

    move v5, v4

    :goto_2
    if-ge v5, v1, :cond_4

    .line 405
    aput v3, v0, v5

    .line 406
    aget v6, p0, v4

    sub-int v7, v5, v4

    int-to-float v7, v7

    mul-float v7, v7, v3

    add-float/2addr v6, v7

    aput v6, p0, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    move v4, v1

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/IconNormalizer;
    .locals 2

    .line 413
    sget-object v0, Lcom/android/launcher3/graphics/IconNormalizer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 414
    :try_start_0
    sget-object v1, Lcom/android/launcher3/graphics/IconNormalizer;->sIconNormalizer:Lcom/android/launcher3/graphics/IconNormalizer;

    if-nez v1, :cond_0

    .line 415
    new-instance v1, Lcom/android/launcher3/graphics/IconNormalizer;

    invoke-direct {v1, p0}, Lcom/android/launcher3/graphics/IconNormalizer;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/graphics/IconNormalizer;->sIconNormalizer:Lcom/android/launcher3/graphics/IconNormalizer;

    .line 417
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 418
    sget-object p0, Lcom/android/launcher3/graphics/IconNormalizer;->sIconNormalizer:Lcom/android/launcher3/graphics/IconNormalizer;

    return-object p0

    :catchall_0
    move-exception p0

    .line 417
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private isShape(Landroid/graphics/Path;)Z
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    .line 138
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    return v1

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mFileId:I

    .line 149
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmapARGB:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 150
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mCanvasARGB:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintIcon:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 162
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 163
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 164
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mCanvasARGB:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShape:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 170
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mCanvasARGB:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPaintMaskShapeOutline:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 172
    iget-object p1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmapARGB:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1}, Lcom/android/launcher3/graphics/IconNormalizer;->isTransparentBitmap(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-nez p1, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private isTransparentBitmap(Landroid/graphics/Bitmap;)Z
    .locals 10

    .line 196
    iget-object v0, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 197
    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v9

    .line 198
    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPixelsARGB:[I

    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v5, v1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v6, v1, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x0

    move-object v1, p1

    move v4, v0

    move v7, v0

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    mul-int v3, v0, v9

    if-ge v1, v3, :cond_1

    .line 204
    iget-object v3, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mPixelsARGB:[I

    aget v3, v3, v1

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    const/16 v4, 0x28

    if-le v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    int-to-float v0, v2

    .line 208
    iget-object v1, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int v1, v1, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    const v1, 0x3ba3d70a    # 0.005f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    const/4 p1, 0x1

    :cond_2
    return p1
.end method


# virtual methods
.method public declared-synchronized getScale(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;Landroid/graphics/Path;[Z)F
    .locals 17
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/RectF;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/graphics/Path;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # [Z
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    monitor-enter p0

    .line 234
    :try_start_0
    sget-boolean v4, Lcom/android/launcher3/bf;->Jq:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    instance-of v4, v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz v4, :cond_1

    iget v4, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconScale:F

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_1

    if-eqz v2, :cond_0

    .line 237
    iget-object v0, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 239
    :cond_0
    iget v0, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconScale:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 241
    :cond_1
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    .line 242
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    if-lez v4, :cond_4

    if-gtz v6, :cond_2

    goto :goto_0

    .line 246
    :cond_2
    iget v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    if-gt v4, v7, :cond_3

    iget v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    if-le v6, v7, :cond_8

    .line 247
    :cond_3
    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 248
    iget v8, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    mul-int v8, v8, v4

    div-int v4, v8, v7

    .line 249
    iget v8, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    mul-int v8, v8, v6

    div-int v6, v8, v7

    goto :goto_1

    :cond_4
    :goto_0
    if-lez v4, :cond_5

    .line 244
    iget v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    if-le v4, v7, :cond_6

    :cond_5
    iget v4, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    :cond_6
    if-lez v6, :cond_7

    .line 245
    iget v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    if-le v6, v7, :cond_8

    :cond_7
    iget v6, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    .line 252
    :cond_8
    :goto_1
    iget-object v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 253
    invoke-virtual {v0, v8, v8, v4, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 254
    iget-object v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 256
    iget-object v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mPixels:[B

    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 257
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 258
    iget-object v9, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v9, v7}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 263
    iget v7, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    const/4 v9, 0x1

    add-int/2addr v7, v9

    .line 273
    iget v10, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mMaxSize:I

    sub-int/2addr v10, v4

    move v5, v7

    const/4 v7, 0x0

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v15, 0x0

    :goto_2
    if-ge v7, v6, :cond_e

    move/from16 v16, v15

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v4, :cond_b

    .line 280
    iget-object v11, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mPixels:[B

    aget-byte v11, v11, v16

    and-int/lit16 v11, v11, 0xff

    const/16 v0, 0x28

    if-le v11, v0, :cond_a

    const/4 v0, -0x1

    if-ne v8, v0, :cond_9

    move v8, v15

    :cond_9
    move v9, v15

    :cond_a
    add-int/lit8 v16, v16, 0x1

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    goto :goto_3

    :cond_b
    add-int v15, v16, v10

    .line 290
    iget-object v0, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mLeftBorder:[F

    int-to-float v11, v8

    aput v11, v0, v7

    .line 291
    iget-object v0, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mRightBorder:[F

    int-to-float v11, v9

    aput v11, v0, v7

    const/4 v0, -0x1

    if-eq v8, v0, :cond_d

    if-ne v12, v0, :cond_c

    move v12, v7

    .line 300
    :cond_c
    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 301
    invoke-static {v13, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v13, v5

    move v14, v7

    move v5, v0

    :cond_d
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p1

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_2

    :cond_e
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    if-eq v12, v7, :cond_17

    if-ne v13, v7, :cond_f

    goto/16 :goto_7

    .line 310
    :cond_f
    iget-object v8, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mLeftBorder:[F

    const/4 v9, 0x1

    invoke-static {v8, v9, v12, v14}, Lcom/android/launcher3/graphics/IconNormalizer;->convertToConvexArray([FIII)V

    .line 311
    iget-object v8, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mRightBorder:[F

    invoke-static {v8, v7, v12, v14}, Lcom/android/launcher3/graphics/IconNormalizer;->convertToConvexArray([FIII)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4
    if-ge v7, v6, :cond_11

    .line 316
    iget-object v9, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mLeftBorder:[F

    aget v9, v9, v7

    const/high16 v10, -0x40800000    # -1.0f

    cmpg-float v9, v9, v10

    if-gtz v9, :cond_10

    goto :goto_5

    .line 319
    :cond_10
    iget-object v9, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mRightBorder:[F

    aget v9, v9, v7

    iget-object v10, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mLeftBorder:[F

    aget v10, v10, v7

    sub-float/2addr v9, v10

    add-float/2addr v9, v0

    add-float/2addr v8, v9

    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_11
    add-int/lit8 v7, v14, 0x1

    sub-int/2addr v7, v12

    add-int/lit8 v9, v13, 0x1

    sub-int/2addr v9, v5

    mul-int v7, v7, v9

    int-to-float v7, v7

    div-float v7, v8, v7

    const v9, 0x3f490fdb

    cmpg-float v9, v7, v9

    if-gez v9, :cond_12

    const v7, 0x3f28e38e

    goto :goto_6

    :cond_12
    const v9, 0x3f26aaab

    const v10, 0x3d25ae4f

    sub-float v7, v0, v7

    mul-float v7, v7, v10

    add-float/2addr v7, v9

    .line 332
    :goto_6
    iget-object v9, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iput v5, v9, Landroid/graphics/Rect;->left:I

    .line 333
    iget-object v5, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iput v13, v5, Landroid/graphics/Rect;->right:I

    .line 335
    iget-object v5, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iput v12, v5, Landroid/graphics/Rect;->top:I

    .line 336
    iget-object v5, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iput v14, v5, Landroid/graphics/Rect;->bottom:I

    if-eqz v2, :cond_13

    .line 339
    iget-object v5, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    int-to-float v9, v4

    div-float/2addr v5, v9

    iget-object v10, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    iget-object v11, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v11, v11, Landroid/graphics/Rect;->right:I

    int-to-float v11, v11

    div-float/2addr v11, v9

    sub-float v9, v0, v11

    iget-object v11, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    iget v11, v11, Landroid/graphics/Rect;->bottom:I

    int-to-float v11, v11

    int-to-float v12, v6

    div-float/2addr v11, v12

    sub-float v11, v0, v11

    invoke-virtual {v2, v5, v10, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_13
    if-eqz v3, :cond_14

    .line 344
    array-length v2, v3

    if-lez v2, :cond_14

    move-object/from16 v2, p3

    .line 345
    invoke-direct {v1, v2}, Lcom/android/launcher3/graphics/IconNormalizer;->isShape(Landroid/graphics/Path;)Z

    move-result v2

    const/4 v5, 0x0

    aput-boolean v2, v3, v5

    :cond_14
    mul-int v4, v4, v6

    int-to-float v2, v4

    div-float/2addr v8, v2

    cmpl-float v2, v8, v7

    if-lez v2, :cond_15

    div-float/2addr v7, v8

    float-to-double v2, v7

    .line 349
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    .line 350
    :cond_15
    sget-boolean v2, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v2, :cond_16

    move-object/from16 v2, p1

    instance-of v2, v2, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz v2, :cond_16

    iget v2, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconScale:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_16

    .line 352
    iput v0, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconScale:F

    .line 353
    iget-object v2, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mAdaptiveIconBounds:Landroid/graphics/Rect;

    iget-object v3, v1, Lcom/android/launcher3/graphics/IconNormalizer;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 355
    :cond_16
    monitor-exit p0

    return v0

    .line 307
    :cond_17
    :goto_7
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    .line 233
    monitor-exit p0

    throw v0
.end method
