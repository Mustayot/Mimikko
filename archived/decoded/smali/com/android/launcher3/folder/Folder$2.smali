.class Lcom/android/launcher3/folder/Folder$2;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/Folder;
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

    .line 884
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$2;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 2

    .line 886
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$2;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$2;->Za:Lcom/android/launcher3/folder/Folder;

    iget v0, v0, Lcom/android/launcher3/folder/Folder;->YH:I

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$2;->Za:Lcom/android/launcher3/folder/Folder;

    iget v1, v1, Lcom/android/launcher3/folder/Folder;->YF:I

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->M(II)V

    .line 887
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$2;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$2;->Za:Lcom/android/launcher3/folder/Folder;

    iget v0, v0, Lcom/android/launcher3/folder/Folder;->YF:I

    iput v0, p1, Lcom/android/launcher3/folder/Folder;->YH:I

    return-void
.end method
