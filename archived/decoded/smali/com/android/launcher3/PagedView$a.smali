.class public Lcom/android/launcher3/PagedView$a;
.super Ljava/lang/Object;
.source "PagedView.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/PagedView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private GZ:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1870
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 5

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    .line 1879
    iget v1, p0, Lcom/android/launcher3/PagedView$a;->GZ:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    float-to-double v0, p1

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    .line 1880
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    double-to-float p1, v0

    return p1

    :cond_0
    float-to-double v1, p1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    .line 1882
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    iget v2, p0, Lcom/android/launcher3/PagedView$a;->GZ:F

    add-float/2addr v2, v0

    mul-float v2, v2, p1

    iget p1, p0, Lcom/android/launcher3/PagedView$a;->GZ:F

    add-float/2addr v2, p1

    mul-float v1, v1, v2

    add-float/2addr v1, v0

    return v1
.end method

.method public setTension(F)V
    .locals 0

    .line 1874
    iput p1, p0, Lcom/android/launcher3/PagedView$a;->GZ:F

    return-void
.end method
