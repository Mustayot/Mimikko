.class Lcom/android/launcher3/Workspace$e;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Workspace.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/Workspace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;


# direct methods
.method private constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 4442
    iput-object p1, p0, Lcom/android/launcher3/Workspace$e;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/Workspace$1;)V
    .locals 0

    .line 4442
    invoke-direct {p0, p1}, Lcom/android/launcher3/Workspace$e;-><init>(Lcom/android/launcher3/Workspace;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 4460
    iget-object p1, p0, Lcom/android/launcher3/Workspace$e;->Mc:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nu()V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 4451
    iget-object p1, p0, Lcom/android/launcher3/Workspace$e;->Mc:Lcom/android/launcher3/Workspace;

    iget-object p1, p1, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v0, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_0

    .line 4453
    iget-object p1, p0, Lcom/android/launcher3/Workspace$e;->Mc:Lcom/android/launcher3/Workspace;

    invoke-static {p1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace;)V

    .line 4455
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Workspace$e;->Mc:Lcom/android/launcher3/Workspace;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace;F)F

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 4446
    iget-object v0, p0, Lcom/android/launcher3/Workspace$e;->Mc:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-static {v0, p1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace;F)F

    return-void
.end method
