.class Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;
.super Ljava/lang/Object;
.source "EasyFlipView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aij()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    .line 252
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->a(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ne p1, v0, :cond_0

    .line 253
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->b(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 254
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->c(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 256
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->d(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 257
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->d(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;->a(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;)V

    goto :goto_0

    .line 259
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->b(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 260
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->c(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->d(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 263
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->d(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;->ckn:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;

    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->BACK_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;->a(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method
