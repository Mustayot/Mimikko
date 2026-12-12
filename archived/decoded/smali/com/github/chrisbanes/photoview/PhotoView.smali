.class public Lcom/github/chrisbanes/photoview/PhotoView;
.super Landroid/widget/ImageView;
.source "PhotoView.java"


# instance fields
.field private aSi:Lcom/github/chrisbanes/photoview/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, v0}, Lcom/github/chrisbanes/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, p2, v0}, Lcom/github/chrisbanes/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/PhotoView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 51
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 52
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/PhotoView;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 56
    new-instance v0, Lcom/github/chrisbanes/photoview/j;

    invoke-direct {v0, p0}, Lcom/github/chrisbanes/photoview/j;-><init>(Landroid/widget/ImageView;)V

    iput-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    .line 59
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-super {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method


# virtual methods
.method public GM()Z
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->GM()Z

    move-result v0

    return v0
.end method

.method public c(Landroid/graphics/Matrix;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->c(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public d(Landroid/graphics/Matrix;)Z
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->d(Landroid/graphics/Matrix;)Z

    move-result p1

    return p1
.end method

.method public getAttacher()Lcom/github/chrisbanes/photoview/j;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    return-object v0
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0
.end method

.method public getMaximumScale()F
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getMaximumScale()F

    move-result v0

    return v0
.end method

.method public getMediumScale()F
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getMediumScale()F

    move-result v0

    return v0
.end method

.method public getMinimumScale()F
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getMinimumScale()F

    move-result v0

    return v0
.end method

.method public getScale()F
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v0

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    return-object v0
.end method

.method public setAllowParentInterceptOnEdge(Z)V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setAllowParentInterceptOnEdge(Z)V

    return-void
.end method

.method protected setFrame(IIII)Z
    .locals 0

    .line 127
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->setFrame(IIII)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 129
    iget-object p2, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {p2}, Lcom/github/chrisbanes/photoview/j;->update()V

    :cond_0
    return p1
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 102
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 104
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    if-eqz p1, :cond_0

    .line 105
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {p1}, Lcom/github/chrisbanes/photoview/j;->update()V

    :cond_0
    return-void
.end method

.method public setImageResource(I)V
    .locals 0

    .line 111
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 112
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    if-eqz p1, :cond_0

    .line 113
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {p1}, Lcom/github/chrisbanes/photoview/j;->update()V

    :cond_0
    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
    .locals 0

    .line 119
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 120
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    if-eqz p1, :cond_0

    .line 121
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {p1}, Lcom/github/chrisbanes/photoview/j;->update()V

    :cond_0
    return-void
.end method

.method public setMaximumScale(F)V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setMaximumScale(F)V

    return-void
.end method

.method public setMediumScale(F)V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setMediumScale(F)V

    return-void
.end method

.method public setMinimumScale(F)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setMinimumScale(F)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/github/chrisbanes/photoview/e;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnMatrixChangeListener(Lcom/github/chrisbanes/photoview/e;)V

    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/github/chrisbanes/photoview/f;)V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnOutsidePhotoTapListener(Lcom/github/chrisbanes/photoview/f;)V

    return-void
.end method

.method public setOnPhotoTapListener(Lcom/github/chrisbanes/photoview/g;)V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnPhotoTapListener(Lcom/github/chrisbanes/photoview/g;)V

    return-void
.end method

.method public setOnScaleChangeListener(Lcom/github/chrisbanes/photoview/h;)V
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnScaleChangeListener(Lcom/github/chrisbanes/photoview/h;)V

    return-void
.end method

.method public setOnSingleFlingListener(Lcom/github/chrisbanes/photoview/i;)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setOnSingleFlingListener(Lcom/github/chrisbanes/photoview/i;)V

    return-void
.end method

.method public setRotationBy(F)V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setRotationBy(F)V

    return-void
.end method

.method public setRotationTo(F)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setRotationTo(F)V

    return-void
.end method

.method public setScale(F)V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setScale(F)V

    return-void
.end method

.method public setScale(FFFZ)V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/github/chrisbanes/photoview/j;->setScale(FFFZ)V

    return-void
.end method

.method public setScale(FZ)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1, p2}, Lcom/github/chrisbanes/photoview/j;->setScale(FZ)V

    return-void
.end method

.method public setScaleLevels(FFF)V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1, p2, p3}, Lcom/github/chrisbanes/photoview/j;->setScaleLevels(FFF)V

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_0
    return-void
.end method

.method public setZoomTransitionDuration(I)V
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setZoomTransitionDuration(I)V

    return-void
.end method

.method public setZoomable(Z)V
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/PhotoView;->aSi:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v0, p1}, Lcom/github/chrisbanes/photoview/j;->setZoomable(Z)V

    return-void
.end method
