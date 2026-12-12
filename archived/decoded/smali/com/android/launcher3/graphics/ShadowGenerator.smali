.class public Lcom/android/launcher3/graphics/ShadowGenerator;
.super Ljava/lang/Object;
.source "ShadowGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/graphics/ShadowGenerator$Builder;
    }
.end annotation


# static fields
.field private static final AMBIENT_SHADOW_ALPHA:I = 0x1e

.field public static final BLUR_FACTOR:F = 0.010416667f

.field private static final HALF_DISTANCE:F = 0.5f

.field private static final KEY_SHADOW_ALPHA:I = 0x3d

.field public static final KEY_SHADOW_DISTANCE:F = 0.020833334f

.field private static final LOCK:Ljava/lang/Object;

.field private static sShadowGenerator:Lcom/android/launcher3/graphics/ShadowGenerator;


# instance fields
.field private final mBlurPaint:Landroid/graphics/Paint;

.field private final mCanvas:Landroid/graphics/Canvas;

.field private final mDefaultBlurMaskFilter:Landroid/graphics/BlurMaskFilter;

.field private final mDrawPaint:Landroid/graphics/Paint;

.field private final mIconSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/graphics/ShadowGenerator;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object p1

    iget p1, p1, Lcom/android/launcher3/y;->yQ:I

    iput p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mIconSize:I

    .line 60
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mCanvas:Landroid/graphics/Canvas;

    .line 61
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mBlurPaint:Landroid/graphics/Paint;

    .line 62
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    .line 63
    new-instance p1, Landroid/graphics/BlurMaskFilter;

    iget v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mIconSize:I

    int-to-float v0, v0

    const v1, 0x3c2aaaab

    mul-float v0, v0, v1

    sget-object v1, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p1, v0, v1}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    iput-object p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDefaultBlurMaskFilter:Landroid/graphics/BlurMaskFilter;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/ShadowGenerator;
    .locals 2

    .line 102
    sget-object v0, Lcom/android/launcher3/graphics/ShadowGenerator;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 103
    :try_start_0
    sget-object v1, Lcom/android/launcher3/graphics/ShadowGenerator;->sShadowGenerator:Lcom/android/launcher3/graphics/ShadowGenerator;

    if-nez v1, :cond_0

    .line 104
    new-instance v1, Lcom/android/launcher3/graphics/ShadowGenerator;

    invoke-direct {v1, p0}, Lcom/android/launcher3/graphics/ShadowGenerator;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/graphics/ShadowGenerator;->sShadowGenerator:Lcom/android/launcher3/graphics/ShadowGenerator;

    .line 106
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    sget-object p0, Lcom/android/launcher3/graphics/ShadowGenerator;->sShadowGenerator:Lcom/android/launcher3/graphics/ShadowGenerator;

    return-object p0

    :catchall_0
    move-exception p0

    .line 106
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getScaleForBounds(Landroid/graphics/RectF;)F
    .locals 4

    .line 118
    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3c2aaaab

    cmpg-float v2, v0, v2

    if-gez v2, :cond_0

    const v2, 0x3efaaaab

    sub-float v0, v1, v0

    div-float/2addr v2, v0

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    const/high16 v0, 0x3d000000    # 0.03125f

    .line 124
    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_1

    const/high16 v0, 0x3ef00000    # 0.46875f

    .line 125
    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, p0

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :cond_1
    return v2
.end method


# virtual methods
.method public declared-synchronized recreateIcon(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    monitor-enter p0

    const/4 v2, 0x1

    .line 67
    :try_start_0
    iget-object v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDefaultBlurMaskFilter:Landroid/graphics/BlurMaskFilter;

    const/16 v4, 0x1e

    const/16 v5, 0x3d

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/graphics/ShadowGenerator;->recreateIcon(Landroid/graphics/Bitmap;ZLandroid/graphics/BlurMaskFilter;II)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized recreateIcon(Landroid/graphics/Bitmap;ZLandroid/graphics/BlurMaskFilter;II)Landroid/graphics/Bitmap;
    .locals 6

    monitor-enter p0

    if-eqz p2, :cond_0

    .line 73
    :try_start_0
    iget v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mIconSize:I

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    :goto_0
    if-eqz p2, :cond_1

    .line 74
    iget p2, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mIconSize:I

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    :goto_1
    const/4 v1, 0x2

    .line 75
    new-array v1, v1, [I

    .line 77
    iget-object v2, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mBlurPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 78
    iget-object p3, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mBlurPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v1}, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 79
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p2, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 83
    iget-object v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 84
    iget-object p4, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mCanvas:Landroid/graphics/Canvas;

    const/4 v0, 0x0

    aget v2, v1, v0

    int-to-float v2, v2

    const/4 v3, 0x1

    aget v4, v1, v3

    int-to-float v4, v4

    iget-object v5, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    invoke-virtual {p4, p3, v2, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 87
    iget-object p4, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 88
    iget-object p4, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mCanvas:Landroid/graphics/Canvas;

    aget p5, v1, v0

    int-to-float p5, p5

    aget v0, v1, v3

    int-to-float v0, v0

    const v1, 0x3caaaaab

    iget v2, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mIconSize:I

    int-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v0, v2

    iget-object v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    invoke-virtual {p4, p3, p5, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 91
    iget-object p3, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    const/16 p4, 0xff

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 92
    iget-object p3, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mCanvas:Landroid/graphics/Canvas;

    iget-object p4, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mDrawPaint:Landroid/graphics/Paint;

    const/4 p5, 0x0

    invoke-virtual {p3, p1, p5, p5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 94
    iget-object p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator;->mCanvas:Landroid/graphics/Canvas;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    monitor-exit p0

    return-object p2

    .line 72
    :goto_2
    monitor-exit p0

    throw p1
.end method
