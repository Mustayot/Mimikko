.class Ldef/ayb$10;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->b(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;Ljava/lang/Runnable;)V
    .locals 0

    .line 718
    iput-object p1, p0, Ldef/ayb$10;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$10;->AZ:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 722
    iget-object p1, p0, Ldef/ayb$10;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 723
    iget-object p1, p0, Ldef/ayb$10;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 726
    :cond_0
    iget-object p1, p0, Ldef/ayb$10;->cky:Ldef/ayb;

    invoke-static {p1}, Ldef/ayb;->h(Ldef/ayb;)V

    return-void
.end method
