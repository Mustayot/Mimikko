.class Lcom/android/launcher3/folder/FolderIcon$3;
.super Ljava/lang/Object;
.source "FolderIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/FolderIcon;->a(Lcom/android/launcher3/bb;Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;FILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ZI:Lcom/android/launcher3/folder/FolderIcon;

.field final synthetic ZJ:I

.field final synthetic Zc:Lcom/android/launcher3/bb;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/FolderIcon;ILcom/android/launcher3/bb;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$3;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    iput p2, p0, Lcom/android/launcher3/folder/FolderIcon$3;->ZJ:I

    iput-object p3, p0, Lcom/android/launcher3/folder/FolderIcon$3;->Zc:Lcom/android/launcher3/bb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 368
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon$3;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    invoke-static {v0}, Lcom/android/launcher3/folder/FolderIcon;->b(Lcom/android/launcher3/folder/FolderIcon;)Lcom/android/launcher3/folder/h;

    move-result-object v0

    iget v1, p0, Lcom/android/launcher3/folder/FolderIcon$3;->ZJ:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/folder/h;->b(IZ)V

    .line 369
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon$3;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon$3;->Zc:Lcom/android/launcher3/bb;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/Folder;->e(Lcom/android/launcher3/bb;)V

    .line 370
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon$3;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    return-void
.end method
