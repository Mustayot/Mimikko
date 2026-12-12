.class Ldef/avl$7$1;
.super Ljava/lang/Object;
.source "AnimationUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avl$7;->onAnimationUpdate(Landroid/animation/ValueAnimator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bUs:Ldef/avl$7;

.field final synthetic wO:Landroid/animation/ValueAnimator;


# direct methods
.method constructor <init>(Ldef/avl$7;Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 493
    iput-object p1, p0, Ldef/avl$7$1;->bUs:Ldef/avl$7;

    iput-object p2, p0, Ldef/avl$7$1;->wO:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 496
    iget-object v0, p0, Ldef/avl$7$1;->bUs:Ldef/avl$7;

    iget-object v0, v0, Ldef/avl$7;->val$view:Landroid/view/View;

    iget-object v1, p0, Ldef/avl$7$1;->wO:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 497
    iget-object v0, p0, Ldef/avl$7$1;->bUs:Ldef/avl$7;

    iget-object v0, v0, Ldef/avl$7;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
