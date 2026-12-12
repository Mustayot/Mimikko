.class Lcom/android/launcher3/o$2;
.super Ljava/lang/Object;
.source "FirstFrameAnimatorHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/o;->onAnimationUpdate(Landroid/animation/ValueAnimator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic wO:Landroid/animation/ValueAnimator;

.field final synthetic wP:Lcom/android/launcher3/o;


# direct methods
.method constructor <init>(Lcom/android/launcher3/o;Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/android/launcher3/o$2;->wP:Lcom/android/launcher3/o;

    iput-object p2, p0, Lcom/android/launcher3/o$2;->wO:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/o$2;->wO:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/android/launcher3/o$2;->wP:Lcom/android/launcher3/o;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method
