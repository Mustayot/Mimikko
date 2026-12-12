.class Lcom/mimikko/mimikkoui/launcher3/views/b$1;
.super Ljava/lang/Object;
.source "ViewDragHelper.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/views/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/views/b;)V
    .locals 0

    .line 332
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b$1;->cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 5

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    .line 336
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b$1;->cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->b(Lcom/mimikko/mimikkoui/launcher3/views/b;)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    mul-float v1, p1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    add-float/2addr v1, v0

    return v1

    :cond_0
    float-to-double v1, p1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    .line 339
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b$1;->cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->b(Lcom/mimikko/mimikkoui/launcher3/views/b;)F

    move-result v2

    add-float/2addr v2, v0

    mul-float v2, v2, p1

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b$1;->cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->b(Lcom/mimikko/mimikkoui/launcher3/views/b;)F

    move-result p1

    add-float/2addr v2, p1

    mul-float v1, v1, v2

    add-float/2addr v1, v0

    return v1
.end method
