.class Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;
.super Ljava/lang/Object;
.source "CropImageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final cJF:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;",
            ">;"
        }
    .end annotation
.end field

.field private final cJG:J

.field private final cJH:F

.field private final cJI:F

.field private final cJJ:F

.field private final cJK:F

.field private final cJL:F

.field private final cJM:F

.field private final cJN:Z

.field private final mStartTime:J


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;JFFFFFFZ)V
    .locals 1

    .line 563
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 565
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJF:Ljava/lang/ref/WeakReference;

    .line 567
    iput-wide p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJG:J

    .line 568
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->mStartTime:J

    .line 569
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJH:F

    .line 570
    iput p5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJI:F

    .line 571
    iput p6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJJ:F

    .line 572
    iput p7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJK:F

    .line 573
    iput p8, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJL:F

    .line 574
    iput p9, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJM:F

    .line 575
    iput-boolean p10, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJN:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 580
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJF:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;

    if-nez v0, :cond_0

    return-void

    .line 585
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 586
    iget-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJG:J

    iget-wide v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->mStartTime:J

    sub-long/2addr v1, v5

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-float v1, v1

    .line 588
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJJ:F

    iget-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJG:J

    long-to-float v3, v3

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3}, Ldef/bdu;->j(FFFF)F

    move-result v2

    .line 589
    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJK:F

    iget-wide v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJG:J

    long-to-float v5, v5

    invoke-static {v1, v4, v3, v5}, Ldef/bdu;->j(FFFF)F

    move-result v3

    .line 590
    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJM:F

    iget-wide v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJG:J

    long-to-float v6, v6

    invoke-static {v1, v4, v5, v6}, Ldef/bdu;->k(FFFF)F

    move-result v4

    .line 592
    iget-wide v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJG:J

    long-to-float v5, v5

    cmpg-float v1, v1, v5

    if-gez v1, :cond_2

    .line 593
    iget-object v1, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKJ:[F

    const/4 v5, 0x0

    aget v1, v1, v5

    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJH:F

    sub-float/2addr v1, v5

    sub-float/2addr v2, v1

    iget-object v1, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->cKJ:[F

    const/4 v5, 0x1

    aget v1, v1, v5

    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJI:F

    sub-float/2addr v1, v5

    sub-float/2addr v3, v1

    invoke-virtual {v0, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->L(FF)V

    .line 595
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJN:Z

    if-nez v1, :cond_1

    .line 596
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$a;->cJL:F

    add-float/2addr v1, v4

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->a(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->a(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;)Landroid/graphics/RectF;

    move-result-object v3

    .line 597
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 596
    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->m(FFF)V

    .line 599
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->asd()Z

    move-result v1

    if-nez v1, :cond_2

    .line 600
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method
