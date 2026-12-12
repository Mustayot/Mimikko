.class public Ldef/bgd;
.super Ldef/bge;
.source "CropDrawable.java"


# instance fields
.field private final cSI:Landroid/graphics/Point;

.field private mScale:F


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 20
    invoke-direct {p0, p1}, Ldef/bge;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Ldef/bgd;->mScale:F

    .line 17
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Ldef/bgd;->cSI:Landroid/graphics/Point;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;F)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 24
    invoke-direct {p0, p1}, Ldef/bge;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Ldef/bgd;->mScale:F

    .line 17
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Ldef/bgd;->cSI:Landroid/graphics/Point;

    .line 25
    invoke-virtual {p0, p2}, Ldef/bgd;->setScale(F)V

    return-void
.end method


# virtual methods
.method public bL(II)V
    .locals 2

    .line 45
    iget-object v0, p0, Ldef/bgd;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 86
    iget-object v0, p0, Ldef/bgd;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 87
    iget-object v1, p0, Ldef/bgd;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v0, :cond_0

    if-gtz v1, :cond_0

    return-void

    .line 91
    :cond_0
    invoke-virtual {p0}, Ldef/bgd;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 92
    invoke-virtual {p0}, Ldef/bgd;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-lez v2, :cond_4

    if-gtz v3, :cond_1

    goto :goto_1

    .line 97
    :cond_1
    iget v4, p0, Ldef/bgd;->mScale:F

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_3

    .line 99
    iget-object v4, p0, Ldef/bgd;->cSI:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    if-nez v4, :cond_2

    int-to-float v0, v0

    mul-float v0, v0, v6

    int-to-float v1, v2

    div-float v4, v0, v1

    goto :goto_0

    :cond_2
    int-to-float v0, v1

    mul-float v0, v0, v6

    int-to-float v1, v3

    div-float v4, v0, v1

    .line 105
    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 106
    iget-object v0, p0, Ldef/bgd;->cSI:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    neg-int v0, v0

    int-to-float v0, v0

    iget-object v1, p0, Ldef/bgd;->cSI:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    div-float/2addr v6, v4

    .line 107
    invoke-virtual {p1, v6, v6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 108
    iget-object v0, p0, Ldef/bgd;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 109
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 81
    iget-object v0, p0, Ldef/bgd;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 76
    iget-object v0, p0, Ldef/bgd;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public setHotspotBounds(IIII)V
    .locals 0

    return-void
.end method

.method public setOffset(II)V
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/bgd;->cSI:Landroid/graphics/Point;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Point;->set(II)V

    return-void
.end method

.method public setScale(F)V
    .locals 0

    .line 62
    iput p1, p0, Ldef/bgd;->mScale:F

    return-void
.end method

.method public setWrappedDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 4

    .line 30
    invoke-super {p0, p1}, Ldef/bge;->setWrappedDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 31
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 32
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 33
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    if-lez v0, :cond_0

    if-lez v1, :cond_0

    .line 34
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-gtz v3, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-gtz v2, :cond_0

    const/4 v2, 0x0

    .line 35
    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_0
    return-void
.end method
