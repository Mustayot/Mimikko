.class Lcom/github/chrisbanes/photoview/j$a;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/chrisbanes/photoview/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic aSK:Lcom/github/chrisbanes/photoview/j;

.field private final aSL:F

.field private final aSM:F

.field private final aSN:F

.field private final aSO:F

.field private final mStartTime:J


# direct methods
.method public constructor <init>(Lcom/github/chrisbanes/photoview/j;FFFF)V
    .locals 0

    .line 731
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j$a;->aSK:Lcom/github/chrisbanes/photoview/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 732
    iput p4, p0, Lcom/github/chrisbanes/photoview/j$a;->aSL:F

    .line 733
    iput p5, p0, Lcom/github/chrisbanes/photoview/j$a;->aSM:F

    .line 734
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    iput-wide p4, p0, Lcom/github/chrisbanes/photoview/j$a;->mStartTime:J

    .line 735
    iput p2, p0, Lcom/github/chrisbanes/photoview/j$a;->aSN:F

    .line 736
    iput p3, p0, Lcom/github/chrisbanes/photoview/j$a;->aSO:F

    return-void
.end method

.method private GU()F
    .locals 4

    .line 755
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/github/chrisbanes/photoview/j$a;->mStartTime:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget-object v2, p0, Lcom/github/chrisbanes/photoview/j$a;->aSK:Lcom/github/chrisbanes/photoview/j;

    invoke-static {v2}, Lcom/github/chrisbanes/photoview/j;->g(Lcom/github/chrisbanes/photoview/j;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 756
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 757
    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j$a;->aSK:Lcom/github/chrisbanes/photoview/j;

    invoke-static {v1}, Lcom/github/chrisbanes/photoview/j;->h(Lcom/github/chrisbanes/photoview/j;)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    return v0
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 742
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j$a;->GU()F

    move-result v0

    .line 743
    iget v1, p0, Lcom/github/chrisbanes/photoview/j$a;->aSN:F

    iget v2, p0, Lcom/github/chrisbanes/photoview/j$a;->aSO:F

    iget v3, p0, Lcom/github/chrisbanes/photoview/j$a;->aSN:F

    sub-float/2addr v2, v3

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    .line 744
    iget-object v2, p0, Lcom/github/chrisbanes/photoview/j$a;->aSK:Lcom/github/chrisbanes/photoview/j;

    invoke-virtual {v2}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v2

    div-float/2addr v1, v2

    .line 746
    iget-object v2, p0, Lcom/github/chrisbanes/photoview/j$a;->aSK:Lcom/github/chrisbanes/photoview/j;

    iget v3, p0, Lcom/github/chrisbanes/photoview/j$a;->aSL:F

    iget v4, p0, Lcom/github/chrisbanes/photoview/j$a;->aSM:F

    invoke-virtual {v2, v1, v3, v4}, Lcom/github/chrisbanes/photoview/j;->f(FFF)V

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 750
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j$a;->aSK:Lcom/github/chrisbanes/photoview/j;

    invoke-static {v0}, Lcom/github/chrisbanes/photoview/j;->b(Lcom/github/chrisbanes/photoview/j;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/github/chrisbanes/photoview/b;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
