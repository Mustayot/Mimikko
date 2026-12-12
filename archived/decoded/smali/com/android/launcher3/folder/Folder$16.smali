.class Lcom/android/launcher3/folder/Folder$16;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Folder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->animateOpen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Ljava/lang/Runnable;)V
    .locals 0

    .line 654
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder$16;->AZ:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 672
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    const/4 v0, 0x2

    iput v0, p1, Lcom/android/launcher3/folder/Folder;->mState:I

    .line 674
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 675
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderPagedView;->setFocusOnFirstChild()V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 658
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/FolderIcon;->setBackgroundVisible(Z)V

    .line 659
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderIcon;->qo()V

    .line 664
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$16;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 667
    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getAccessibilityDescription()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    .line 664
    invoke-static {p1, v1, v0}, Lcom/android/launcher3/bf;->a(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method
