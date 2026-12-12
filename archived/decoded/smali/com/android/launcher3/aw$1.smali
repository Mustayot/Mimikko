.class Lcom/android/launcher3/aw$1;
.super Ljava/lang/Object;
.source "PinchAnimationManager.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/aw;->a(FFILcom/android/launcher3/ax;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic HH:Lcom/android/launcher3/ax;

.field final synthetic HI:Lcom/android/launcher3/aw;


# direct methods
.method constructor <init>(Lcom/android/launcher3/aw;Lcom/android/launcher3/ax;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/android/launcher3/aw$1;->HI:Lcom/android/launcher3/aw;

    iput-object p2, p0, Lcom/android/launcher3/aw$1;->HH:Lcom/android/launcher3/ax;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 100
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/aw$1;->HI:Lcom/android/launcher3/aw;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/aw;->setAnimationProgress(F)V

    .line 102
    iget-object v0, p0, Lcom/android/launcher3/aw$1;->HH:Lcom/android/launcher3/ax;

    iget-object v1, p0, Lcom/android/launcher3/aw$1;->HI:Lcom/android/launcher3/aw;

    invoke-virtual {v0, p1, v1}, Lcom/android/launcher3/ax;->a(FLcom/android/launcher3/aw;)F

    return-void
.end method
