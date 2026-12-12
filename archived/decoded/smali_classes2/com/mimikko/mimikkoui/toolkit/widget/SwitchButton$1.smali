.class Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 81
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v0

    .line 83
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v1

    .line 84
    :goto_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    move-result-object v2

    sub-float/2addr v0, v1

    mul-float v0, v0, p1

    add-float/2addr v1, v0

    iput v1, v2, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVt:F

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    move-result-object p1

    iget p1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVt:F

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v0

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v1

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->d(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F

    move-result v1

    mul-float v1, v1, p1

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->radius:F

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->g(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 91
    invoke-static {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->e(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->f(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 90
    invoke-virtual {v1, p1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVu:I

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->g(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 93
    invoke-static {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->h(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->i(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 92
    invoke-virtual {v1, p1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVv:I

    .line 94
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;->cVs:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void
.end method
