.class Lcom/android/launcher3/bi$2;
.super Ljava/lang/Object;
.source "WorkspaceStateTransitionAnimation.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/bi;->a(Lcom/android/launcher3/be;ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic MW:Lcom/android/launcher3/bi;

.field final synthetic MX:Lcom/android/launcher3/dragndrop/DragLayer;


# direct methods
.method constructor <init>(Lcom/android/launcher3/bi;Lcom/android/launcher3/dragndrop/DragLayer;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/android/launcher3/bi$2;->MW:Lcom/android/launcher3/bi;

    iput-object p2, p0, Lcom/android/launcher3/bi$2;->MX:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/android/launcher3/bi$2;->MX:Lcom/android/launcher3/dragndrop/DragLayer;

    .line 422
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 421
    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->setBackgroundAlpha(F)V

    return-void
.end method
