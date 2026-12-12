.class public Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;
.super Landroid/widget/FrameLayout;
.source "CropView.java"


# instance fields
.field private cJQ:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

.field private final cJR:Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 41
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 43
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    sget v0, Ldef/bbg$k;->durban_crop_view:I

    const/4 v1, 0x1

    invoke-virtual {p3, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 44
    sget p3, Ldef/bbg$h;->image_view_crop:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJQ:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    .line 45
    sget p3, Ldef/bbg$h;->view_overlay:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJR:Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    .line 47
    sget-object p3, Ldef/bbg$p;->durban_CropView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 48
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJR:Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->c(Landroid/content/res/TypedArray;)V

    .line 49
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJQ:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->c(Landroid/content/res/TypedArray;)V

    .line 50
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 52
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->asf()V

    return-void
.end method

.method private asf()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJQ:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/durban/view/-$$Lambda$CropView$MXtJjJpTXvvfdT6JiSNE4Oi8bFs;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/-$$Lambda$CropView$MXtJjJpTXvvfdT6JiSNE4Oi8bFs;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setCropBoundsChangeListener(Ldef/bdn;)V

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJR:Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/durban/view/-$$Lambda$CropView$BcIg1rS34zB73p9tmyiG3gY0qt0;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/-$$Lambda$CropView$BcIg1rS34zB73p9tmyiG3gY0qt0;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setOverlayViewChangeListener(Ldef/bdo;)V

    return-void
.end method

.method private synthetic bq(F)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJR:Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setTargetAspectRatio(F)V

    return-void
.end method

.method private synthetic d(Landroid/graphics/RectF;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJQ:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setCropRect(Landroid/graphics/RectF;)V

    return-void
.end method

.method public static synthetic lambda$BcIg1rS34zB73p9tmyiG3gY0qt0(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;Landroid/graphics/RectF;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->d(Landroid/graphics/RectF;)V

    return-void
.end method

.method public static synthetic lambda$MXtJjJpTXvvfdT6JiSNE4Oi8bFs(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->bq(F)V

    return-void
.end method


# virtual methods
.method public getCropImageView()Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJQ:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    return-object v0
.end method

.method public getOverlayView()Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->cJR:Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    return-object v0
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
