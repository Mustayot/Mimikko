.class Lcom/android/launcher3/am$2;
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

.field canceled:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/am;Ljava/lang/Runnable;Lcom/android/launcher3/am$a;)V
    .locals 0

    .line 657
    iput-object p1, p0, Lcom/android/launcher3/am$2;->Fh:Lcom/android/launcher3/am;

    iput-object p2, p0, Lcom/android/launcher3/am$2;->AZ:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/launcher3/am$2;->Fk:Lcom/android/launcher3/am$a;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 658
    iput-boolean p1, p0, Lcom/android/launcher3/am$2;->canceled:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 661
    iput-boolean p1, p0, Lcom/android/launcher3/am$2;->canceled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 666
    iget-boolean p1, p0, Lcom/android/launcher3/am$2;->canceled:Z

    if-eqz p1, :cond_0

    return-void

    .line 670
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/am$2;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 671
    iget-object p1, p0, Lcom/android/launcher3/am$2;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 674
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/am$2;->Fh:Lcom/android/launcher3/am;

    invoke-virtual {p1}, Lcom/android/launcher3/am;->lt()V

    .line 675
    iget-object p1, p0, Lcom/android/launcher3/am$2;->Fk:Lcom/android/launcher3/am$a;

    invoke-virtual {p1}, Lcom/android/launcher3/am$a;->lv()V

    return-void
.end method
