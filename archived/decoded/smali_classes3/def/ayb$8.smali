.class Ldef/ayb$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->a(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic ckC:Lcom/android/launcher3/Workspace$State;

.field final synthetic ckD:Lcom/android/launcher3/Workspace$State;

.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;Ljava/lang/Runnable;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V
    .locals 0

    .line 613
    iput-object p1, p0, Ldef/ayb$8;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$8;->AZ:Ljava/lang/Runnable;

    iput-object p3, p0, Ldef/ayb$8;->ckC:Lcom/android/launcher3/Workspace$State;

    iput-object p4, p0, Ldef/ayb$8;->ckD:Lcom/android/launcher3/Workspace$State;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 617
    iget-object p1, p0, Ldef/ayb$8;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 618
    iget-object p1, p0, Ldef/ayb$8;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 620
    :cond_0
    iget-object p1, p0, Ldef/ayb$8;->ckC:Lcom/android/launcher3/Workspace$State;

    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Ldef/ayb$8;->ckD:Lcom/android/launcher3/Workspace$State;

    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_1

    .line 622
    iget-object p1, p0, Ldef/ayb$8;->cky:Ldef/ayb;

    invoke-static {p1}, Ldef/ayb;->e(Ldef/ayb;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-static {p1}, Ldef/azk;->C(Landroid/app/Activity;)Z

    .line 623
    iget-object p1, p0, Ldef/ayb$8;->cky:Ldef/ayb;

    invoke-static {p1}, Ldef/ayb;->f(Ldef/ayb;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {p1}, Ldef/azk;->j(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z

    .line 626
    :cond_1
    iget-object p1, p0, Ldef/ayb$8;->cky:Ldef/ayb;

    invoke-static {p1}, Ldef/ayb;->g(Ldef/ayb;)V

    return-void
.end method
