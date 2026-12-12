.class Lcom/android/launcher3/folder/Folder$17;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Folder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->animateOpen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;

.field final synthetic Ze:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Z)V
    .locals 0

    .line 692
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$17;->Za:Lcom/android/launcher3/folder/Folder;

    iput-boolean p2, p0, Lcom/android/launcher3/folder/Folder$17;->Ze:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    .line 697
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$17;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {p1}, Lcom/android/launcher3/ExtendedEditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x279

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    .line 698
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 699
    invoke-static {}, Lcom/android/launcher3/compat/p;->oU()Landroid/view/animation/Interpolator;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    .line 700
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$17;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-static {p1}, Lcom/android/launcher3/folder/Folder;->b(Lcom/android/launcher3/folder/Folder;)Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->se()V

    .line 702
    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder$17;->Ze:Z

    if-eqz p1, :cond_0

    .line 703
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$17;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    const/4 v0, 0x4

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder$17;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v2, v2, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    .line 704
    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v2

    .line 703
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/launcher3/q;->a(IZLcom/android/launcher3/model/j;)V

    :cond_0
    return-void
.end method
