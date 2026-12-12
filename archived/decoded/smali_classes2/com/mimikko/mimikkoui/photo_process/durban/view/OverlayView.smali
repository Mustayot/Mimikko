.class public Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;
.super Landroid/view/View;
.source "OverlayView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView$a;
    }
.end annotation


# static fields
.field public static final cKb:I = 0x0

.field public static final cKc:I = 0x1

.field public static final cKd:I = 0x2

.field public static final cKe:I


# instance fields
.field private final abj:Landroid/graphics/RectF;

.field private cJz:F

.field private cKA:I

.field private cKB:I

.field private cKC:I

.field private cKD:Ldef/bdo;

.field private cKE:Z

.field private final cKf:Landroid/graphics/RectF;

.field protected cKg:I

.field protected cKh:I

.field protected cKi:[F

.field protected cKj:[F

.field private cKk:I

.field private cKl:I

.field private cKm:[F

.field private cKn:Z

.field private cKo:Z

.field private cKp:Z

.field private cKq:I

.field private cKr:Landroid/graphics/Path;

.field private cKs:Landroid/graphics/Paint;

.field private cKt:Landroid/graphics/Paint;

.field private cKu:Landroid/graphics/Paint;

.field private cKv:Landroid/graphics/Paint;

.field private cKw:I

.field private cKx:F

.field private cKy:F

.field private cKz:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 96
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 57
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    .line 58
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 66
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    .line 70
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKr:Landroid/graphics/Path;

    .line 71
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKs:Landroid/graphics/Paint;

    .line 72
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKt:Landroid/graphics/Paint;

    .line 73
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    .line 74
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKv:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 75
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    const/high16 p1, -0x40800000    # -1.0f

    .line 77
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKy:F

    const/4 p1, -0x1

    .line 78
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKz:I

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->init()V

    return-void
.end method

.method private J(FF)V
    .locals 5

    .line 370
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 372
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKz:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 388
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKy:F

    sub-float/2addr p2, v1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 389
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getLeft()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    .line 390
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getTop()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    .line 391
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getRight()I

    move-result p2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    .line 392
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getBottom()I

    move-result p2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    .line 393
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 394
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->ask()V

    .line 395
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->postInvalidate()V

    :cond_0
    return-void

    .line 384
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-virtual {v0, p1, v1, v2, p2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 381
    :pswitch_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 378
    :pswitch_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v1, p2, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 375
    :pswitch_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 400
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKB:I

    int-to-float p2, p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 401
    :goto_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKB:I

    int-to-float v2, v2

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_2

    const/4 v0, 0x1

    .line 402
    :cond_2
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    :goto_2
    iget v1, v1, Landroid/graphics/RectF;->left:F

    goto :goto_3

    :cond_3
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    goto :goto_2

    :goto_3
    if-eqz p1, :cond_4

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    :goto_4
    iget v2, v2, Landroid/graphics/RectF;->top:F

    goto :goto_5

    :cond_4
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    goto :goto_4

    :goto_5
    if-eqz v0, :cond_5

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    :goto_6
    iget v3, v3, Landroid/graphics/RectF;->right:F

    goto :goto_7

    :cond_5
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    goto :goto_6

    :goto_7
    if-eqz p1, :cond_6

    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    :goto_8
    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    goto :goto_9

    :cond_6
    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    goto :goto_8

    :goto_9
    invoke-virtual {p2, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    if-nez p1, :cond_7

    if-eqz v0, :cond_8

    .line 409
    :cond_7
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->ask()V

    .line 410
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->postInvalidate()V

    :cond_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private K(FF)I
    .locals 10

    .line 426
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKA:I

    int-to-double v0, v0

    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    .line 428
    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKi:[F

    aget v4, v4, v3

    sub-float v4, p1, v4

    float-to-double v4, v4

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    iget-object v8, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKi:[F

    add-int/lit8 v9, v3, 0x1

    aget v8, v8, v9

    sub-float v8, p2, v8

    float-to-double v8, v8

    .line 429
    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    .line 428
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    cmpg-double v6, v4, v0

    if-gez v6, :cond_0

    .line 432
    div-int/lit8 v0, v3, 0x2

    move v2, v0

    move-wide v0, v4

    :cond_0
    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 436
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    if-gez v2, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x4

    return p1

    :cond_2
    return v2
.end method

.method private ask()V
    .locals 5

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-static {v0}, Ldef/bea;->b(Landroid/graphics/RectF;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKi:[F

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-static {v0}, Ldef/bea;->c(Landroid/graphics/RectF;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKj:[F

    const/4 v0, 0x0

    .line 277
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    .line 278
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKr:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 279
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKr:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    .line 280
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    .line 279
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private d(Landroid/content/res/TypedArray;)V
    .locals 4
    .param p1    # Landroid/content/res/TypedArray;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 541
    sget v0, Ldef/bbg$p;->durban_CropView_durban_frame_stroke_size:I

    .line 542
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bbg$f;->durban_dp_1:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 541
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    .line 543
    sget v1, Ldef/bbg$p;->durban_CropView_durban_frame_color:I

    .line 544
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Ldef/bbg$e;->durban_CropFrameLine:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 543
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 545
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    int-to-float v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 546
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 547
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 549
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKv:Landroid/graphics/Paint;

    mul-int/lit8 v0, v0, 0x3

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 550
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKv:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 551
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKv:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private e(Landroid/content/res/TypedArray;)V
    .locals 4
    .param p1    # Landroid/content/res/TypedArray;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 558
    sget v0, Ldef/bbg$p;->durban_CropView_durban_grid_stroke_size:I

    .line 559
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bbg$f;->durban_dp_1:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 558
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    .line 560
    sget v1, Ldef/bbg$p;->durban_CropView_durban_grid_color:I

    .line 561
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Ldef/bbg$e;->durban_CropGridLine:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 560
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 562
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKt:Landroid/graphics/Paint;

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 563
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 565
    sget v0, Ldef/bbg$p;->durban_CropView_durban_grid_row_count:I

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKk:I

    .line 566
    sget v0, Ldef/bbg$p;->durban_CropView_durban_grid_column_count:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKl:I

    return-void
.end method


# virtual methods
.method public asj()Z
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 126
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected c(Landroid/content/res/TypedArray;)V
    .locals 3
    .param p1    # Landroid/content/res/TypedArray;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 523
    sget v0, Ldef/bbg$p;->durban_CropView_durban_circle_dimmed_layer:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKp:Z

    .line 524
    sget v0, Ldef/bbg$p;->durban_CropView_durban_dimmed_color:I

    .line 525
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbg$e;->durban_CropDimmed:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 524
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKq:I

    .line 526
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKs:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKq:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 527
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKs:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 528
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKs:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 530
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->d(Landroid/content/res/TypedArray;)V

    .line 531
    sget v0, Ldef/bbg$p;->durban_CropView_durban_show_frame:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKn:Z

    .line 533
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->e(Landroid/content/res/TypedArray;)V

    .line 534
    sget v0, Ldef/bbg$p;->durban_CropView_durban_show_grid:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKo:Z

    return-void
.end method

.method public getCropViewRect()Landroid/graphics/RectF;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    return-object v0
.end method

.method public getFreestyleCropMode()I
    .locals 1

    .line 140
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    return v0
.end method

.method protected init()V
    .locals 2

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbg$f;->durban_dp_30:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKA:I

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbg$f;->durban_dp_100:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKB:I

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbg$f;->durban_dp_10:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKC:I

    .line 105
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x12

    if-ge v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 107
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 306
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 307
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->q(Landroid/graphics/Canvas;)V

    .line 308
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->r(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 285
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    .line 287
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingLeft()I

    move-result p1

    .line 288
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingTop()I

    move-result p2

    .line 289
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getWidth()I

    move-result p3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingRight()I

    move-result p4

    sub-int/2addr p3, p4

    .line 290
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getHeight()I

    move-result p4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingBottom()I

    move-result p5

    sub-int/2addr p4, p5

    sub-int/2addr p3, p1

    .line 291
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKg:I

    sub-int/2addr p4, p2

    .line 292
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKh:I

    .line 294
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKE:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 295
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKE:Z

    .line 296
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cJz:F

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setTargetAspectRatio(F)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 313
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_7

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 317
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 318
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 320
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    const/4 v4, -0x1

    const/high16 v5, -0x40800000    # -1.0f

    const/4 v6, 0x1

    if-nez v3, :cond_4

    .line 321
    invoke-direct {p0, v0, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->K(FF)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKz:I

    .line 322
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKz:I

    if-eq p1, v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    if-nez v1, :cond_2

    .line 324
    iput v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    .line 325
    iput v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKy:F

    goto :goto_0

    .line 326
    :cond_2
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    const/4 v3, 0x0

    cmpg-float p1, p1, v3

    if-gez p1, :cond_3

    .line 327
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    .line 328
    iput v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKy:F

    :cond_3
    :goto_0
    return v1

    .line 333
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    const/4 v7, 0x2

    if-ne v3, v7, :cond_5

    .line 334
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    if-ne v3, v6, :cond_5

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKz:I

    if-eq v3, v4, :cond_5

    .line 336
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingLeft()I

    move-result p1

    int-to-float p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 337
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingTop()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 339
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->J(FF)V

    .line 341
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    .line 342
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKy:F

    return v6

    .line 348
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v6, :cond_6

    .line 349
    iput v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKx:F

    .line 350
    iput v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKy:F

    .line 351
    iput v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKz:I

    .line 353
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKD:Ldef/bdo;

    if-eqz p1, :cond_6

    .line 354
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKD:Ldef/bdo;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-interface {p1, v0}, Ldef/bdo;->onCropRectUpdated(Landroid/graphics/RectF;)V

    :cond_6
    return v1

    :cond_7
    :goto_1
    return v1
.end method

.method protected q(Landroid/graphics/Canvas;)V
    .locals 4
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 447
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 448
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKp:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKr:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    goto :goto_0

    .line 449
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z

    .line 450
    :goto_0
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKq:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 451
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 453
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKp:Z

    if-eqz v0, :cond_1

    .line 454
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    .line 455
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    .line 456
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    .line 457
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKs:Landroid/graphics/Paint;

    .line 454
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method protected r(Landroid/graphics/Canvas;)V
    .locals 8
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 469
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKo:Z

    if-eqz v0, :cond_2

    .line 470
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 472
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKk:I

    mul-int/lit8 v0, v0, 0x4

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKl:I

    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 475
    :goto_0
    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKk:I

    const/high16 v4, 0x3f800000    # 1.0f

    if-ge v1, v3, :cond_0

    .line 476
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v5, v2, 0x1

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    aput v6, v3, v2

    .line 477
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v3, v5, 0x1

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    int-to-float v7, v1

    add-float/2addr v7, v4

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKk:I

    add-int/lit8 v4, v4, 0x1

    int-to-float v4, v4

    div-float v4, v7, v4

    mul-float v6, v6, v4

    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v4

    aput v6, v2, v5

    .line 479
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v4, v3, 0x1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    aput v5, v2, v3

    .line 480
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v3, v4, 0x1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKk:I

    add-int/lit8 v6, v6, 0x1

    int-to-float v6, v6

    div-float/2addr v7, v6

    mul-float v5, v5, v7

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v6

    aput v5, v2, v4

    add-int/lit8 v1, v1, 0x1

    move v2, v3

    goto :goto_0

    .line 484
    :cond_0
    :goto_1
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKl:I

    if-ge v0, v1, :cond_1

    .line 485
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v3, v2, 0x1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    int-to-float v6, v0

    add-float/2addr v6, v4

    iget v7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKl:I

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    div-float v7, v6, v7

    mul-float v5, v5, v7

    iget-object v7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v7

    aput v5, v1, v2

    .line 487
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v2, v3, 0x1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    aput v5, v1, v3

    .line 488
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v3, v2, 0x1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget v7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKl:I

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    div-float/2addr v6, v7

    mul-float v5, v5, v6

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v6

    aput v5, v1, v2

    .line 490
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    add-int/lit8 v2, v3, 0x1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    aput v5, v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 494
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    if-eqz v0, :cond_2

    .line 495
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    .line 498
    :cond_2
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKn:Z

    if-eqz v0, :cond_3

    .line 499
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 501
    :cond_3
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    if-eqz v0, :cond_4

    .line 502
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 504
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 505
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKC:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKC:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 506
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z

    .line 508
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 509
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKC:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKC:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 510
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->abj:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z

    .line 512
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKv:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 514
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_4
    return-void
.end method

.method public setCircleDimmedLayer(Z)V
    .locals 0

    .line 154
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKp:Z

    return-void
.end method

.method public setCropFrameColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setCropFrameStrokeWidth(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKu:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public setCropGridColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 227
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKt:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setCropGridColumnCount(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param

    .line 171
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKl:I

    const/4 p1, 0x0

    .line 172
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    return-void
.end method

.method public setCropGridRowCount(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param

    .line 162
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKk:I

    const/4 p1, 0x0

    .line 163
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKm:[F

    return-void
.end method

.method public setCropGridStrokeWidth(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKt:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public setDimmedColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 199
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKq:I

    return-void
.end method

.method public setFreestyleCropEnabled(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 135
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    return-void
.end method

.method public setFreestyleCropMode(I)V
    .locals 0

    .line 144
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKw:I

    .line 145
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->postInvalidate()V

    return-void
.end method

.method public setOverlayViewChangeListener(Ldef/bdo;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKD:Ldef/bdo;

    return-void
.end method

.method public setShowCropFrame(Z)V
    .locals 0

    .line 181
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKn:Z

    return-void
.end method

.method public setShowCropGrid(Z)V
    .locals 0

    .line 190
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKo:Z

    return-void
.end method

.method public setTargetAspectRatio(F)V
    .locals 0

    .line 236
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cJz:F

    .line 237
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKg:I

    if-lez p1, :cond_0

    .line 238
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setupCropBounds()V

    .line 239
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->postInvalidate()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 241
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKE:Z

    :goto_0
    return-void
.end method

.method public setupCropBounds()V
    .locals 7

    .line 250
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKg:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cJz:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 251
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKh:I

    if-le v0, v1, :cond_0

    .line 252
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKh:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cJz:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 253
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKg:I

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    .line 254
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingLeft()I

    move-result v3

    add-int/2addr v3, v1

    int-to-float v3, v3

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingTop()I

    move-result v4

    int-to-float v4, v4

    .line 256
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingLeft()I

    move-result v5

    add-int/2addr v5, v0

    add-int/2addr v5, v1

    int-to-float v0, v5

    .line 257
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingTop()I

    move-result v1

    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKh:I

    add-int/2addr v1, v5

    int-to-float v1, v1

    .line 254
    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 259
    :cond_0
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKh:I

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    .line 260
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingLeft()I

    move-result v3

    int-to-float v3, v3

    .line 261
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingTop()I

    move-result v4

    add-int/2addr v4, v1

    int-to-float v4, v4

    .line 262
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingLeft()I

    move-result v5

    iget v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKg:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    .line 263
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->getPaddingTop()I

    move-result v6

    add-int/2addr v6, v0

    add-int/2addr v6, v1

    int-to-float v0, v6

    .line 260
    invoke-virtual {v2, v3, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 266
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKD:Ldef/bdo;

    if-eqz v0, :cond_1

    .line 267
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKD:Ldef/bdo;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->cKf:Landroid/graphics/RectF;

    invoke-interface {v0, v1}, Ldef/bdo;->onCropRectUpdated(Landroid/graphics/RectF;)V

    .line 270
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->ask()V

    return-void
.end method
