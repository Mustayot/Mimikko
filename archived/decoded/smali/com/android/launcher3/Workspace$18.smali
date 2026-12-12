.class Lcom/android/launcher3/Workspace$18;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->nE()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 4466
    iput-object p1, p0, Lcom/android/launcher3/Workspace$18;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 0

    .line 4469
    instance-of p1, p2, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz p1, :cond_0

    const-string p1, "workspace notifyFolderIconTypeChanged"

    .line 4470
    invoke-static {p1}, Ldef/bjm;->d(Ljava/lang/String;)V

    .line 4471
    check-cast p2, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p2}, Lcom/android/launcher3/folder/FolderIcon;->qq()V

    .line 4473
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Workspace$18;->Mc:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->invalidate()V

    const/4 p1, 0x0

    return p1
.end method
