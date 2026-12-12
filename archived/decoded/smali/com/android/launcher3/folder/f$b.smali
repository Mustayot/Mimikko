.class Lcom/android/launcher3/folder/f$b;
.super Lcom/android/launcher3/folder/f$a;
.source "PreviewBackground.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field private final abh:Landroid/graphics/RadialGradient;

.field private final mShaderMatrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/folder/f;)V
    .locals 7

    .line 527
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/folder/f$a;-><init>(Landroid/content/Context;Lcom/android/launcher3/folder/f;)V

    .line 520
    new-instance p1, Landroid/graphics/RadialGradient;

    const/4 p2, 0x3

    new-array v4, p2, [I

    fill-array-data v4, :array_0

    new-array v5, p2, [F

    fill-array-data v5, :array_1

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/android/launcher3/folder/f$b;->abh:Landroid/graphics/RadialGradient;

    .line 524
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/f$b;->mShaderMatrix:Landroid/graphics/Matrix;

    return-void

    :array_0
    .array-data 4
        -0x1000000
        -0x1000000
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f7fbe77    # 0.999f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 11
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Paint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 558
    iget-object v0, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaG:I

    int-to-float v4, v0

    .line 559
    iget-object v0, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaH:I

    int-to-float v0, v0

    .line 560
    iget-object v1, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    iget v1, v1, Lcom/android/launcher3/folder/f;->previewPadding:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    const/4 v2, 0x0

    .line 561
    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 562
    iget-object v2, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v2

    int-to-float v2, v2

    add-float v8, v2, v1

    iget-object v2, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    .line 563
    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float v9, v0, v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, p1

    move-object v10, p2

    .line 562
    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 564
    iget-object v2, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v0

    sub-float/2addr v2, v1

    iget-object v1, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    .line 566
    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float v5, v0, v1

    const/4 v3, 0x0

    move-object v1, p1

    move-object v6, p2

    .line 564
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public a(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V
    .locals 3
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Paint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 532
    iget-object v0, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v0

    int-to-float v0, v0

    .line 533
    iget-object v1, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    .line 534
    iget-object v2, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v0

    sub-float/2addr v0, p3

    .line 535
    invoke-virtual {p1, v1, v2, v0, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public a(Landroid/graphics/Path;)V
    .locals 4
    .param p1    # Landroid/graphics/Path;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 571
    iget-object v0, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v0

    int-to-float v0, v0

    .line 572
    iget-object v1, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget-object v2, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v0

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method public b(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 0
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Paint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public getCornerRadius()I
    .locals 1

    .line 546
    iget-object v0, p0, Lcom/android/launcher3/folder/f$b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->getRadius()I

    move-result v0

    return v0
.end method

.method public qN()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
