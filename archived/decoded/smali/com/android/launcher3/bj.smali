.class Lcom/android/launcher3/bj;
.super Ljava/lang/Object;
.source "WorkspaceStateTransitionAnimation.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# instance fields
.field private MY:F


# direct methods
.method public constructor <init>(F)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/android/launcher3/bj;->MY:F

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 3

    .line 60
    iget v0, p0, Lcom/android/launcher3/bj;->MY:F

    iget v1, p0, Lcom/android/launcher3/bj;->MY:F

    add-float/2addr v1, p1

    div-float/2addr v0, v1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float v0, p1, v0

    iget v1, p0, Lcom/android/launcher3/bj;->MY:F

    iget v2, p0, Lcom/android/launcher3/bj;->MY:F

    add-float/2addr v2, p1

    div-float/2addr v1, v2

    sub-float/2addr p1, v1

    div-float/2addr v0, p1

    return v0
.end method
