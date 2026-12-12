.class Lcom/android/launcher3/folder/Folder$11;
.super Lcom/android/launcher3/accessibility/a;
.source "Folder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->a(Landroid/view/View;Lcom/android/launcher3/dragndrop/d;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Landroid/view/ViewGroup;I)V
    .locals 0

    .line 308
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$11;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0, p2, p3}, Lcom/android/launcher3/accessibility/a;-><init>(Landroid/view/ViewGroup;I)V

    return-void
.end method


# virtual methods
.method protected aC(Z)V
    .locals 1

    .line 312
    invoke-super {p0, p1}, Lcom/android/launcher3/accessibility/a;->aC(Z)V

    .line 313
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$11;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-static {v0}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/folder/Folder;)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    return-void
.end method
