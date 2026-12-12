.class public Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;
.super Lcom/github/chrisbanes/photoview/PhotoView;
.source "StaticRatioPhotoView.java"


# instance fields
.field private chI:F

.field private dyc:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/github/chrisbanes/photoview/PhotoView;-><init>(Landroid/content/Context;)V

    const p1, 0x3fe66666    # 1.8f

    .line 17
    iput p1, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/github/chrisbanes/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p1, 0x3fe66666    # 1.8f

    .line 17
    iput p1, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/github/chrisbanes/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p3, 0x3fe66666    # 1.8f

    .line 17
    iput p3, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    const/4 p3, 0x0

    .line 18
    iput-boolean p3, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    .line 30
    sget-object p3, Ldef/bmh$r;->StaticRatioPhotoView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 31
    sget p2, Ldef/bmh$r;->StaticRatioPhotoView_ratio:I

    iget p3, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    .line 32
    sget p2, Ldef/bmh$r;->StaticRatioPhotoView_recycle:I

    iget-boolean p3, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    .line 33
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/github/chrisbanes/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const p1, 0x3fe66666    # 1.8f

    .line 17
    iput p1, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    return-void
.end method


# virtual methods
.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation

    .line 50
    invoke-super {p0}, Lcom/github/chrisbanes/photoview/PhotoView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    return-object v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 55
    invoke-super {p0}, Lcom/github/chrisbanes/photoview/PhotoView;->onDetachedFromWindow()V

    .line 56
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->dyc:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 42
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p2, p1

    .line 43
    iget v0, p0, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->chI:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    .line 44
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/view/StaticRatioPhotoView;->setMeasuredDimension(II)V

    return-void
.end method
