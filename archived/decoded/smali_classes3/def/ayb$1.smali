.class Ldef/ayb$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->a(Lcom/android/launcher3/Launcher$State;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ckx:Ljava/lang/Runnable;

.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;Ljava/lang/Runnable;)V
    .locals 0

    .line 104
    iput-object p1, p0, Ldef/ayb$1;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$1;->ckx:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 107
    iget-object p1, p0, Ldef/ayb$1;->ckx:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 108
    iget-object p1, p0, Ldef/ayb$1;->ckx:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
