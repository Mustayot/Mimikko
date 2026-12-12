.class public Ldef/bdx;
.super Landroid/graphics/drawable/Drawable;
.source "FastBitmapDrawable.java"


# instance fields
.field private mAlpha:I

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mHeight:I

.field private final mPaint:Landroid/graphics/Paint;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/bdx;->mPaint:Landroid/graphics/Paint;

    const/16 v0, 0xff

    .line 37
    iput v0, p0, Ldef/bdx;->mAlpha:I

    .line 38
    invoke-virtual {p0, p1}, Ldef/bdx;->setBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 43
    iget-object v0, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 44
    iget-object v0, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p0}, Ldef/bdx;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, p0, Ldef/bdx;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 63
    iget v0, p0, Ldef/bdx;->mAlpha:I

    return v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 93
    iget-object v0, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 79
    iget v0, p0, Ldef/bdx;->mHeight:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 74
    iget v0, p0, Ldef/bdx;->mWidth:I

    return v0
.end method

.method public getMinimumHeight()I
    .locals 1

    .line 89
    iget v0, p0, Ldef/bdx;->mHeight:I

    return v0
.end method

.method public getMinimumWidth()I
    .locals 1

    .line 84
    iget v0, p0, Ldef/bdx;->mWidth:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 68
    iput p1, p0, Ldef/bdx;->mAlpha:I

    .line 69
    iget-object v0, p0, Ldef/bdx;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 97
    iput-object p1, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    .line 99
    iget-object p1, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Ldef/bdx;->mWidth:I

    .line 100
    iget-object p1, p0, Ldef/bdx;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Ldef/bdx;->mHeight:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 102
    iput p1, p0, Ldef/bdx;->mHeight:I

    iput p1, p0, Ldef/bdx;->mWidth:I

    :goto_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/bdx;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setFilterBitmap(Z)V
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/bdx;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method
