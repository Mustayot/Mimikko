.class Lcom/android/launcher3/Launcher$7;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->onWindowVisibilityChanged(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field private mStarted:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 0

    .line 1765
    iput-object p1, p0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1766
    iput-boolean p1, p0, Lcom/android/launcher3/Launcher$7;->mStarted:Z

    return-void
.end method


# virtual methods
.method public onDraw()V
    .locals 4

    .line 1770
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher$7;->mStarted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1772
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher$7;->mStarted:Z

    .line 1778
    iget-object v0, p0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_1

    .line 1779
    iget-object v0, p0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, v1, Lcom/android/launcher3/Launcher;->AB:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1781
    iget-object v0, p0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v1, Lcom/android/launcher3/Launcher$7$1;

    invoke-direct {v1, p0, p0}, Lcom/android/launcher3/Launcher$7$1;-><init>(Lcom/android/launcher3/Launcher$7;Landroid/view/ViewTreeObserver$OnDrawListener;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
