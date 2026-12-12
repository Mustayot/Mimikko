.class public Lcom/android/launcher3/graphics/ShadowGenerator$Builder;
.super Ljava/lang/Object;
.source "ShadowGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/graphics/ShadowGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field public ambientShadowAlpha:I

.field public final bounds:Landroid/graphics/RectF;

.field public final color:I

.field public keyShadowAlpha:I

.field public keyShadowDistance:F

.field public radius:F

.field public shadowBlur:F


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    const/16 v0, 0x1e

    .line 135
    iput v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->ambientShadowAlpha:I

    const/16 v0, 0x3d

    .line 140
    iput v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowAlpha:I

    .line 144
    iput p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->color:I

    return-void
.end method


# virtual methods
.method public createPill(II)Landroid/graphics/Bitmap;
    .locals 5

    .line 154
    div-int/lit8 v0, p2, 0x2

    int-to-float v1, v0

    iput v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    .line 156
    div-int/lit8 v1, p1, 0x2

    int-to-float v2, v1

    iget v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 157
    iget v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    iget v4, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowDistance:F

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 158
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 159
    iget-object v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 160
    iget-object p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    sub-int p2, v2, v1

    int-to-float p2, p2

    sub-int v0, v2, v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/RectF;->offsetTo(FF)V

    mul-int/lit8 v2, v2, 0x2

    .line 163
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 164
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->drawShadow(Landroid/graphics/Canvas;)V

    return-object p1
.end method

.method public drawShadow(Landroid/graphics/Canvas;)V
    .locals 6

    .line 169
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 170
    iget v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 173
    iget v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    iget v2, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowDistance:F

    iget v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowAlpha:I

    const/high16 v4, -0x1000000

    .line 174
    invoke-static {v4, v3}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v3

    const/4 v5, 0x0

    .line 173
    invoke-virtual {v0, v1, v5, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 175
    iget-object v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    iget v2, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    iget v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 178
    iget v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    iget v2, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->ambientShadowAlpha:I

    .line 179
    invoke-static {v4, v2}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v2

    .line 178
    invoke-virtual {v0, v1, v5, v5, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 180
    iget-object v1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    iget v2, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    iget v3, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setupBlurForSize(I)Lcom/android/launcher3/graphics/ShadowGenerator$Builder;
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    const/high16 v0, 0x42000000    # 32.0f

    div-float v0, p1, v0

    .line 148
    iput v0, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    const/high16 v0, 0x41800000    # 16.0f

    div-float/2addr p1, v0

    .line 149
    iput p1, p0, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowDistance:F

    return-object p0
.end method
