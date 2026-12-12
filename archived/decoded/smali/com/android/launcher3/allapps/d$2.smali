.class Lcom/android/launcher3/allapps/d$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "AllAppsTransitionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/allapps/d;->nX()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic PV:Lcom/android/launcher3/allapps/d;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/d;)V
    .locals 0

    .line 431
    iput-object p1, p0, Lcom/android/launcher3/allapps/d$2;->PV:Lcom/android/launcher3/allapps/d;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 440
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$2;->PV:Lcom/android/launcher3/allapps/d;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/d;->nZ()V

    .line 441
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$2;->PV:Lcom/android/launcher3/allapps/d;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/allapps/d;->a(Lcom/android/launcher3/allapps/d;Landroid/animation/Animator;)Landroid/animation/Animator;

    .line 442
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$2;->PV:Lcom/android/launcher3/allapps/d;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/allapps/d;->a(Lcom/android/launcher3/allapps/d;Z)Z

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 434
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$2;->PV:Lcom/android/launcher3/allapps/d;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/launcher3/allapps/d;->a(Lcom/android/launcher3/allapps/d;Z)Z

    .line 435
    iget-object p1, p0, Lcom/android/launcher3/allapps/d$2;->PV:Lcom/android/launcher3/allapps/d;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/allapps/d;->aF(Z)V

    return-void
.end method
