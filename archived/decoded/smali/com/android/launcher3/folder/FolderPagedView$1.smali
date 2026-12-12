.class Lcom/android/launcher3/folder/FolderPagedView$1;
.super Ljava/lang/Object;
.source "FolderPagedView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/FolderPagedView;->M(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AX:Landroid/view/View;

.field final synthetic aac:F

.field final synthetic aad:I

.field final synthetic aae:Lcom/android/launcher3/folder/FolderPagedView;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/FolderPagedView;Landroid/view/View;FI)V
    .locals 0

    .line 664
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aae:Lcom/android/launcher3/folder/FolderPagedView;

    iput-object p2, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    iput p3, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aac:F

    iput p4, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aad:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 668
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aae:Lcom/android/launcher3/folder/FolderPagedView;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZW:Landroid/util/ArrayMap;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aac:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 670
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    .line 671
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aae:Lcom/android/launcher3/folder/FolderPagedView;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    iget-object v2, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->AX:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/bb;

    iget v3, p0, Lcom/android/launcher3/folder/FolderPagedView$1;->aad:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/folder/FolderPagedView;->a(Landroid/view/View;Lcom/android/launcher3/bb;I)V

    return-void
.end method
