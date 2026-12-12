.class Lcom/android/launcher3/allapps/d$3;
.super Ljava/lang/Object;
.source "AllAppsTransitionController.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 446
    iput-object p1, p0, Lcom/android/launcher3/allapps/d$3;->PV:Lcom/android/launcher3/allapps/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 449
    iget-object v0, p0, Lcom/android/launcher3/allapps/d$3;->PV:Lcom/android/launcher3/allapps/d;

    invoke-static {v0}, Lcom/android/launcher3/allapps/d;->c(Lcom/android/launcher3/allapps/d;)Landroid/animation/Animator;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 452
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/d$3;->PV:Lcom/android/launcher3/allapps/d;

    invoke-static {v0}, Lcom/android/launcher3/allapps/d;->c(Lcom/android/launcher3/allapps/d;)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void
.end method
