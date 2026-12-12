.class Lcom/android/launcher3/Workspace$4;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;ILandroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mg:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 3679
    iput-object p1, p0, Lcom/android/launcher3/Workspace$4;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$4;->Mg:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/Workspace$4;->AZ:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3682
    iget-object v0, p0, Lcom/android/launcher3/Workspace$4;->Mg:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 3683
    iget-object v0, p0, Lcom/android/launcher3/Workspace$4;->Mg:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3685
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace$4;->AZ:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 3686
    iget-object v0, p0, Lcom/android/launcher3/Workspace$4;->AZ:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
