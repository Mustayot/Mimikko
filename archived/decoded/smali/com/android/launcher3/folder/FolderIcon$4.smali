.class Lcom/android/launcher3/folder/FolderIcon$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FolderIcon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/FolderIcon;->aK(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ZI:Lcom/android/launcher3/folder/FolderIcon;

.field final synthetic ZK:Lcom/android/launcher3/folder/PreviewImageView;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/FolderIcon;Lcom/android/launcher3/folder/PreviewImageView;)V
    .locals 0

    .line 657
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$4;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    iput-object p2, p0, Lcom/android/launcher3/folder/FolderIcon$4;->ZK:Lcom/android/launcher3/folder/PreviewImageView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 661
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$4;->ZK:Lcom/android/launcher3/folder/PreviewImageView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/PreviewImageView;->qP()V

    .line 662
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon$4;->ZI:Lcom/android/launcher3/folder/FolderIcon;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/FolderIcon;->setVisibility(I)V

    return-void
.end method
