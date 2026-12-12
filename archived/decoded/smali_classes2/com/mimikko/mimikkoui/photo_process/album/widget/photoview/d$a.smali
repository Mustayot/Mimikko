.class Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final aSL:F

.field private final aSM:F

.field private final aSN:F

.field private final aSO:F

.field final synthetic cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

.field private final mStartTime:J


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;FFFF)V
    .locals 0

    .line 1035
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1036
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSL:F

    .line 1037
    iput p5, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSM:F

    .line 1038
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    iput-wide p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->mStartTime:J

    .line 1039
    iput p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSN:F

    .line 1040
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSO:F

    return-void
.end method

.method private GU()F
    .locals 4

    .line 1063
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->mStartTime:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    iget v2, v2, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->cGX:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 1064
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1065
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->d(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    return v0
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1045
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arf()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1050
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->GU()F

    move-result v1

    .line 1051
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSN:F

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSO:F

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSN:F

    sub-float/2addr v3, v4

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    .line 1052
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getScale()F

    move-result v3

    div-float/2addr v2, v3

    .line 1054
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSL:F

    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$a;->aSM:F

    invoke-virtual {v3, v2, v4, v5}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->f(FFF)V

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 1058
    invoke-static {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/a;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
