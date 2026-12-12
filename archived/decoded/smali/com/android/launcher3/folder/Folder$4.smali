.class Lcom/android/launcher3/folder/Folder$4;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mi:Landroid/view/View;

.field final synthetic Mj:Z

.field final synthetic Mk:Z

.field final synthetic Za:Lcom/android/launcher3/folder/Folder;

.field final synthetic sg:Lcom/android/launcher3/m$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 0

    .line 1028
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$4;->Za:Lcom/android/launcher3/folder/Folder;

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder$4;->Mi:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/folder/Folder$4;->sg:Lcom/android/launcher3/m$a;

    iput-boolean p4, p0, Lcom/android/launcher3/folder/Folder$4;->Mj:Z

    iput-boolean p5, p0, Lcom/android/launcher3/folder/Folder$4;->Mk:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1030
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$4;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$4;->Mi:Landroid/view/View;

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder$4;->sg:Lcom/android/launcher3/m$a;

    iget-boolean v3, p0, Lcom/android/launcher3/folder/Folder$4;->Mj:Z

    iget-boolean v4, p0, Lcom/android/launcher3/folder/Folder$4;->Mk:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/launcher3/folder/Folder;->a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V

    .line 1031
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$4;->Za:Lcom/android/launcher3/folder/Folder;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/launcher3/folder/Folder;->LM:Ljava/lang/Runnable;

    return-void
.end method
