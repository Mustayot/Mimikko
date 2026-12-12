.class Lcom/android/launcher3/Workspace$5;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mh:Lcom/android/launcher3/CellLayout$a;

.field final synthetic Mi:Landroid/view/View;

.field final synthetic Mj:Z

.field final synthetic Mk:Z

.field final synthetic sg:Lcom/android/launcher3/m$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout$a;Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 0

    .line 3756
    iput-object p1, p0, Lcom/android/launcher3/Workspace$5;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$5;->Mh:Lcom/android/launcher3/CellLayout$a;

    iput-object p3, p0, Lcom/android/launcher3/Workspace$5;->Mi:Landroid/view/View;

    iput-object p4, p0, Lcom/android/launcher3/Workspace$5;->sg:Lcom/android/launcher3/m$a;

    iput-boolean p5, p0, Lcom/android/launcher3/Workspace$5;->Mj:Z

    iput-boolean p6, p0, Lcom/android/launcher3/Workspace$5;->Mk:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3758
    iget-object v0, p0, Lcom/android/launcher3/Workspace$5;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$5;->Mh:Lcom/android/launcher3/CellLayout$a;

    iput-object v1, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    .line 3759
    iget-object v0, p0, Lcom/android/launcher3/Workspace$5;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$5;->Mi:Landroid/view/View;

    iget-object v2, p0, Lcom/android/launcher3/Workspace$5;->sg:Lcom/android/launcher3/m$a;

    iget-boolean v3, p0, Lcom/android/launcher3/Workspace$5;->Mj:Z

    iget-boolean v4, p0, Lcom/android/launcher3/Workspace$5;->Mk:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V

    .line 3760
    iget-object v0, p0, Lcom/android/launcher3/Workspace$5;->Mc:Lcom/android/launcher3/Workspace;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/launcher3/Workspace;->LM:Ljava/lang/Runnable;

    return-void
.end method
