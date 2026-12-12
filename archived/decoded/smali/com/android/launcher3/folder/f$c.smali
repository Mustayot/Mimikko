.class Lcom/android/launcher3/folder/f$c;
.super Lcom/android/launcher3/folder/f$a;
.source "PreviewBackground.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field abi:I

.field private abj:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/folder/f;)V
    .locals 0

    .line 586
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/folder/f$a;-><init>(Landroid/content/Context;Lcom/android/launcher3/folder/f;)V

    .line 584
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/f$c;->abj:Landroid/graphics/RectF;

    .line 587
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->folder_preview_bg_radius:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/folder/f$c;->abi:I

    return-void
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

    .line 616
    iget-object v0, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaG:I

    int-to-float v4, v0

    .line 617
    iget-object v0, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaH:I

    int-to-float v0, v0

    .line 618
    iget-object v1, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    iget v1, v1, Lcom/android/launcher3/folder/f;->previewPadding:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 619
    iget-object v2, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    iget v2, v2, Lcom/android/launcher3/folder/f;->mScale:F

    const/4 v3, 0x0

    .line 620
    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 621
    iget-object v3, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v3}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v3

    int-to-float v3, v3

    mul-float v1, v1, v2

    add-float v8, v3, v1

    iget-object v2, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    .line 622
    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float v9, v0, v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, p1

    move-object v10, p2

    .line 621
    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 623
    iget-object v2, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    .line 624
    invoke-virtual {v3}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    sub-float/2addr v2, v1

    iget-object v1, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    .line 626
    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float v5, v0, v1

    const/4 v3, 0x0

    move-object v1, p1

    move-object v6, p2

    .line 623
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public a(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V
    .locals 1
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Paint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 600
    iget-object p3, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {p3}, Lcom/android/launcher3/folder/f;->qw()I

    move-result p3

    .line 601
    invoke-virtual {p0}, Lcom/android/launcher3/folder/f$c;->qO()Landroid/graphics/RectF;

    move-result-object v0

    int-to-float p3, p3

    invoke-virtual {p1, v0, p3, p3, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public a(Landroid/graphics/Path;)V
    .locals 3
    .param p1    # Landroid/graphics/Path;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 631
    iget-object v0, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qw()I

    move-result v0

    .line 632
    invoke-virtual {p0}, Lcom/android/launcher3/folder/f$c;->qO()Landroid/graphics/RectF;

    move-result-object v1

    int-to-float v0, v0

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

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

    .line 611
    iget v0, p0, Lcom/android/launcher3/folder/f$c;->abi:I

    return v0
.end method

.method public qN()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public qO()Landroid/graphics/RectF;
    .locals 3

    .line 592
    iget-object v0, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v0

    .line 593
    iget-object v1, p0, Lcom/android/launcher3/folder/f$c;->abj:Landroid/graphics/RectF;

    mul-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 594
    iget-object v0, p0, Lcom/android/launcher3/folder/f$c;->abj:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/launcher3/folder/f$c;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 595
    iget-object v0, p0, Lcom/android/launcher3/folder/f$c;->abj:Landroid/graphics/RectF;

    return-object v0
.end method
