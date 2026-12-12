.class Lcom/android/launcher3/am$6$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/am$6;->a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Fi:Landroid/view/View;

.field final synthetic Fl:Landroid/view/View;

.field final synthetic Fm:Lcom/android/launcher3/am$6;


# direct methods
.method constructor <init>(Lcom/android/launcher3/am$6;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lcom/android/launcher3/am$6$1;->Fm:Lcom/android/launcher3/am$6;

    iput-object p2, p0, Lcom/android/launcher3/am$6$1;->Fi:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/am$6$1;->Fl:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 405
    iget-object p1, p0, Lcom/android/launcher3/am$6$1;->Fl:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 408
    iget-object p1, p0, Lcom/android/launcher3/am$6$1;->Fi:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 400
    iget-object p1, p0, Lcom/android/launcher3/am$6$1;->Fi:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 401
    iget-object p1, p0, Lcom/android/launcher3/am$6$1;->Fi:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
