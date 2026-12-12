.class public Lcom/android/launcher3/touch/SwipeDetector$c;
.super Ljava/lang/Object;
.source "SwipeDetector.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/touch/SwipeDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field akA:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Y(F)V
    .locals 1

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 360
    :goto_0
    iput-boolean p1, p0, Lcom/android/launcher3/touch/SwipeDetector$c;->akA:Z

    return-void
.end method

.method public getInterpolation(F)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    mul-float v1, p1, p1

    mul-float p1, p1, v1

    .line 366
    iget-boolean v2, p0, Lcom/android/launcher3/touch/SwipeDetector$c;->akA:Z

    if-eqz v2, :cond_0

    mul-float p1, p1, v1

    :cond_0
    add-float/2addr p1, v0

    return p1
.end method
