.class Lcom/android/launcher3/folder/FolderIcon$2;
.super Ljava/lang/Object;
.source "FolderIcon.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/FolderIcon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ZI:Lcom/android/launcher3/folder/FolderIcon;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/FolderIcon;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$2;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 0

    .line 256
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$2;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/f;->qL()V

    .line 257
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$2;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->qb()V

    .line 258
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$2;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->animateOpen()V

    return-void
.end method
