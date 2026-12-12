.class Lcom/android/launcher3/folder/Folder$b;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/Folder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private final UO:Lcom/android/launcher3/m$a;

.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Lcom/android/launcher3/m$a;)V
    .locals 0

    .line 1631
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1632
    iput-object p2, p0, Lcom/android/launcher3/folder/Folder$b;->UO:Lcom/android/launcher3/m$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 3

    .line 1640
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget p1, p1, Lcom/android/launcher3/folder/Folder;->YV:I

    const/4 v0, -0x1

    if-nez p1, :cond_0

    .line 1641
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderPagedView;->lR()V

    .line 1642
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iput v0, p1, Lcom/android/launcher3/folder/Folder;->YU:I

    goto :goto_0

    .line 1643
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget p1, p1, Lcom/android/launcher3/folder/Folder;->YV:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 1644
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderPagedView;->lS()V

    .line 1645
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iput v0, p1, Lcom/android/launcher3/folder/Folder;->YU:I

    .line 1650
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iput v0, p1, Lcom/android/launcher3/folder/Folder;->YV:I

    .line 1653
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    new-instance v0, Lcom/android/launcher3/folder/Folder$a;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder$b;->UO:Lcom/android/launcher3/m$a;

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/folder/Folder$a;-><init>(Lcom/android/launcher3/folder/Folder;Lcom/android/launcher3/m$a;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 1654
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$b;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    const-wide/16 v0, 0x384

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/a;->o(J)V

    return-void

    :cond_1
    return-void
.end method
