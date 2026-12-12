.class Lcom/mimikko/mimikkoui/float_ball/c$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FloatAnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/float_ball/c;->getAnimator()Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cfI:Lcom/mimikko/mimikkoui/float_ball/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/float_ball/c;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 95
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 96
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/float_ball/c;->c(Lcom/mimikko/mimikkoui/float_ball/c;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    .line 97
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->b(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setIsAnim(Z)V

    .line 98
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->c(Lcom/mimikko/mimikkoui/float_ball/c;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 99
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/d;->dS(Landroid/content/Context;)V

    :cond_1
    const-string p1, "FloatAnimationManager"

    const-string v0, "onAnimationEnd"

    .line 101
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "FloatAnimationManager#Anim"

    .line 102
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 86
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 87
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$1;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->b(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setIsAnim(Z)V

    const-string p1, "FloatAnimationManager"

    const-string v0, "onAnimationStart"

    .line 89
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "FloatAnimationManager#Anim"

    .line 90
    invoke-static {p1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    return-void
.end method
