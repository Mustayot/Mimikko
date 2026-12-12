.class Lcom/android/launcher3/am$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/am;->b(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic Fh:Lcom/android/launcher3/am;


# direct methods
.method constructor <init>(Lcom/android/launcher3/am;Ljava/lang/Runnable;)V
    .locals 0

    .line 470
    iput-object p1, p0, Lcom/android/launcher3/am$8;->Fh:Lcom/android/launcher3/am;

    iput-object p2, p0, Lcom/android/launcher3/am$8;->AZ:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 474
    iget-object p1, p0, Lcom/android/launcher3/am$8;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 475
    iget-object p1, p0, Lcom/android/launcher3/am$8;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 479
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/am$8;->Fh:Lcom/android/launcher3/am;

    invoke-virtual {p1}, Lcom/android/launcher3/am;->lt()V

    return-void
.end method
