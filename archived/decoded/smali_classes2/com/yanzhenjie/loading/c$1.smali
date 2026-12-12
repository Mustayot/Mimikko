.class Lcom/yanzhenjie/loading/c$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LevelLoadingRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanzhenjie/loading/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dBV:Lcom/yanzhenjie/loading/c;


# direct methods
.method constructor <init>(Lcom/yanzhenjie/loading/c;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 2

    .line 67
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationRepeat(Landroid/animation/Animator;)V

    .line 68
    iget-object p1, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    invoke-static {p1}, Lcom/yanzhenjie/loading/c;->a(Lcom/yanzhenjie/loading/c;)V

    .line 70
    iget-object p1, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    iget-object v0, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    invoke-static {v0}, Lcom/yanzhenjie/loading/c;->b(Lcom/yanzhenjie/loading/c;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/yanzhenjie/loading/c;->a(Lcom/yanzhenjie/loading/c;F)F

    .line 71
    iget-object p1, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    iget-object v0, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    invoke-static {v0}, Lcom/yanzhenjie/loading/c;->c(Lcom/yanzhenjie/loading/c;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    rem-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/yanzhenjie/loading/c;->b(Lcom/yanzhenjie/loading/c;F)F

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 76
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 77
    iget-object p1, p0, Lcom/yanzhenjie/loading/c$1;->dBV:Lcom/yanzhenjie/loading/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanzhenjie/loading/c;->b(Lcom/yanzhenjie/loading/c;F)F

    return-void
.end method
