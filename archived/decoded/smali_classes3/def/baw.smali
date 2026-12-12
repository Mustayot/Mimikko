.class public Ldef/baw;
.super Ljava/lang/Object;
.source "AnimatorUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/baw$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/View;Ldef/baw$a;)V
    .locals 3

    .line 25
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    return-void

    .line 28
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    .line 29
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 30
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 31
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 32
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$baw$QKu0lav_35WEd3-KA6waH9Y_zWM;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$baw$QKu0lav_35WEd3-KA6waH9Y_zWM;-><init>(Landroid/view/View;)V

    .line 33
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withStartAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Ldef/-$$Lambda$baw$UImjifuUi1zLuYKzmq10DUupUB0;

    invoke-direct {v0, p1}, Ldef/-$$Lambda$baw$UImjifuUi1zLuYKzmq10DUupUB0;-><init>(Ldef/baw$a;)V

    .line 34
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private static synthetic a(Ldef/baw$a;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 36
    invoke-interface {p0}, Ldef/baw$a;->onAnimatorEnd()V

    :cond_0
    return-void
.end method

.method private static synthetic apA()V
    .locals 0

    return-void
.end method

.method public static b(Landroid/view/View;Ldef/baw$a;)V
    .locals 3

    .line 42
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 45
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    .line 46
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 47
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 48
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 49
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Ldef/-$$Lambda$baw$PRgEkpIRvtjox45Arob17Qc7-08;->INSTANCE:Ldef/-$$Lambda$baw$PRgEkpIRvtjox45Arob17Qc7-08;

    .line 50
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withStartAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$baw$CbAIK0z5XuTOY0Mp3nPDJ9oQ9MI;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$baw$CbAIK0z5XuTOY0Mp3nPDJ9oQ9MI;-><init>(Landroid/view/View;Ldef/baw$a;)V

    .line 52
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method public static bK(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-static {p0, v0}, Ldef/baw;->a(Landroid/view/View;Ldef/baw$a;)V

    return-void
.end method

.method public static bL(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-static {p0, v0}, Ldef/baw;->b(Landroid/view/View;Ldef/baw$a;)V

    return-void
.end method

.method private static synthetic bM(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private static synthetic c(Landroid/view/View;Ldef/baw$a;)V
    .locals 1

    const/16 v0, 0x8

    .line 53
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_0

    .line 55
    invoke-interface {p1}, Ldef/baw$a;->onAnimatorEnd()V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$CbAIK0z5XuTOY0Mp3nPDJ9oQ9MI(Landroid/view/View;Ldef/baw$a;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/baw;->c(Landroid/view/View;Ldef/baw$a;)V

    return-void
.end method

.method public static synthetic lambda$PRgEkpIRvtjox45Arob17Qc7-08()V
    .locals 0

    invoke-static {}, Ldef/baw;->apA()V

    return-void
.end method

.method public static synthetic lambda$QKu0lav_35WEd3-KA6waH9Y_zWM(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Ldef/baw;->bM(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$UImjifuUi1zLuYKzmq10DUupUB0(Ldef/baw$a;)V
    .locals 0

    invoke-static {p0}, Ldef/baw;->a(Ldef/baw$a;)V

    return-void
.end method
