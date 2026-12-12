.class Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FloatBallView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kS(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 421
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->a(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->a(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/g;->a(Landroid/content/Context;II)V

    .line 422
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 427
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    return-void
.end method
