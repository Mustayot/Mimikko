.class Lcom/android/launcher3/dragndrop/DragLayer$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DragLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/animation/ValueAnimator$AnimatorUpdateListener;ILandroid/animation/TimeInterpolator;Ljava/lang/Runnable;ILandroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic VJ:I

.field final synthetic Vw:Lcom/android/launcher3/dragndrop/DragLayer;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/DragLayer;Ljava/lang/Runnable;I)V
    .locals 0

    .line 801
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iput-object p2, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->AZ:Ljava/lang/Runnable;

    iput p3, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->VJ:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 803
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 804
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 806
    :cond_0
    iget p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->VJ:I

    if-eqz p1, :cond_1

    goto :goto_0

    .line 808
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$3;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->pv()V

    :goto_0
    return-void
.end method
