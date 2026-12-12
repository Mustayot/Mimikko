.class Lcom/android/launcher3/folder/Folder$5;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->qj()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;)V
    .locals 0

    .line 1305
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1308
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-object v0, v0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 1315
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v2, v2, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v2, v2, Lcom/android/launcher3/q;->tH:J

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v4, v4, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v4, v4, Lcom/android/launcher3/q;->tG:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/launcher3/Launcher;->c(JJ)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 1317
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v2, v2, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-object v2, v2, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/launcher3/bb;

    .line 1318
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v2, v2, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2, v0, v4}, Lcom/android/launcher3/Launcher;->a(Landroid/view/ViewGroup;Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v2

    .line 1319
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v3

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v5, v0, Lcom/android/launcher3/q;->tH:J

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v7, v0, Lcom/android/launcher3/q;->tG:J

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget v9, v0, Lcom/android/launcher3/q;->tN:I

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget v10, v0, Lcom/android/launcher3/q;->tO:I

    invoke-virtual/range {v3 .. v10}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    .line 1324
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v3, v3, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v4, v4, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v0, v3, v4, v1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z

    .line 1325
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    instance-of v0, v0, Lcom/android/launcher3/m;

    if-eqz v0, :cond_1

    .line 1326
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v1, v1, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    check-cast v1, Lcom/android/launcher3/m;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/b;->c(Lcom/android/launcher3/m;)V

    :cond_1
    if-eqz v2, :cond_2

    .line 1333
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$5;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v1, v1, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v0, v2, v1}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/aa;)V

    .line 1336
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return-void
.end method
