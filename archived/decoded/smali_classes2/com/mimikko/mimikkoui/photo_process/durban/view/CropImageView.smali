.class public Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;
.super Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;
.source "CropImageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;,
        Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;
    }
.end annotation


# static fields
.field public static final cJu:I = 0x0

.field public static final cJv:I = 0x1f4

.field public static final cJw:F = 10.0f

.field public static final cJx:F

.field public static final cJy:F


# instance fields
.field private Gw:F

.field private aSr:F

.field private cIR:I

.field private cIS:I

.field private final cIY:Landroid/graphics/RectF;

.field private cJA:F

.field private cJB:Ldef/bdn;

.field private cJC:Ljava/lang/Runnable;

.field private cJD:Ljava/lang/Runnable;

.field private cJE:J

.field private cJz:F

.field private final mTempMatrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 79
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 56
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    .line 57
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    const/high16 p1, 0x41200000    # 10.0f

    .line 60
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJA:F

    const/4 p1, 0x0

    .line 64
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJD:Ljava/lang/Runnable;

    const/4 p1, 0x0

    .line 67
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIR:I

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIS:I

    const-wide/16 p1, 0x1f4

    .line 68
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJE:J

    return-void
.end method

.method private H(FF)V
    .locals 2

    .line 494
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, p1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 495
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, p2

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    div-float/2addr p2, p1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 497
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->Gw:F

    .line 498
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->Gw:F

    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJA:F

    mul-float p1, p1, p2

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->aSr:F

    return-void
.end method

.method private I(FF)V
    .locals 4

    .line 509
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 510
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 512
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, p1

    .line 513
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, p2

    .line 515
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float p1, p1, v2

    sub-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    .line 517
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v3

    mul-float p2, p2, v2

    sub-float/2addr v1, p2

    div-float/2addr v1, p1

    .line 518
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, p1

    .line 520
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Matrix;->reset()V

    .line 521
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p1, v2, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 522
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 523
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;)Landroid/graphics/RectF;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    return-object p0
.end method

.method private asb()[F
    .locals 7

    .line 362
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 363
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentAngle()F

    move-result v1

    neg-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 365
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    .line 366
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-static {v1}, Ldef/bea;->b(Landroid/graphics/RectF;)[F

    move-result-object v1

    .line 368
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 369
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 371
    invoke-static {v0}, Ldef/bea;->g([F)Landroid/graphics/RectF;

    move-result-object v0

    .line 372
    invoke-static {v1}, Ldef/bea;->g([F)Landroid/graphics/RectF;

    move-result-object v1

    .line 374
    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    .line 375
    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget v4, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    .line 376
    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget v5, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v5

    .line 377
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v1

    const/4 v1, 0x4

    .line 379
    new-array v1, v1, [F

    const/4 v5, 0x0

    cmpl-float v6, v2, v5

    if-lez v6, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v6, 0x0

    aput v2, v1, v6

    const/4 v2, 0x1

    cmpl-float v6, v3, v5

    if-lez v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    aput v3, v1, v2

    const/4 v2, 0x2

    cmpg-float v3, v4, v5

    if-gez v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    aput v4, v1, v2

    const/4 v2, 0x3

    cmpg-float v3, v0, v5

    if-gez v3, :cond_3

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    aput v0, v1, v2

    .line 385
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 386
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentAngle()F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 387
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapPoints([F)V

    return-object v1
.end method

.method private ase()V
    .locals 2

    .line 480
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 484
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->H(FF)V

    return-void
.end method


# virtual methods
.method protected a(FFFJ)V
    .locals 8

    .line 468
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getMaxScale()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 469
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getMaxScale()F

    move-result p1

    .line 472
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v4

    sub-float v5, p1, v4

    .line 475
    new-instance p1, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;

    move-object v0, p1

    move-object v1, p0

    move-wide v2, p4

    move v6, p2

    move v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;JFFFF)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJD:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Landroid/graphics/Bitmap$CompressFormat;ILdef/bdl;)V
    .locals 15
    .param p1    # Landroid/graphics/Bitmap$CompressFormat;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ldef/bdl;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    move-object v0, p0

    .line 89
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->asa()V

    const/4 v1, 0x0

    .line 90
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->setImageToWrapCropBounds(Z)V

    .line 92
    new-instance v5, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;

    iget-object v2, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    .line 93
    invoke-static {v3}, Ldef/bea;->g([F)Landroid/graphics/RectF;

    move-result-object v3

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentAngle()F

    move-result v6

    invoke-direct {v5, v2, v3, v4, v6}, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;-><init>(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)V

    .line 96
    new-instance v6, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;

    iget v8, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIR:I

    iget v9, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIS:I

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getImagePath()Ljava/lang/String;

    move-result-object v12

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getOutputDirectory()Ljava/lang/String;

    move-result-object v13

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getExifInfo()Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    move-result-object v14

    move-object v7, v6

    move-object/from16 v10, p1

    move/from16 v11, p2

    invoke-direct/range {v7 .. v14}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;-><init>(IILandroid/graphics/Bitmap$CompressFormat;ILjava/lang/String;Ljava/lang/String;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V

    .line 105
    new-instance v8, Ldef/bdr;

    .line 106
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 107
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getViewBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    move-object v2, v8

    move-object/from16 v7, p3

    invoke-direct/range {v2 .. v7}, Ldef/bdr;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/c;Lcom/mimikko/mimikkoui/photo_process/durban/model/a;Ldef/bdl;)V

    new-array v1, v1, [Ljava/lang/Void;

    .line 111
    invoke-virtual {v8, v1}, Ldef/bdr;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public asa()V
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJC:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 289
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJD:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected asc()V
    .locals 8

    .line 397
    invoke-super {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->asc()V

    .line 398
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 403
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    .line 404
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    .line 406
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_1

    div-float v2, v1, v0

    .line 407
    iput v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    .line 410
    :cond_1
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKg:I

    int-to-float v2, v2

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    div-float/2addr v2, v4

    float-to-int v2, v2

    .line 411
    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKh:I

    if-le v2, v4, :cond_2

    .line 412
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKh:I

    int-to-float v2, v2

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    mul-float v2, v2, v4

    float-to-int v2, v2

    .line 413
    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKg:I

    sub-int/2addr v4, v2

    div-int/lit8 v4, v4, 0x2

    .line 414
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    int-to-float v6, v4

    add-int/2addr v2, v4

    int-to-float v2, v2

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKh:I

    int-to-float v4, v4

    invoke-virtual {v5, v6, v3, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 416
    :cond_2
    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKh:I

    sub-int/2addr v4, v2

    div-int/lit8 v4, v4, 0x2

    .line 417
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    int-to-float v6, v4

    iget v7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKg:I

    int-to-float v7, v7

    add-int/2addr v2, v4

    int-to-float v2, v2

    invoke-virtual {v5, v3, v6, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 420
    :goto_0
    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->H(FF)V

    .line 421
    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->I(FF)V

    .line 423
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJB:Ldef/bdn;

    if-eqz v0, :cond_3

    .line 424
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJB:Ldef/bdn;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    invoke-interface {v0, v1}, Ldef/bdn;->onCropAspectRatioChanged(F)V

    .line 426
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    if-eqz v0, :cond_4

    .line 427
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;->bl(F)V

    .line 428
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentAngle()F

    move-result v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;->bk(F)V

    :cond_4
    return-void
.end method

.method protected asd()Z
    .locals 1

    .line 436
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->h([F)Z

    move-result v0

    return v0
.end method

.method public bn(F)V
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->l(FFF)V

    return-void
.end method

.method public bo(F)V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->m(FFF)V

    return-void
.end method

.method public bp(F)V
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->o(FFF)V

    return-void
.end method

.method protected c(Landroid/content/res/TypedArray;)V
    .locals 3
    .param p1    # Landroid/content/res/TypedArray;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 531
    sget v0, Ldef/bbg$p;->durban_CropView_durban_aspect_ratio_x:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 532
    sget v2, Ldef/bbg$p;->durban_CropView_durban_aspect_ratio_y:I

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_1

    cmpl-float v2, p1, v1

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    div-float/2addr v0, p1

    .line 537
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    goto :goto_1

    .line 535
    :cond_1
    :goto_0
    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    :goto_1
    return-void
.end method

.method public getCropBoundsChangeListener()Ldef/bdn;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJB:Ldef/bdn;

    return-object v0
.end method

.method public getMaxScale()F
    .locals 1

    .line 118
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->aSr:F

    return v0
.end method

.method public getMinScale()F
    .locals 1

    .line 125
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->Gw:F

    return v0
.end method

.method public getTargetAspectRatio()F
    .locals 1

    .line 132
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    return v0
.end method

.method protected h([F)Z
    .locals 2

    .line 447
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 448
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentAngle()F

    move-result v1

    neg-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 450
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object p1

    .line 451
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 453
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-static {v0}, Ldef/bea;->b(Landroid/graphics/RectF;)[F

    move-result-object v0

    .line 454
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 456
    invoke-static {p1}, Ldef/bea;->g([F)Landroid/graphics/RectF;

    move-result-object p1

    invoke-static {v0}, Ldef/bea;->g([F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method public l(FFF)V
    .locals 1

    .line 237
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getMinScale()F

    move-result v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    .line 238
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v0

    div-float/2addr p1, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->n(FFF)V

    :cond_0
    return-void
.end method

.method public m(FFF)V
    .locals 1

    .line 253
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getMaxScale()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    .line 254
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v0

    div-float/2addr p1, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->n(FFF)V

    :cond_0
    return-void
.end method

.method public n(FFF)V
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    .line 268
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v1

    mul-float v1, v1, p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getMaxScale()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    .line 269
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->n(FFF)V

    goto :goto_0

    :cond_0
    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    .line 270
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v0

    mul-float v0, v0, p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getMinScale()F

    move-result v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 271
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->n(FFF)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setCropBoundsChangeListener(Ldef/bdn;)V
    .locals 0
    .param p1    # Ldef/bdn;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 183
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJB:Ldef/bdn;

    return-void
.end method

.method public setCropRect(Landroid/graphics/RectF;)V
    .locals 5

    .line 142
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    .line 144
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getPaddingLeft()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget v2, p1, Landroid/graphics/RectF;->top:F

    .line 145
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget v3, p1, Landroid/graphics/RectF;->right:F

    .line 146
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getPaddingRight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    .line 147
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getPaddingBottom()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr p1, v4

    .line 143
    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 148
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->ase()V

    .line 149
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->setImageToWrapCropBounds()V

    return-void
.end method

.method public setImageToWrapCropBounds()V
    .locals 1

    const/4 v0, 0x1

    .line 293
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->setImageToWrapCropBounds(Z)V

    return-void
.end method

.method public setImageToWrapCropBounds(Z)V
    .locals 13

    .line 305
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKP:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->asd()Z

    move-result v0

    if-nez v0, :cond_2

    .line 307
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKJ:[F

    const/4 v1, 0x0

    aget v6, v0, v1

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKJ:[F

    const/4 v2, 0x1

    aget v7, v0, v2

    .line 309
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentScale()F

    move-result v10

    .line 311
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sub-float/2addr v0, v6

    .line 312
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v3, v7

    const/4 v4, 0x0

    .line 315
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5}, Landroid/graphics/Matrix;->reset()V

    .line 316
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v0, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 318
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    iget-object v8, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    array-length v8, v8

    invoke-static {v5, v8}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v5

    .line 319
    iget-object v8, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v8, v5}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 321
    invoke-virtual {p0, v5}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->h([F)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 324
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->asb()[F

    move-result-object v0

    .line 325
    aget v1, v0, v1

    const/4 v3, 0x2

    aget v3, v0, v3

    add-float/2addr v1, v3

    neg-float v1, v1

    .line 326
    aget v2, v0, v2

    const/4 v3, 0x3

    aget v0, v0, v3

    add-float/2addr v2, v0

    neg-float v0, v2

    move v9, v0

    move v8, v1

    const/4 v11, 0x0

    goto :goto_0

    .line 328
    :cond_0
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-direct {v4, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 329
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5}, Landroid/graphics/Matrix;->reset()V

    .line 330
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getCurrentAngle()F

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 331
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 333
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKI:[F

    invoke-static {v5}, Ldef/bea;->f([F)[F

    move-result-object v5

    .line 335
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v8

    aget v1, v5, v1

    div-float/2addr v8, v1

    .line 336
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v1

    aget v2, v5, v2

    div-float/2addr v1, v2

    .line 335
    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v1, v1, v10

    sub-float/2addr v1, v10

    move v8, v0

    move v11, v1

    move v9, v3

    :goto_0
    if-eqz p1, :cond_1

    .line 341
    new-instance p1, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJE:J

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v12}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;JFFFFFFZ)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJC:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 345
    :cond_1
    invoke-virtual {p0, v8, v9}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->L(FF)V

    if-nez v12, :cond_2

    add-float/2addr v10, v11

    .line 347
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-virtual {p0, v10, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->m(FFF)V

    :cond_2
    :goto_1
    return-void
.end method

.method public setImageToWrapCropBoundsAnimDuration(J)V
    .locals 3
    .param p1    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x64L
        .end annotation
    .end param

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 211
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJE:J

    return-void

    .line 213
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Animation duration cannot be negative value."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMaxResultImageSizeX(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0xaL
        .end annotation
    .end param

    .line 192
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIR:I

    return-void
.end method

.method public setMaxResultImageSizeY(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0xaL
        .end annotation
    .end param

    .line 201
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cIS:I

    return-void
.end method

.method public setMaxScaleMultiplier(F)V
    .locals 0

    .line 223
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJA:F

    return-void
.end method

.method public setTargetAspectRatio(F)V
    .locals 2

    .line 160
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 162
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    return-void

    :cond_0
    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-nez v1, :cond_1

    .line 167
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    goto :goto_0

    .line 169
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    .line 172
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJB:Ldef/bdn;

    if-eqz p1, :cond_2

    .line 173
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJB:Ldef/bdn;

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cJz:F

    invoke-interface {p1, v0}, Ldef/bdn;->onCropAspectRatioChanged(F)V

    :cond_2
    return-void
.end method
