.class final Lcom/android/launcher3/touch/SwipeDetector$2;
.super Lcom/android/launcher3/touch/SwipeDetector$a;
.source "SwipeDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/touch/SwipeDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/android/launcher3/touch/SwipeDetector$a;-><init>()V

    return-void
.end method


# virtual methods
.method a(Landroid/view/MotionEvent;ILandroid/graphics/PointF;)F
    .locals 0

    .line 97
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iget p2, p3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, p2

    return p1
.end method

.method b(Landroid/view/MotionEvent;ILandroid/graphics/PointF;)F
    .locals 0

    .line 102
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget p2, p3, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    return p1
.end method
