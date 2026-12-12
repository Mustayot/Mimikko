.class Lcom/android/launcher3/am$10;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic Fh:Lcom/android/launcher3/am;

.field final synthetic Fk:Lcom/android/launcher3/am$a;

.field final synthetic Fo:Lcom/android/launcher3/BaseContainerView;

.field final synthetic Fp:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/launcher3/am;Lcom/android/launcher3/BaseContainerView;Ljava/lang/Runnable;Landroid/view/View;Lcom/android/launcher3/am$a;)V
    .locals 0

    .line 628
    iput-object p1, p0, Lcom/android/launcher3/am$10;->Fh:Lcom/android/launcher3/am;

    iput-object p2, p0, Lcom/android/launcher3/am$10;->Fo:Lcom/android/launcher3/BaseContainerView;

    iput-object p3, p0, Lcom/android/launcher3/am$10;->AZ:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/android/launcher3/am$10;->Fp:Landroid/view/View;

    iput-object p5, p0, Lcom/android/launcher3/am$10;->Fk:Lcom/android/launcher3/am$a;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 631
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fo:Lcom/android/launcher3/BaseContainerView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 633
    iget-object p1, p0, Lcom/android/launcher3/am$10;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 634
    iget-object p1, p0, Lcom/android/launcher3/am$10;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 638
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fp:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 639
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fp:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 640
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fp:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 641
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fp:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 645
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fh:Lcom/android/launcher3/am;

    invoke-virtual {p1}, Lcom/android/launcher3/am;->lt()V

    .line 646
    iget-object p1, p0, Lcom/android/launcher3/am$10;->Fk:Lcom/android/launcher3/am$a;

    invoke-virtual {p1}, Lcom/android/launcher3/am$a;->lv()V

    return-void
.end method
