.class Ldef/gp$2;
.super Ljava/lang/Object;
.source "RevealOutlineAnimation.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/gp;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Fl:Landroid/view/View;

.field final synthetic Rl:Ldef/gp;


# direct methods
.method constructor <init>(Ldef/gp;Landroid/view/View;)V
    .locals 0

    .line 68
    iput-object p1, p0, Ldef/gp$2;->Rl:Ldef/gp;

    iput-object p2, p0, Ldef/gp$2;->Fl:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 71
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 72
    iget-object v0, p0, Ldef/gp$2;->Rl:Ldef/gp;

    invoke-virtual {v0, p1}, Ldef/gp;->setProgress(F)V

    .line 73
    iget-object p1, p0, Ldef/gp$2;->Fl:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidateOutline()V

    .line 74
    sget-boolean p1, Lcom/android/launcher3/bf;->Ju:Z

    if-nez p1, :cond_0

    .line 75
    iget-object p1, p0, Ldef/gp$2;->Fl:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method
