.class public Lcom/android/launcher3/graphics/FixedScaleDrawable;
.super Landroid/graphics/drawable/DrawableWrapper;
.source "FixedScaleDrawable.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x18
.end annotation


# static fields
.field private static final LEGACY_ICON_SCALE:F = 0.46669f


# instance fields
.field private mScaleX:F

.field private mScaleY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    invoke-direct {p0, v0}, Landroid/graphics/drawable/DrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x3eeef1fe    # 0.46669f

    .line 26
    iput v0, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleX:F

    .line 27
    iput v0, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleY:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 33
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 34
    iget v1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleX:F

    iget v2, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleY:F

    .line 35
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/FixedScaleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual {p0}, Lcom/android/launcher3/graphics/FixedScaleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    .line 34
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 36
    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->draw(Landroid/graphics/Canvas;)V

    .line 37
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V
    .locals 0

    return-void
.end method

.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .locals 0

    return-void
.end method

.method public setScale(F)V
    .locals 3

    .line 47
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/FixedScaleDrawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    .line 48
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/FixedScaleDrawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3eeef1fe    # 0.46669f

    mul-float p1, p1, v2

    .line 49
    iput p1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleX:F

    .line 50
    iput p1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleY:F

    const/4 p1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_0

    cmpl-float v2, v1, p1

    if-lez v2, :cond_0

    .line 52
    iget p1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleX:F

    div-float/2addr v1, v0

    mul-float p1, p1, v1

    iput p1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleX:F

    goto :goto_0

    :cond_0
    cmpl-float v2, v1, v0

    if-lez v2, :cond_1

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    .line 54
    iget p1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleY:F

    div-float/2addr v0, v1

    mul-float p1, p1, v0

    iput p1, p0, Lcom/android/launcher3/graphics/FixedScaleDrawable;->mScaleY:F

    :cond_1
    :goto_0
    return-void
.end method
