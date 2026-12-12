.class Lcom/mimikko/mimikkoui/float_ball/c$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FloatAnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/float_ball/c;->b(Landroid/animation/AnimatorSet;)V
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

    .line 126
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 129
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 130
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->c(Lcom/mimikko/mimikkoui/float_ball/c;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getShadowView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 132
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setBallAlpha(F)V

    .line 133
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setVisibility(I)V

    goto :goto_0

    .line 135
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setBallAlpha(F)V

    .line 136
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c$2;->cfI:Lcom/mimikko/mimikkoui/float_ball/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setVisibility(I)V

    :goto_0
    return-void
.end method
