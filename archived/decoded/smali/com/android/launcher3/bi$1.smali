.class Lcom/android/launcher3/bi$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "WorkspaceStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/bi;->a(Lcom/android/launcher3/be;ZILdef/gl;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic MT:Lcom/android/launcher3/be;

.field final synthetic MU:Z

.field final synthetic MV:Landroid/view/ViewGroup;

.field final synthetic MW:Lcom/android/launcher3/bi;

.field canceled:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/bi;Lcom/android/launcher3/be;ZLandroid/view/ViewGroup;)V
    .locals 0

    .line 349
    iput-object p1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    iput-object p2, p0, Lcom/android/launcher3/bi$1;->MT:Lcom/android/launcher3/be;

    iput-boolean p3, p0, Lcom/android/launcher3/bi$1;->MU:Z

    iput-object p4, p0, Lcom/android/launcher3/bi$1;->MV:Landroid/view/ViewGroup;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 350
    iput-boolean p1, p0, Lcom/android/launcher3/bi$1;->canceled:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 354
    iput-boolean p1, p0, Lcom/android/launcher3/bi$1;->canceled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 364
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    .line 365
    iget-boolean p1, p0, Lcom/android/launcher3/bi$1;->canceled:Z

    if-eqz p1, :cond_0

    return-void

    .line 367
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/bi$1;->MU:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MV:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 368
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MV:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x40

    invoke-virtual {p1, v1, v0}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    .line 371
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MT:Lcom/android/launcher3/be;

    iget-boolean p1, p1, Lcom/android/launcher3/be;->Jb:Z

    if-eqz p1, :cond_2

    .line 372
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    iget-object p1, p1, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Ldef/azo;->I(Landroid/app/Activity;)V

    .line 373
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    iget-object p1, p1, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {p1}, Ldef/azn;->m(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    goto :goto_0

    .line 374
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MT:Lcom/android/launcher3/be;

    iget-boolean p1, p1, Lcom/android/launcher3/be;->Jc:Z

    if-eqz p1, :cond_3

    .line 375
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW_QUICK_ENTRY:Lcom/mimikko/mimikkoui/task/TaskType;

    iget-object v1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    iget-object v1, v1, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    .line 376
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    iget-object p1, p1, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Ldef/azo;->L(Landroid/app/Activity;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 359
    iget-object p1, p0, Lcom/android/launcher3/bi$1;->MW:Lcom/android/launcher3/bi;

    iget-object p1, p1, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/bi$1;->MT:Lcom/android/launcher3/be;

    iget-boolean v0, v0, Lcom/android/launcher3/be;->IT:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicator;->setShouldAutoHide(Z)V

    return-void
.end method
