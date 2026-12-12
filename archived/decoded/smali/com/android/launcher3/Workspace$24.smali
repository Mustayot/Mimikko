.class Lcom/android/launcher3/Workspace$24;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->e(Lcom/android/launcher3/m$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mx:Lcom/android/launcher3/LauncherAppWidgetHostView;

.field final synthetic My:Lcom/android/launcher3/CellLayout;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/LauncherAppWidgetHostView;Lcom/android/launcher3/CellLayout;)V
    .locals 0

    .line 2805
    iput-object p1, p0, Lcom/android/launcher3/Workspace$24;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$24;->Mx:Lcom/android/launcher3/LauncherAppWidgetHostView;

    iput-object p3, p0, Lcom/android/launcher3/Workspace$24;->My:Lcom/android/launcher3/CellLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2807
    iget-object v0, p0, Lcom/android/launcher3/Workspace$24;->Mc:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->lB()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2808
    iget-object v0, p0, Lcom/android/launcher3/Workspace$24;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    .line 2809
    iget-object v1, p0, Lcom/android/launcher3/Workspace$24;->Mx:Lcom/android/launcher3/LauncherAppWidgetHostView;

    iget-object v2, p0, Lcom/android/launcher3/Workspace$24;->My:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/LauncherAppWidgetHostView;Lcom/android/launcher3/CellLayout;)V

    :cond_0
    return-void
.end method
