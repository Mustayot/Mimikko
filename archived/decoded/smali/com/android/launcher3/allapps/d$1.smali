.class Lcom/android/launcher3/allapps/d$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "AllAppsTransitionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/allapps/d;->a(Landroid/animation/AnimatorSet;J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic PV:Lcom/android/launcher3/allapps/d;

.field canceled:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/d;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/android/launcher3/allapps/d$1;->PV:Lcom/android/launcher3/allapps/d;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 402
    iput-boolean p1, p0, Lcom/android/launcher3/allapps/d$1;->canceled:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 406
    iput-boolean p1, p0, Lcom/android/launcher3/allapps/d$1;->canceled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 411
    iget-boolean p1, p0, Lcom/android/launcher3/allapps/d$1;->canceled:Z

    if-eqz p1, :cond_0

    return-void

    .line 414
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$1;->PV:Lcom/android/launcher3/allapps/d;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/d;->nY()V

    .line 415
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$1;->PV:Lcom/android/launcher3/allapps/d;

    invoke-static {p1}, Lcom/android/launcher3/allapps/d;->a(Lcom/android/launcher3/allapps/d;)V

    .line 416
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$1;->PV:Lcom/android/launcher3/allapps/d;

    invoke-static {p1}, Lcom/android/launcher3/allapps/d;->b(Lcom/android/launcher3/allapps/d;)Lcom/android/launcher3/touch/SwipeDetector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/touch/SwipeDetector;->sA()V

    return-void
.end method
