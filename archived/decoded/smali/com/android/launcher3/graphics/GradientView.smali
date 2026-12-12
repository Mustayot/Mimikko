.class public Lcom/android/launcher3/graphics/GradientView;
.super Landroid/view/View;
.source "GradientView.java"

# interfaces
.implements Lcom/android/launcher3/dynamicui/d$a;


# static fields
.field private static final ALPHA_MASK_HEIGHT_DP:I = 0x1f4

.field private static final ALPHA_MASK_WIDTH_DP:I = 0x2

.field private static final DEBUG:Z = false

.field private static final DEFAULT_COLOR:I = -0x1


# instance fields
.field private final mAccelerator:Landroid/view/animation/Interpolator;

.field private final mAlphaColors:I

.field private final mAlphaGradientMask:Landroid/graphics/Bitmap;

.field private final mAlphaMaskRect:Landroid/graphics/RectF;

.field private final mAlphaStart:F

.field private mColor1:I

.field private mColor2:I

.field private final mDebugPaint:Landroid/graphics/Paint;

.field private final mFinalMaskRect:Landroid/graphics/RectF;

.field private mHeight:I

.field private final mMaskHeight:I

.field private final mMaskWidth:I

.field private final mPaintNoScrim:Landroid/graphics/Paint;

.field private final mPaintWithScrim:Landroid/graphics/Paint;

.field private mProgress:F

.field private final mScrimColor:I

.field private mShowScrim:Z

.field private final mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 73
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 54
    iput-boolean p2, p0, Lcom/android/launcher3/graphics/GradientView;->mShowScrim:Z

    const/4 p2, -0x1

    .line 55
    iput p2, p0, Lcom/android/launcher3/graphics/GradientView;->mColor1:I

    .line 56
    iput p2, p0, Lcom/android/launcher3/graphics/GradientView;->mColor2:I

    .line 59
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaMaskRect:Landroid/graphics/RectF;

    .line 60
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/graphics/GradientView;->mFinalMaskRect:Landroid/graphics/RectF;

    .line 61
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/graphics/GradientView;->mPaintWithScrim:Landroid/graphics/Paint;

    .line 62
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/graphics/GradientView;->mPaintNoScrim:Landroid/graphics/Paint;

    const/4 p2, 0x0

    .line 66
    iput-object p2, p0, Lcom/android/launcher3/graphics/GradientView;->mDebugPaint:Landroid/graphics/Paint;

    .line 67
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mAccelerator:Landroid/view/animation/Interpolator;

    .line 74
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/high16 v1, 0x43fa0000    # 500.0f

    .line 75
    invoke-static {v1, v0}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskHeight:I

    const/high16 v1, 0x40000000    # 2.0f

    .line 76
    invoke-static {v1, v0}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskWidth:I

    .line 77
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/k;->ih()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/high16 v1, 0x42c80000    # 100.0f

    :goto_0
    iput v1, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaStart:F

    .line 79
    sget v1, Lcom/android/launcher3/ba$d;->allAppsScrimColor:I

    invoke-static {p1, v1}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/graphics/GradientView;->mScrimColor:I

    .line 80
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/android/launcher3/ba$k;->extracted_color_gradient_alpha:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaColors:I

    .line 82
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_1

    .line 83
    invoke-static {v0}, Lcom/android/launcher3/dynamicui/d;->az(Landroid/content/Context;)Lcom/android/launcher3/dynamicui/d;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/graphics/GradientView;->mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

    .line 84
    invoke-direct {p0}, Lcom/android/launcher3/graphics/GradientView;->updateColors()V

    goto :goto_1

    .line 86
    :cond_1
    iput-object p2, p0, Lcom/android/launcher3/graphics/GradientView;->mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

    .line 90
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->createDitheredAlphaMask()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaGradientMask:Landroid/graphics/Bitmap;

    return-void
.end method

.method private createRadialShader()V
    .locals 19

    move-object/from16 v0, p0

    .line 140
    iget v1, v0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    iget v2, v0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f866666    # 1.05f

    mul-float v1, v1, v2

    .line 141
    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    int-to-float v3, v3

    sub-float v3, v1, v3

    div-float v10, v3, v1

    .line 143
    new-instance v11, Landroid/graphics/RadialGradient;

    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    int-to-float v3, v3

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float v4, v3, v12

    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    int-to-float v3, v3

    mul-float v5, v3, v2

    const/4 v13, 0x3

    new-array v7, v13, [I

    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mColor1:I

    const/4 v14, 0x0

    aput v3, v7, v14

    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mColor1:I

    const/4 v15, 0x1

    aput v3, v7, v15

    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mColor2:I

    const/16 v16, 0x2

    aput v3, v7, v16

    new-array v8, v13, [F

    const/16 v17, 0x0

    aput v17, v8, v14

    aput v10, v8, v15

    const/high16 v18, 0x3f800000    # 1.0f

    aput v18, v8, v16

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v11

    move v6, v1

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 150
    iget-object v3, v0, Lcom/android/launcher3/graphics/GradientView;->mPaintNoScrim:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 152
    iget v3, v0, Lcom/android/launcher3/graphics/GradientView;->mScrimColor:I

    iget v4, v0, Lcom/android/launcher3/graphics/GradientView;->mColor1:I

    invoke-static {v3, v4}, Landroid/support/v4/graphics/ColorUtils;->compositeColors(II)I

    move-result v3

    .line 153
    iget v4, v0, Lcom/android/launcher3/graphics/GradientView;->mScrimColor:I

    iget v5, v0, Lcom/android/launcher3/graphics/GradientView;->mColor2:I

    invoke-static {v4, v5}, Landroid/support/v4/graphics/ColorUtils;->compositeColors(II)I

    move-result v4

    .line 154
    new-instance v11, Landroid/graphics/RadialGradient;

    iget v5, v0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    int-to-float v5, v5

    mul-float v5, v5, v12

    iget v6, v0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    int-to-float v6, v6

    mul-float v2, v2, v6

    new-array v7, v13, [I

    aput v3, v7, v14

    aput v3, v7, v15

    aput v4, v7, v16

    new-array v8, v13, [F

    aput v17, v8, v14

    aput v10, v8, v15

    aput v18, v8, v16

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v11

    move v4, v5

    move v5, v2

    move v6, v1

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 161
    iget-object v1, v0, Lcom/android/launcher3/graphics/GradientView;->mPaintWithScrim:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method private updateColors()V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

    invoke-virtual {v0}, Lcom/android/launcher3/dynamicui/d;->pO()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaColors:I

    invoke-static {v0, v1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/graphics/GradientView;->mColor1:I

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

    invoke-virtual {v0}, Lcom/android/launcher3/dynamicui/d;->pa()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaColors:I

    invoke-static {v0, v1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/graphics/GradientView;->mColor2:I

    .line 122
    iget v0, p0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    iget v1, p0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    add-int/2addr v0, v1

    if-lez v0, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/android/launcher3/graphics/GradientView;->createRadialShader()V

    :cond_0
    return-void
.end method


# virtual methods
.method public createDitheredAlphaMask()Landroid/graphics/Bitmap;
    .locals 15

    .line 197
    iget v0, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskWidth:I

    iget v1, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 198
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 199
    new-instance v6, Landroid/graphics/Paint;

    const/4 v2, 0x4

    invoke-direct {v6, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 200
    new-instance v2, Landroid/graphics/LinearGradient;

    iget v3, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskHeight:I

    int-to-float v11, v3

    const/4 v3, 0x3

    new-array v12, v3, [I

    const/4 v4, 0x0

    const v5, 0xffffff

    aput v5, v12, v4

    const/4 v4, -0x1

    const/16 v5, 0xf2

    .line 203
    invoke-static {v4, v5}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v5

    const/4 v7, 0x1

    aput v5, v12, v7

    const/4 v5, 0x2

    aput v4, v12, v5

    new-array v13, v3, [F

    fill-array-data v13, :array_0

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v7, v2

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 207
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 208
    iget v2, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskWidth:I

    int-to-float v4, v2

    iget v2, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskHeight:I

    int-to-float v5, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 95
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 96
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dynamicui/d;->a(Lcom/android/launcher3/dynamicui/d$a;)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 103
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 104
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mWallpaperColorInfo:Lcom/android/launcher3/dynamicui/d;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dynamicui/d;->b(Lcom/android/launcher3/dynamicui/d$a;)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 176
    iget-boolean v0, p0, Lcom/android/launcher3/graphics/GradientView;->mShowScrim:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mPaintWithScrim:Landroid/graphics/Paint;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/graphics/GradientView;->mPaintNoScrim:Landroid/graphics/Paint;

    :goto_0
    const v1, 0x3e947ae1    # 0.29f

    .line 179
    iget v2, p0, Lcom/android/launcher3/graphics/GradientView;->mProgress:F

    const v3, 0x3f35c290    # 0.71000004f

    mul-float v2, v2, v3

    add-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    .line 180
    iget v3, p0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    int-to-float v3, v3

    mul-float v1, v1, v3

    iget v3, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskHeight:I

    int-to-float v3, v3

    mul-float v3, v3, v2

    sub-float/2addr v1, v3

    const/high16 v2, 0x437f0000    # 255.0f

    .line 181
    iget v3, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaStart:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/android/launcher3/graphics/GradientView;->mAccelerator:Landroid/view/animation/Interpolator;

    iget v4, p0, Lcom/android/launcher3/graphics/GradientView;->mProgress:F

    invoke-interface {v3, v4}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v3

    mul-float v2, v2, v3

    .line 182
    iget v3, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaStart:F

    add-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 183
    iget v2, p0, Lcom/android/launcher3/graphics/GradientView;->mMaskHeight:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 184
    iget-object v3, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaMaskRect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v1, v4, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 185
    iget-object v1, p0, Lcom/android/launcher3/graphics/GradientView;->mFinalMaskRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    int-to-float v3, v3

    iget v4, p0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    int-to-float v4, v4

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 186
    iget-object v1, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaGradientMask:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/android/launcher3/graphics/GradientView;->mAlphaMaskRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 187
    iget-object v1, p0, Lcom/android/launcher3/graphics/GradientView;->mFinalMaskRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onExtractedColorsChanged(Lcom/android/launcher3/dynamicui/d;)V
    .locals 0

    .line 111
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_0

    .line 112
    invoke-direct {p0}, Lcom/android/launcher3/graphics/GradientView;->updateColors()V

    .line 114
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->invalidate()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 129
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 130
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    .line 131
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    .line 132
    iget p1, p0, Lcom/android/launcher3/graphics/GradientView;->mWidth:I

    iget p2, p0, Lcom/android/launcher3/graphics/GradientView;->mHeight:I

    add-int/2addr p1, p2

    if-lez p1, :cond_0

    .line 133
    invoke-direct {p0}, Lcom/android/launcher3/graphics/GradientView;->createRadialShader()V

    :cond_0
    return-void
.end method

.method public setProgress(F)V
    .locals 1

    const/4 v0, 0x1

    .line 165
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/graphics/GradientView;->setProgress(FZ)V

    return-void
.end method

.method public setProgress(FZ)V
    .locals 0

    .line 169
    iput p1, p0, Lcom/android/launcher3/graphics/GradientView;->mProgress:F

    .line 170
    iput-boolean p2, p0, Lcom/android/launcher3/graphics/GradientView;->mShowScrim:Z

    .line 171
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/GradientView;->invalidate()V

    return-void
.end method
