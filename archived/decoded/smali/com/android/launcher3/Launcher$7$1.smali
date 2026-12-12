.class Lcom/android/launcher3/Launcher$7$1;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher$7;->onDraw()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AO:Landroid/view/ViewTreeObserver$OnDrawListener;

.field final synthetic AP:Lcom/android/launcher3/Launcher$7;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher$7;Landroid/view/ViewTreeObserver$OnDrawListener;)V
    .locals 0

    .line 1781
    iput-object p1, p0, Lcom/android/launcher3/Launcher$7$1;->AP:Lcom/android/launcher3/Launcher$7;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$7$1;->AO:Landroid/view/ViewTreeObserver$OnDrawListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1783
    iget-object v0, p0, Lcom/android/launcher3/Launcher$7$1;->AP:Lcom/android/launcher3/Launcher$7;

    iget-object v0, v0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher$7$1;->AP:Lcom/android/launcher3/Launcher$7;

    iget-object v0, v0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 1784
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1785
    iget-object v0, p0, Lcom/android/launcher3/Launcher$7$1;->AP:Lcom/android/launcher3/Launcher$7;

    iget-object v0, v0, Lcom/android/launcher3/Launcher$7;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/Launcher$7$1;->AO:Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 1786
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_0
    return-void
.end method
