.class Ldef/gp$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RevealOutlineAnimation.java"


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

.field private Rj:Z

.field final synthetic Rk:F

.field final synthetic Rl:Ldef/gp;


# direct methods
.method constructor <init>(Ldef/gp;Landroid/view/View;F)V
    .locals 0

    .line 40
    iput-object p1, p0, Ldef/gp$1;->Rl:Ldef/gp;

    iput-object p2, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    iput p3, p0, Ldef/gp$1;->Rk:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 41
    iput-boolean p1, p0, Ldef/gp$1;->Rj:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 53
    iput-boolean p1, p0, Ldef/gp$1;->Rj:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 57
    iget-boolean p1, p0, Ldef/gp$1;->Rj:Z

    if-nez p1, :cond_0

    .line 58
    iget-object p1, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    sget-object v0, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 59
    iget-object p1, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 60
    iget-object p1, p0, Ldef/gp$1;->Rl:Ldef/gp;

    invoke-virtual {p1}, Ldef/gp;->oB()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 61
    iget-object p1, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationZ(F)V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 44
    iget-object p1, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    iget-object v0, p0, Ldef/gp$1;->Rl:Ldef/gp;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 45
    iget-object p1, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 46
    iget-object p1, p0, Ldef/gp$1;->Rl:Ldef/gp;

    invoke-virtual {p1}, Ldef/gp;->oB()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 47
    iget-object p1, p0, Ldef/gp$1;->Fl:Landroid/view/View;

    iget v0, p0, Ldef/gp$1;->Rk:F

    neg-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationZ(F)V

    :cond_0
    return-void
.end method
