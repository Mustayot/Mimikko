.class Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LevelLoadingRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 2

    .line 67
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationRepeat(Landroid/animation/Animator;)V

    .line 68
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)V

    .line 70
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;F)F

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->c(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    rem-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;F)F

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 76
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 77
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;->cIC:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;F)F

    return-void
.end method
