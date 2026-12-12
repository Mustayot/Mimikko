.class final Ldef/avl$6;
.super Ljava/lang/Object;
.source "AnimationUtils.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avl;->a(Landroid/os/Handler;Landroid/view/View;FILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/view/View;)V
    .locals 0

    .line 458
    iput-object p1, p0, Ldef/avl$6;->val$handler:Landroid/os/Handler;

    iput-object p2, p0, Ldef/avl$6;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 462
    iget-object v0, p0, Ldef/avl$6;->val$handler:Landroid/os/Handler;

    new-instance v1, Ldef/avl$6$1;

    invoke-direct {v1, p0, p1}, Ldef/avl$6$1;-><init>(Ldef/avl$6;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
