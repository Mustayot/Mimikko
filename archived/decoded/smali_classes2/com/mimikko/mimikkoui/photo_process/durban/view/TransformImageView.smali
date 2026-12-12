.class public Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "TransformImageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TransformImageView"

.field private static final cKF:I = 0x8

.field private static final cKG:I = 0x2

.field private static final cKH:I = 0x9


# instance fields
.field private cEY:Ljava/lang/String;

.field private cHX:Ljava/lang/String;

.field private cIU:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

.field protected final cKI:[F

.field protected final cKJ:[F

.field protected cKK:Landroid/graphics/Matrix;

.field protected cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

.field private cKM:[F

.field private cKN:[F

.field protected cKO:Z

.field protected cKP:Z

.field private cKQ:I

.field protected cKg:I

.field protected cKh:I

.field private final mMatrixValues:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 96
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0x8

    .line 52
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKI:[F

    const/4 p1, 0x2

    .line 53
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKJ:[F

    const/16 p1, 0x9

    .line 55
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->mMatrixValues:[F

    .line 57
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    const/4 p1, 0x0

    .line 65
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKO:Z

    .line 66
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKP:Z

    .line 68
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKQ:I

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->init()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)Lcom/mimikko/mimikkoui/photo_process/durban/model/b;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cIU:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    return-object p1
.end method

.method private asl()V
    .locals 3

    .line 351
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKI:[F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKM:[F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->mapPoints([F[F)V

    .line 352
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKJ:[F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKN:[F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->mapPoints([F[F)V

    return-void
.end method


# virtual methods
.method public L(FF)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_1

    .line 235
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 236
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    :cond_1
    return-void
.end method

.method protected a(Ljava/lang/String;Landroid/graphics/Matrix;)V
    .locals 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Matrix;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x2

    .line 338
    invoke-virtual {p0, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->b(Landroid/graphics/Matrix;I)F

    move-result v0

    const/4 v1, 0x5

    .line 339
    invoke-virtual {p0, p2, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->b(Landroid/graphics/Matrix;I)F

    move-result v1

    .line 340
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v2

    .line 341
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->h(Landroid/graphics/Matrix;)F

    move-result p2

    const-string v3, "TransformImageView"

    .line 342
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": matrix: { x: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", y: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", scale: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", angle: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " }"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected asc()V
    .locals 7

    .line 299
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 304
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    .line 305
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    const-string v2, "TransformImageView"

    const-string v3, "Image size: [%d:%d]"

    const/4 v4, 0x2

    .line 307
    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    float-to-int v6, v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    float-to-int v5, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 310
    invoke-static {v2}, Ldef/bea;->b(Landroid/graphics/RectF;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKM:[F

    .line 311
    invoke-static {v2}, Ldef/bea;->c(Landroid/graphics/RectF;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKN:[F

    .line 313
    iput-boolean v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKP:Z

    .line 315
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    if-eqz v0, :cond_1

    .line 316
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;->arB()V

    :cond_1
    return-void
.end method

.method protected b(Landroid/graphics/Matrix;I)F
    .locals 1
    .param p1    # Landroid/graphics/Matrix;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0x9L
        .end annotation
    .end param

    .line 328
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->mMatrixValues:[F

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 329
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->mMatrixValues:[F

    aget p1, p1, p2

    return p1
.end method

.method public getCurrentAngle()F
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->h(Landroid/graphics/Matrix;)F

    move-result v0

    return v0
.end method

.method public getCurrentScale()F
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    return v0
.end method

.method public getExifInfo()Lcom/mimikko/mimikkoui/photo_process/durban/model/b;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cIU:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    return-object v0
.end method

.method public getImagePath()Ljava/lang/String;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cEY:Ljava/lang/String;

    return-object v0
.end method

.method public getMatrixScale(Landroid/graphics/Matrix;)F
    .locals 6
    .param p1    # Landroid/graphics/Matrix;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 195
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->b(Landroid/graphics/Matrix;I)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const/4 v4, 0x3

    .line 196
    invoke-virtual {p0, p1, v4}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->b(Landroid/graphics/Matrix;I)F

    move-result p1

    float-to-double v4, p1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 195
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method public getMaxBitmapSize()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKQ:I

    if-gtz v0, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bdt;->fs(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKQ:I

    .line 127
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKQ:I

    return v0
.end method

.method public getOutputDirectory()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cHX:Ljava/lang/String;

    return-object v0
.end method

.method public getViewBitmap()Landroid/graphics/Bitmap;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 223
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Ldef/bdx;

    if-nez v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Ldef/bdx;

    invoke-virtual {v0}, Ldef/bdx;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public h(Landroid/graphics/Matrix;)F
    .locals 4
    .param p1    # Landroid/graphics/Matrix;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 210
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->b(Landroid/graphics/Matrix;I)F

    move-result v0

    float-to-double v0, v0

    const/4 v2, 0x0

    .line 211
    invoke-virtual {p0, p1, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->b(Landroid/graphics/Matrix;I)F

    move-result p1

    float-to-double v2, p1

    .line 210
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    const-wide v2, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double v0, v0, v2

    neg-double v0, v0

    double-to-float p1, v0

    return p1
.end method

.method protected init()V
    .locals 1

    .line 275
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method

.method public n(FFF)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p1, p2, p3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 250
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 251
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    if-eqz p1, :cond_0

    .line 252
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;->bl(F)V

    :cond_0
    return-void
.end method

.method public o(FFF)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 267
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 268
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    if-eqz p1, :cond_0

    .line 269
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->h(Landroid/graphics/Matrix;)F

    move-result p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;->bk(F)V

    :cond_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 280
    invoke-super/range {p0 .. p5}, Landroid/support/v7/widget/AppCompatImageView;->onLayout(ZIIII)V

    if-nez p1, :cond_0

    .line 281
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKO:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKP:Z

    if-nez p1, :cond_1

    .line 283
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getPaddingLeft()I

    move-result p1

    .line 284
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getPaddingTop()I

    move-result p2

    .line 285
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getWidth()I

    move-result p3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getPaddingRight()I

    move-result p4

    sub-int/2addr p3, p4

    .line 286
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getHeight()I

    move-result p4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getPaddingBottom()I

    move-result p5

    sub-int/2addr p4, p5

    sub-int/2addr p3, p1

    .line 287
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKg:I

    sub-int/2addr p4, p2

    .line 288
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKh:I

    .line 290
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->asc()V

    :cond_1
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 132
    new-instance v0, Ldef/bdx;

    invoke-direct {v0, p1}, Ldef/bdx;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 216
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKK:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 218
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->asl()V

    return-void
.end method

.method public setImagePath(Ljava/lang/String;)V
    .locals 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cEY:Ljava/lang/String;

    .line 159
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getMaxBitmapSize()I

    move-result v0

    .line 161
    new-instance v1, Ldef/bds;

    .line 162
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;)V

    invoke-direct {v1, v2, v0, v0, v3}, Ldef/bds;-><init>(Landroid/content/Context;IILdef/bdm;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    .line 180
    invoke-virtual {v1, v0}, Ldef/bds;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public setMaxBitmapSize(I)V
    .locals 0

    .line 120
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKQ:I

    return-void
.end method

.method public setOutputDirectory(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cHX:Ljava/lang/String;

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 106
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    if-ne p1, v0, :cond_0

    .line 107
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_0

    :cond_0
    const-string p1, "TransformImageView"

    const-string v0, "Invalid ScaleType. Only ScaleType.MATRIX can be used"

    .line 109
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setTransformImageListener(Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    return-void
.end method
