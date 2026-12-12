.class public Lcom/android/launcher3/n;
.super Landroid/graphics/drawable/Drawable;
.source "FastBitmapDrawable.java"


# static fields
.field private static final BRIGHTNESS:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/n;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final CLICK_FEEDBACK_DURATION:I = 0x7d0

.field public static final CLICK_FEEDBACK_INTERPOLATOR:Landroid/animation/TimeInterpolator;

.field private static final DISABLED_BRIGHTNESS:F = 0.5f

.field private static final DISABLED_DESATURATION:F = 1.0f

.field private static final PRESSED_BRIGHTNESS:F = 0.39215687f

.field private static final REDUCED_FILTER_VALUE_SPACE:I = 0x30

.field private static final sCachedFilter:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/ColorFilter;",
            ">;"
        }
    .end annotation
.end field

.field private static final sTempBrightnessMatrix:Landroid/graphics/ColorMatrix;

.field private static final sTempFilterMatrix:Landroid/graphics/ColorMatrix;


# instance fields
.field private mAlpha:I

.field private final mBitmap:Landroid/graphics/Bitmap;

.field private mBrightness:I

.field private mBrightnessAnimator:Landroid/animation/ObjectAnimator;

.field private mDesaturation:I

.field private mIconPalette:Lcom/android/launcher3/graphics/IconPalette;

.field private mIsDisabled:Z

.field private mIsPressed:Z

.field protected final mPaint:Landroid/graphics/Paint;

.field private mPrevUpdateKey:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 43
    new-instance v0, Lcom/android/launcher3/n$1;

    invoke-direct {v0}, Lcom/android/launcher3/n$1;-><init>()V

    sput-object v0, Lcom/android/launcher3/n;->CLICK_FEEDBACK_INTERPOLATOR:Landroid/animation/TimeInterpolator;

    .line 64
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/android/launcher3/n;->sCachedFilter:Landroid/util/SparseArray;

    .line 67
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    sput-object v0, Lcom/android/launcher3/n;->sTempBrightnessMatrix:Landroid/graphics/ColorMatrix;

    .line 68
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    sput-object v0, Lcom/android/launcher3/n;->sTempFilterMatrix:Landroid/graphics/ColorMatrix;

    .line 78
    new-instance v0, Lcom/android/launcher3/n$2;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "brightness"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/n$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/n;->BRIGHTNESS:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 101
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lcom/android/launcher3/n;->mDesaturation:I

    .line 94
    iput v0, p0, Lcom/android/launcher3/n;->mBrightness:I

    const/16 v0, 0xff

    .line 95
    iput v0, p0, Lcom/android/launcher3/n;->mAlpha:I

    const v0, 0x7fffffff

    .line 96
    iput v0, p0, Lcom/android/launcher3/n;->mPrevUpdateKey:I

    .line 102
    iput-object p1, p0, Lcom/android/launcher3/n;->mBitmap:Landroid/graphics/Bitmap;

    const/4 p1, 0x1

    .line 103
    invoke-virtual {p0, p1}, Lcom/android/launcher3/n;->setFilterBitmap(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/launcher3/n;)F
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/android/launcher3/n;->getBrightness()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/android/launcher3/n;F)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/android/launcher3/n;->setBrightness(F)V

    return-void
.end method

.method private getBrightness()F
    .locals 2

    .line 254
    iget v0, p0, Lcom/android/launcher3/n;->mBrightness:I

    int-to-float v0, v0

    const/high16 v1, 0x42400000    # 48.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private getExpectedBrightness()F
    .locals 1

    .line 216
    iget-boolean v0, p0, Lcom/android/launcher3/n;->mIsDisabled:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/n;->mIsPressed:Z

    if-eqz v0, :cond_1

    const v0, 0x3ec8c8c9

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private invalidateDesaturationAndBrightness()V
    .locals 1

    .line 211
    iget-boolean v0, p0, Lcom/android/launcher3/n;->mIsDisabled:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Lcom/android/launcher3/n;->setDesaturation(F)V

    .line 212
    invoke-direct {p0}, Lcom/android/launcher3/n;->getExpectedBrightness()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/n;->setBrightness(F)V

    return-void
.end method

.method private setBrightness(F)V
    .locals 2

    const/high16 v0, 0x42400000    # 48.0f

    mul-float p1, p1, v0

    float-to-double v0, p1

    .line 246
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 247
    iget v0, p0, Lcom/android/launcher3/n;->mBrightness:I

    if-eq v0, p1, :cond_0

    .line 248
    iput p1, p0, Lcom/android/launcher3/n;->mBrightness:I

    .line 249
    invoke-direct {p0}, Lcom/android/launcher3/n;->updateFilter()V

    :cond_0
    return-void
.end method

.method private setDesaturation(F)V
    .locals 2

    const/high16 v0, 0x42400000    # 48.0f

    mul-float p1, p1, v0

    float-to-double v0, p1

    .line 231
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 232
    iget v0, p0, Lcom/android/launcher3/n;->mDesaturation:I

    if-eq v0, p1, :cond_0

    .line 233
    iput p1, p0, Lcom/android/launcher3/n;->mDesaturation:I

    .line 234
    invoke-direct {p0}, Lcom/android/launcher3/n;->updateFilter()V

    :cond_0
    return-void
.end method

.method private updateFilter()V
    .locals 7

    .line 263
    iget v0, p0, Lcom/android/launcher3/n;->mDesaturation:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    .line 264
    iget v0, p0, Lcom/android/launcher3/n;->mDesaturation:I

    shl-int/lit8 v0, v0, 0x10

    iget v3, p0, Lcom/android/launcher3/n;->mBrightness:I

    or-int/2addr v0, v3

    :goto_0
    const/4 v3, 0x0

    goto :goto_1

    .line 265
    :cond_0
    iget v0, p0, Lcom/android/launcher3/n;->mBrightness:I

    if-lez v0, :cond_1

    const/high16 v0, 0x10000

    .line 267
    iget v3, p0, Lcom/android/launcher3/n;->mBrightness:I

    or-int/2addr v0, v3

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    goto :goto_0

    .line 275
    :goto_1
    iget v4, p0, Lcom/android/launcher3/n;->mPrevUpdateKey:I

    if-ne v0, v4, :cond_2

    return-void

    .line 278
    :cond_2
    iput v0, p0, Lcom/android/launcher3/n;->mPrevUpdateKey:I

    if-eq v0, v1, :cond_6

    .line 281
    sget-object v1, Lcom/android/launcher3/n;->sCachedFilter:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/ColorFilter;

    if-nez v1, :cond_5

    .line 283
    invoke-direct {p0}, Lcom/android/launcher3/n;->getBrightness()F

    move-result v1

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float v4, v4, v1

    float-to-int v4, v4

    if-eqz v3, :cond_3

    .line 286
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xff

    invoke-static {v4, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_2

    .line 289
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/n;->getDesaturation()F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v3, v5, v3

    .line 290
    sget-object v6, Lcom/android/launcher3/n;->sTempFilterMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {v6, v3}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 291
    iget v3, p0, Lcom/android/launcher3/n;->mBrightness:I

    if-lez v3, :cond_4

    sub-float/2addr v5, v1

    .line 294
    sget-object v1, Lcom/android/launcher3/n;->sTempBrightnessMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {v1}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object v1

    .line 295
    aput v5, v1, v2

    const/4 v2, 0x6

    .line 296
    aput v5, v1, v2

    const/16 v2, 0xc

    .line 297
    aput v5, v1, v2

    const/4 v2, 0x4

    int-to-float v3, v4

    .line 298
    aput v3, v1, v2

    const/16 v2, 0x9

    .line 299
    aput v3, v1, v2

    const/16 v2, 0xe

    .line 300
    aput v3, v1, v2

    .line 301
    sget-object v1, Lcom/android/launcher3/n;->sTempFilterMatrix:Landroid/graphics/ColorMatrix;

    sget-object v2, Lcom/android/launcher3/n;->sTempBrightnessMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->preConcat(Landroid/graphics/ColorMatrix;)V

    .line 303
    :cond_4
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v2, Lcom/android/launcher3/n;->sTempFilterMatrix:Landroid/graphics/ColorMatrix;

    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 305
    :goto_2
    sget-object v2, Lcom/android/launcher3/n;->sCachedFilter:Landroid/util/SparseArray;

    invoke-virtual {v2, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 307
    :cond_5
    iget-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_3

    .line 309
    :cond_6
    iget-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 311
    :goto_3
    invoke-virtual {p0}, Lcom/android/launcher3/n;->invalidateSelf()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 108
    iget-object v0, p0, Lcom/android/launcher3/n;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/android/launcher3/n;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 142
    iget v0, p0, Lcom/android/launcher3/n;->mAlpha:I

    return v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/android/launcher3/n;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getColorFilter()Landroid/graphics/ColorFilter;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v0

    return-object v0
.end method

.method public getDesaturation()F
    .locals 2

    .line 239
    iget v0, p0, Lcom/android/launcher3/n;->mDesaturation:I

    int-to-float v0, v0

    const/high16 v1, 0x42400000    # 48.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public getIconPalette()Lcom/android/launcher3/graphics/IconPalette;
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/android/launcher3/n;->mIconPalette:Lcom/android/launcher3/graphics/IconPalette;

    if-nez v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/android/launcher3/n;->mBitmap:Landroid/graphics/Bitmap;

    const/16 v1, 0x14

    .line 114
    invoke-static {v0, v1}, Lcom/android/launcher3/bf;->b(Landroid/graphics/Bitmap;I)I

    move-result v0

    const/4 v1, 0x1

    .line 113
    invoke-static {v0, v1}, Lcom/android/launcher3/graphics/IconPalette;->fromDominantColor(IZ)Lcom/android/launcher3/graphics/IconPalette;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/n;->mIconPalette:Lcom/android/launcher3/graphics/IconPalette;

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/n;->mIconPalette:Lcom/android/launcher3/graphics/IconPalette;

    return-object v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/android/launcher3/n;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/android/launcher3/n;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    return v0
.end method

.method public getMinimumHeight()I
    .locals 1

    .line 162
    invoke-virtual {p0}, Lcom/android/launcher3/n;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getMinimumWidth()I
    .locals 1

    .line 157
    invoke-virtual {p0}, Lcom/android/launcher3/n;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 6

    .line 182
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_1

    aget v4, p1, v2

    const v5, 0x10100a7

    if-ne v4, v5, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 188
    :goto_1
    iget-boolean v0, p0, Lcom/android/launcher3/n;->mIsPressed:Z

    if-eq v0, p1, :cond_4

    .line 189
    iput-boolean p1, p0, Lcom/android/launcher3/n;->mIsPressed:Z

    .line 191
    iget-object p1, p0, Lcom/android/launcher3/n;->mBrightnessAnimator:Landroid/animation/ObjectAnimator;

    if-eqz p1, :cond_2

    .line 192
    iget-object p1, p0, Lcom/android/launcher3/n;->mBrightnessAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 195
    :cond_2
    iget-boolean p1, p0, Lcom/android/launcher3/n;->mIsPressed:Z

    if-eqz p1, :cond_3

    .line 197
    sget-object p1, Lcom/android/launcher3/n;->BRIGHTNESS:Landroid/util/Property;

    new-array v0, v3, [F

    .line 198
    invoke-direct {p0}, Lcom/android/launcher3/n;->getExpectedBrightness()F

    move-result v2

    aput v2, v0, v1

    .line 197
    invoke-static {p0, p1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/n;->mBrightnessAnimator:Landroid/animation/ObjectAnimator;

    .line 199
    iget-object p1, p0, Lcom/android/launcher3/n;->mBrightnessAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 200
    iget-object p1, p0, Lcom/android/launcher3/n;->mBrightnessAnimator:Landroid/animation/ObjectAnimator;

    sget-object v0, Lcom/android/launcher3/n;->CLICK_FEEDBACK_INTERPOLATOR:Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 201
    iget-object p1, p0, Lcom/android/launcher3/n;->mBrightnessAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_2

    .line 203
    :cond_3
    invoke-direct {p0}, Lcom/android/launcher3/n;->getExpectedBrightness()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/n;->setBrightness(F)V

    :goto_2
    return v3

    :cond_4
    return v1
.end method

.method public setAlpha(I)V
    .locals 1

    .line 131
    iput p1, p0, Lcom/android/launcher3/n;->mAlpha:I

    .line 132
    iget-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setFilterBitmap(Z)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 138
    iget-object v0, p0, Lcom/android/launcher3/n;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method public setIsDisabled(Z)V
    .locals 1

    .line 221
    iget-boolean v0, p0, Lcom/android/launcher3/n;->mIsDisabled:Z

    if-eq v0, p1, :cond_0

    .line 222
    iput-boolean p1, p0, Lcom/android/launcher3/n;->mIsDisabled:Z

    .line 223
    invoke-direct {p0}, Lcom/android/launcher3/n;->invalidateDesaturationAndBrightness()V

    :cond_0
    return-void
.end method
