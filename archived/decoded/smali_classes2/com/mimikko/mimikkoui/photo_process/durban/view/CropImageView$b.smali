.class Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;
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
    name = "b"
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

.field private final cJL:F

.field private final cJM:F

.field private final cJO:F

.field private final cJP:F

.field private final mStartTime:J


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;JFFFF)V
    .locals 2

    .line 625
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 627
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJF:Ljava/lang/ref/WeakReference;

    .line 629
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->mStartTime:J

    .line 630
    iput-wide p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJG:J

    .line 631
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJL:F

    .line 632
    iput p5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJM:F

    .line 633
    iput p6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJO:F

    .line 634
    iput p7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJP:F

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 639
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJF:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;

    if-nez v0, :cond_0

    return-void

    .line 644
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 645
    iget-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJG:J

    iget-wide v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->mStartTime:J

    sub-long/2addr v1, v5

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-float v1, v1

    const/4 v2, 0x0

    .line 646
    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJM:F

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJG:J

    long-to-float v4, v4

    invoke-static {v1, v2, v3, v4}, Ldef/bdu;->k(FFFF)F

    move-result v2

    .line 648
    iget-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJG:J

    long-to-float v3, v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_1

    .line 649
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJL:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJO:F

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView$b;->cJP:F

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->m(FFF)V

    .line 650
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 652
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->setImageToWrapCropBounds()V

    :goto_0
    return-void
.end method
